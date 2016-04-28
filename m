Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1avaJG-0000I4-8l
	for mharc-grub-devel@gnu.org; Wed, 27 Apr 2016 21:00:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59555)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=392640e065=aaronmiller@fb.com>)
	id 1avaJE-0000FP-Cg
	for grub-devel@gnu.org; Wed, 27 Apr 2016 21:00:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=392640e065=aaronmiller@fb.com>)
	id 1avaJ9-00014o-Bm
	for grub-devel@gnu.org; Wed, 27 Apr 2016 21:00:00 -0400
Received: from mx0b-00082601.pphosted.com ([67.231.153.30]:63761)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=392640e065=aaronmiller@fb.com>)
	id 1avaJ9-00013h-5K
	for grub-devel@gnu.org; Wed, 27 Apr 2016 20:59:55 -0400
Received: from pps.filterd (m0001255.ppops.net [127.0.0.1])
	by mx0b-00082601.pphosted.com (8.16.0.11/8.16.0.11) with SMTP id
	u3S0x0RG006801
	for <grub-devel@gnu.org>; Wed, 27 Apr 2016 17:59:54 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fb.com;
	h=from : to : subject : date
	: message-id : mime-version : content-type; s=facebook;
	bh=VjbjptTlx7ncn6EW/r5jc6nevxBgis0kfrrA+FKQrLE=;
	b=rOmdtcOsoz7B22WLkt1lKJz2R95m1xcurf8vQlgRO/7WN9MIohCbaFWpQMXTTgRN3kO5
	hJyWDfUh/kDJ2TWEn3EjVmPK3C1YLzX2q4q6JlJW7T9zVMdlA0dl4YO5A50T7qRE15nR
	73QAF7bhvAKTfbCbcF+9MmWhh102ZRMsmFs= 
Received: from mail.thefacebook.com ([199.201.64.23])
	by mx0b-00082601.pphosted.com with ESMTP id 22ju88crs7-1
	(version=TLSv1 cipher=AES128-SHA bits=128 verify=NOT)
	for <grub-devel@gnu.org>; Wed, 27 Apr 2016 17:59:54 -0700
Received: from [192.168.64.1] (192.168.52.123) by mail.thefacebook.com
	(192.168.16.22) with Microsoft SMTP Server (TLS) id 14.3.248.2;
	Wed, 27 Apr 2016 17:59:52 -0700
From: Aaron Miller <aaronmiller@fb.com>
To: <grub-devel@gnu.org>
Subject: [PATCH 2/2] net: read bracketed ipv6 addrs and port numbers
Date: Wed, 27 Apr 2016 17:59:51 -0700
Message-ID: <A9341E07-0773-4D7C-8B91-0E102B85EDFE@fb.com>
MIME-Version: 1.0
Content-Type: text/plain; format=flowed
X-Mailer: MailMate (1.9.4r5234)
X-Originating-IP: [192.168.52.123]
X-Proofpoint-Spam-Reason: safe
X-FB-Internal: Safe
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2016-04-27_14:, , signatures=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 67.231.153.30
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Apr 2016 01:00:01 -0000

Allow specifying port numbers for http and tftp paths, and allow ipv6 
addresses
to be recognized with brackets around them, which is required to specify 
a port
number

---

This requires the stroull patch I've also submitted, to prevent ']' from 
being
read as the number 6.

  grub-core/net/http.c | 21 ++++++++++---
  grub-core/net/net.c  | 85 
++++++++++++++++++++++++++++++++++++++++++++++++----
  grub-core/net/tftp.c |  6 +++-
  include/grub/net.h   |  1 +
  4 files changed, 103 insertions(+), 10 deletions(-)

diff --git a/grub-core/net/http.c b/grub-core/net/http.c
index 0eeb2f6..1b2765f 100644
--- a/grub-core/net/http.c
+++ b/grub-core/net/http.c
@@ -312,12 +312,14 @@ http_establish (struct grub_file *file, grub_off_t 
offset, int initial)
    int i;
    struct grub_net_buff *nb;
    grub_err_t err;
+  char* server = file->device->net->server;
+  int port = file->device->net->port;

    nb = grub_netbuff_alloc (GRUB_NET_TCP_RESERVE_SIZE
  			   + sizeof ("GET ") - 1
  			   + grub_strlen (data->filename)
  			   + sizeof (" HTTP/1.1\r\nHost: ") - 1
-			   + grub_strlen (file->device->net->server)
+			   + grub_strlen (server) + sizeof (":XXXXXXXXXX")
  			   + sizeof ("\r\nUser-Agent: " PACKAGE_STRING
  				     "\r\n") - 1
  			   + sizeof ("Range: bytes=XXXXXXXXXXXXXXXXXXXX"
@@ -356,7 +358,7 @@ http_establish (struct grub_file *file, grub_off_t 
offset, int initial)
  	       sizeof (" HTTP/1.1\r\nHost: ") - 1);

    ptr = nb->tail;
-  err = grub_netbuff_put (nb, grub_strlen (file->device->net->server));
+  err = grub_netbuff_put (nb, grub_strlen (server));
    if (err)
      {
        grub_netbuff_free (nb);
@@ -365,6 +367,15 @@ http_establish (struct grub_file *file, grub_off_t 
offset, int initial)
    grub_memcpy (ptr, file->device->net->server,
  	       grub_strlen (file->device->net->server));

+  if (port)
+    {
+      ptr = nb->tail;
+      grub_snprintf ((char *) ptr,
+	  sizeof (":XXXXXXXXXX"),
+	  ":%d",
+	  port);
+    }
+
    ptr = nb->tail;
    err = grub_netbuff_put (nb,
  			  sizeof ("\r\nUser-Agent: " PACKAGE_STRING "\r\n")
@@ -391,8 +402,10 @@ http_establish (struct grub_file *file, grub_off_t 
offset, int initial)
    grub_netbuff_put (nb, 2);
    grub_memcpy (ptr, "\r\n", 2);

-  data->sock = grub_net_tcp_open (file->device->net->server,
-				  HTTP_PORT, http_receive,
+  grub_dprintf ("http", "opening path %s on host %s TCP port %d\n",
+		data->filename, server, port ? port : HTTP_PORT);
+  data->sock = grub_net_tcp_open (server,
+				  port ? port : HTTP_PORT, http_receive,
  				  http_err, http_err,
  				  file);
    if (!data->sock)
diff --git a/grub-core/net/net.c b/grub-core/net/net.c
index 599a311..f0f968e 100644
--- a/grub-core/net/net.c
+++ b/grub-core/net/net.c
@@ -439,7 +439,12 @@ parse_ip6 (const char *val, grub_uint64_t *ip, 
const char **rest)
    grub_uint16_t newip[8];
    const char *ptr = val;
    int word, quaddot = -1;
+  int bracketed = 0;

+  if (ptr[0] == '[') {
+    bracketed = 1;
+    ptr++;
+  }
    if (ptr[0] == ':' && ptr[1] != ':')
      return 0;
    if (ptr[0] == ':')
@@ -477,6 +482,9 @@ parse_ip6 (const char *val, grub_uint64_t *ip, const 
char **rest)
        grub_memset (&newip[quaddot], 0, (7 - word) * sizeof 
(newip[0]));
      }
    grub_memcpy (ip, newip, 16);
+  if (bracketed && *ptr == ']') {
+    ptr++;
+  }
    if (rest)
      *rest = ptr;
    return 1;
@@ -1262,8 +1270,10 @@ grub_net_open_real (const char *name)
  {
    grub_net_app_level_t proto;
    const char *protname, *server;
+  char *host;
    grub_size_t protnamelen;
    int try;
+  int port = 0;

    if (grub_strncmp (name, "pxe:", sizeof ("pxe:") - 1) == 0)
      {
@@ -1301,6 +1311,72 @@ grub_net_open_real (const char *name)
        return NULL;
      }

+  char* port_start;
+  // ipv6 or port specified?
+  if ((port_start = grub_strchr (server, ':')))
+  {
+      char* ipv6_begin;
+      if((ipv6_begin = grub_strchr (server, '[')))
+	{
+	  char* ipv6_end = grub_strchr (server, ']');
+	  if(!ipv6_end)
+	    {
+	      grub_error (GRUB_ERR_NET_BAD_ADDRESS,
+		      N_("mismatched [ in address"));
+	      return NULL;
+	    }
+	  // port number after bracketed ipv6 addr
+	  if(ipv6_end[1] == ':')
+	    {
+	      port = grub_strtoul (ipv6_end + 2, NULL, 10);
+	      if(port > 65535)
+		{
+		  grub_error (GRUB_ERR_NET_BAD_ADDRESS,
+			  N_("bad port number"));
+		  return NULL;
+		}
+	    }
+	  host = grub_strndup (ipv6_begin, (ipv6_end - ipv6_begin) + 1);
+	}
+      else
+	{
+	  if (grub_strchr (port_start + 1, ':'))
+	    {
+	      int iplen = grub_strlen (server);
+	      // bracket bare ipv6 addrs
+	      host = grub_malloc (iplen + 3);
+	      if(!host)
+		{
+		  return NULL;
+		}
+	      host[0] = '[';
+	      grub_memcpy (host + 1, server, iplen);
+	      host[iplen + 1] = ']';
+	      host[iplen + 2] = '\0';
+	    }
+	  else
+	    {
+	      // hostname:port or ipv4:port
+	      port = grub_strtol (port_start + 1, NULL, 10);
+	      if(port > 65535)
+		{
+		  grub_error (GRUB_ERR_NET_BAD_ADDRESS,
+			  N_("bad port number"));
+		  return NULL;
+		}
+	      host = grub_strndup (server, port_start - server);
+	    }
+	}
+    }
+  else
+    {
+      host = grub_strdup (server);
+    }
+  if (!host)
+    {
+      return NULL;
+    }
+
    for (try = 0; try < 2; try++)
      {
        FOR_NET_APP_LEVEL (proto)
@@ -1310,14 +1386,13 @@ grub_net_open_real (const char *name)
  	  {
  	    grub_net_t ret = grub_zalloc (sizeof (*ret));
  	    if (!ret)
-	      return NULL;
-	    ret->protocol = proto;
-	    ret->server = grub_strdup (server);
-	    if (!ret->server)
  	      {
-		grub_free (ret);
+		grub_free (host);
  		return NULL;
  	      }
+	    ret->protocol = proto;
+	    ret->port = port;
+	    ret->server = host;
  	    ret->fs = &grub_net_fs;
  	    return ret;
  	  }
diff --git a/grub-core/net/tftp.c b/grub-core/net/tftp.c
index b241182..c55c6d7 100644
--- a/grub-core/net/tftp.c
+++ b/grub-core/net/tftp.c
@@ -317,6 +317,7 @@ tftp_open (struct grub_file *file, const char 
*filename)
    grub_err_t err;
    grub_uint8_t *nbd;
    grub_net_network_level_address_t addr;
+  int port = file->device->net->port;

    data = grub_zalloc (sizeof (*data));
    if (!data)
@@ -385,13 +386,16 @@ tftp_open (struct grub_file *file, const char 
*filename)
    err = grub_net_resolve_address (file->device->net->server, &addr);
    if (err)
      {
+      grub_dprintf ("tftp", "file_size is %llu, block_size is %llu\n",
+		    (unsigned long long)data->file_size,
+		    (unsigned long long)data->block_size);
        destroy_pq (data);
        grub_free (data);
        return err;
      }

    data->sock = grub_net_udp_open (addr,
-				  TFTP_SERVER_PORT, tftp_receive,
+				  port ? port : TFTP_SERVER_PORT, tftp_receive,
  				  file);
    if (!data->sock)
      {
diff --git a/include/grub/net.h b/include/grub/net.h
index 7e54f55..1cd8b2a 100644
--- a/include/grub/net.h
+++ b/include/grub/net.h
@@ -273,6 +273,7 @@ typedef struct grub_net
  {
    char *server;
    char *name;
+  int port;
    grub_net_app_level_t protocol;
    grub_net_packets_t packs;
    grub_off_t offset;
-- 
2.8.0.rc2


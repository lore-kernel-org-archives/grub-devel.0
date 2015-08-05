Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZN3YY-0005nI-1x
	for mharc-grub-devel@gnu.org; Wed, 05 Aug 2015 14:36:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41972)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=5659635212=jbacik@fb.com>) id 1ZN3YW-0005kF-ER
	for grub-devel@gnu.org; Wed, 05 Aug 2015 14:36:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=5659635212=jbacik@fb.com>) id 1ZN3YT-0002US-AU
	for grub-devel@gnu.org; Wed, 05 Aug 2015 14:36:48 -0400
Received: from mx0a-00082601.pphosted.com ([67.231.145.42]:38458)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=5659635212=jbacik@fb.com>) id 1ZN3YT-0002UL-2o
	for grub-devel@gnu.org; Wed, 05 Aug 2015 14:36:45 -0400
Received: from pps.filterd (m0044008 [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.14.5/8.14.5) with SMTP id
	t75IZNEF003142; Wed, 5 Aug 2015 11:36:44 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fb.com;
	h=from : to : subject : date
	: message-id : in-reply-to : references : mime-version : content-type; 
	s=facebook; bh=AjPQFSnGsLh3x39AGvHpukXQZz8tRroJ3Od/GSZPay4=;
	b=EEugFiErHYa7D5L5JIUbNWMvLCwKcUEFOvsM2WWQmGkuvZ925V0FyMUSYU8LvHQKGyAZ
	vY2pQop3OKEpPcnXkyjiuaXh2BZNy4Jue6tf0zJPxLC/mjW13Lql/pHH10sqm8TpVBxI
	NlcFe6iWPB6rMqWPlFcEhJJNM63nKh+s6hI= 
Received: from mail.thefacebook.com ([199.201.64.23])
	by mx0a-00082601.pphosted.com with ESMTP id 1w3qcgg3xn-1
	(version=TLSv1/SSLv3 cipher=AES128-SHA bits=128 verify=NOT);
	Wed, 05 Aug 2015 11:36:44 -0700
Received: from localhost (192.168.52.123) by mail.thefacebook.com
	(192.168.16.21) with Microsoft SMTP Server (TLS) id 14.3.195.1;
	Wed, 5 Aug 2015 11:36:43 -0700
From: Josef Bacik <jbacik@fb.com>
To: <grub-devel@gnu.org>, <mchang@suse.com>, <pjones@redhat.com>
Subject: [PATCH 2/3] net: add local route when creating link local ipv6
	interface
Date: Wed, 5 Aug 2015 14:36:38 -0400
Message-ID: <1438799799-32097-2-git-send-email-jbacik@fb.com>
X-Mailer: git-send-email 2.1.0
In-Reply-To: <1438799799-32097-1-git-send-email-jbacik@fb.com>
References: <1438799799-32097-1-git-send-email-jbacik@fb.com>
MIME-Version: 1.0
Content-Type: text/plain
X-Originating-IP: [192.168.52.123]
X-Proofpoint-Spam-Reason: safe
X-FB-Internal: Safe
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:5.14.151, 1.0.33,
	0.0.0000
	definitions=2015-08-05_10:2015-08-05, 2015-08-05,
	1970-01-01 signatures=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 67.231.145.42
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 05 Aug 2015 18:36:49 -0000

In order to talk to link local ipv6 addresses we need to have a route out of the
link local interface for this to work.  Thanks,

Signed-off-by: Josef Bacik <jbacik@fb.com>
---
 grub-core/net/net.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/grub-core/net/net.c b/grub-core/net/net.c
index 21a4e94..f96297a 100644
--- a/grub-core/net/net.c
+++ b/grub-core/net/net.c
@@ -297,7 +297,9 @@ grub_net_ipv6_get_link_local (struct grub_net_card *card,
   struct grub_net_network_level_interface *inf;
   char *name;
   char *ptr;
+  grub_err_t err;
   grub_net_network_level_address_t addr;
+  grub_net_network_level_netaddress_t netaddr;
 
   name = grub_malloc (grub_strlen (card->name)
 		      + GRUB_NET_MAX_STR_HWADDR_LEN
@@ -325,7 +327,17 @@ grub_net_ipv6_get_link_local (struct grub_net_card *card,
       ptr += grub_strlen (ptr);
     }
   ptr = grub_stpcpy (ptr, ":link");
-  return grub_net_add_addr_real (name, card, &addr, hwaddr, 0);
+  inf = grub_net_add_addr_real (name, card, &addr, hwaddr, 0);
+  if (!inf)
+    return NULL;
+  netaddr.type = GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
+  netaddr.ipv6.base[0] = grub_cpu_to_be64_compile_time (0xfe80ULL << 48);
+  netaddr.ipv6.base[1] = 0;
+  netaddr.ipv6.masksize = 64;
+  err = grub_net_add_route (name, netaddr, inf);
+  if (err != GRUB_ERR_NONE)
+    return NULL;
+  return inf;
 }
 
 /* FIXME: allow to specify mac address.  */
-- 
2.1.0



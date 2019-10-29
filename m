Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iPSIX-0008F6-Qu
	for mharc-grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60426)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iPSIN-00082K-Qa
 for grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iPSIM-00017b-H9
 for grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:27 -0400
Received: from mx1.redhat.com ([209.132.183.28]:58268)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iPSIM-00016P-8Z
 for grub-devel@gnu.org; Tue, 29 Oct 2019 10:16:26 -0400
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id 40C667BDAB
 for <grub-devel@gnu.org>; Tue, 29 Oct 2019 14:16:25 +0000 (UTC)
Received: by mail-wr1-f70.google.com with SMTP id z9so8459785wrq.11
 for <grub-devel@gnu.org>; Tue, 29 Oct 2019 07:16:25 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=RdE7ae2myv4v3tKidUwgREThQvA4sjV6g2d9TrvrO7M=;
 b=lkVgj0eR7EyE5O8mIndrlJXVDvRCzQ4rG1bi/SDKBPsGlFQf9Axwhva74SOaIhwVCB
 v7zFWoYO5C+dPN1dHiOZGz4W2nCaQ/4a656fflldDU1+JKhZuSXKML2UzrkQiSJjm2ha
 MyyAYmDUsOCzo91UTmQj2UI5GxxSXub9IDdb4wcl519Tx9WkLQUmhV8/ZRdJiEc70L63
 JTUEdi4l9MvLT0DIfvzTv1E67xLVJ4G7+qtdcshePWuGrjkOJu9faTATXIAn7iRDMcn0
 wv8Iogza9yn8IccGaPF24cuEPeylQffyc9QgoiMo7kTnWP+TmMJBKhb1Qc39SB6IuhiK
 1J3w==
X-Gm-Message-State: APjAAAXeCAMt5xe7FiZYVqAfH9nBWwJ8KPrKv7OYI+HNvw0/lfKrosey
 LfTp1FWNlQ++oOqdqG9+zFWMe36cyIj7ZcPYGQGhWKq5BARltNCzsI1OxYgYjF/Qzz/YF2g3Du3
 oe2D3Ylu8fNM=
X-Received: by 2002:a1c:200f:: with SMTP id g15mr3375489wmg.96.1572358583759; 
 Tue, 29 Oct 2019 07:16:23 -0700 (PDT)
X-Google-Smtp-Source: APXvYqywDefpFVqlCMmc/oJfag7tfl7PRKULMHT+rkmIHPh5CTzMmqphAIGAXzYw0nD0t8ru53Msvg==
X-Received: by 2002:a1c:200f:: with SMTP id g15mr3375473wmg.96.1572358583534; 
 Tue, 29 Oct 2019 07:16:23 -0700 (PDT)
Received: from minerva.redhat.com ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id s17sm2965808wmh.3.2019.10.29.07.16.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Oct 2019 07:16:22 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH v5 3/5] net/dhcp: Set net_<interface>_client{id,
 uuid} variables from DHCP options
Date: Tue, 29 Oct 2019 15:16:10 +0100
Message-Id: <20191029141612.29488-4-javierm@redhat.com>
X-Mailer: git-send-email 2.21.0
In-Reply-To: <20191029141612.29488-1-javierm@redhat.com>
References: <20191029141612.29488-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.132.183.28
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Oct 2019 14:16:34 -0000

From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>

This patch sets a net_<interface>_clientid and net_<interface>_clientuuid
GRUB environment variables, using the DHCP client ID and UUID options if
these are found.

In the same way than net_<interface>_<option> variables are set for other
options such domain name, boot file, next server, etc.

Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

---

Changes in v5:
- Don't mix variable declaration and code.
- Don't initialize variable without need.
- Check for memory allocation failure.
- Add missing grub_free().

Changes in v4: None
Changes in v3:
- Use decimal numbers for the newly added DHCP client ID and UUID options=
.

Changes in v2:
- Use the existing grub_env_set_net_property() and remove duplicated code=
.

 grub-core/net/bootp.c | 52 ++++++++++++++++++++++++++++++++++++-------
 include/grub/net.h    |  2 ++
 2 files changed, 46 insertions(+), 8 deletions(-)

diff --git grub-core/net/bootp.c grub-core/net/bootp.c
index 04cfbb04504..351ec2b4565 100644
--- grub-core/net/bootp.c
+++ grub-core/net/bootp.c
@@ -95,6 +95,14 @@ enum
 /* Max timeout when waiting for BOOTP/DHCP reply */
 #define GRUB_DHCP_MAX_PACKET_TIMEOUT 32
=20
+static char
+hexdigit (grub_uint8_t val)
+{
+  if (val < 10)
+    return val + '0';
+  return val + 'a' - 10;
+}
+
 static const void *
 find_dhcp_option (const struct grub_net_bootp_packet *bp, grub_size_t si=
ze,
 		  grub_uint8_t opt_code, grub_uint8_t *opt_len)
@@ -152,6 +160,9 @@ again:
       if (i + taglength >=3D size)
 	return NULL;
=20
+      grub_dprintf("net", "DHCP option %u (0x%02x) found with length %u.=
\n",
+                   tagtype, tagtype, taglength);
+
       /* FIXME RFC 3396 options concatentation */
       if (tagtype =3D=3D opt_code)
 	{
@@ -406,6 +417,39 @@ grub_net_configure_by_dhcp_ack (const char *name,
   if (opt && opt_len)
     grub_env_set_net_property (name, "extensionspath", (const char *) op=
t, opt_len);
  =20
+  opt =3D find_dhcp_option (bp, size, GRUB_NET_BOOTP_CLIENT_ID, &opt_len=
);
+  if (opt && opt_len)
+    grub_env_set_net_property (name, "clientid", (const char *) opt, opt=
_len);
+
+  opt =3D find_dhcp_option (bp, size, GRUB_NET_BOOTP_CLIENT_UUID, &opt_l=
en);
+  if (opt && opt_len =3D=3D 17)
+    {
+      /* The format is 9cfe245e-d0c8-bd45-a79f-54ea5fbd3d97 */
+      char *val;
+      int i, j =3D 0;
+
+      opt +=3D 1;
+      opt_len -=3D 1;
+
+      val =3D grub_malloc (2 * opt_len + 4 + 1);
+      if (!val)
+          return inter;
+
+      for (i =3D 0; i < opt_len; i++)
+        {
+          val[2 * i + j] =3D hexdigit (opt[i] >> 4);
+          val[2 * i + 1 + j] =3D hexdigit (opt[i] & 0xf);
+
+          if ((i =3D=3D 3) || (i =3D=3D 5) || (i =3D=3D 7) || (i =3D=3D =
9))
+            {
+              j++;
+              val[2 * i + 1+ j] =3D '-';
+            }
+        }
+      grub_env_set_net_property (name, "clientuuid", (char *) val, 2 * o=
pt_len + 4);
+      grub_free (val);
+    }
+
   inter->dhcp_ack =3D grub_malloc (size);
   if (inter->dhcp_ack)
     {
@@ -631,14 +675,6 @@ grub_net_process_dhcp (struct grub_net_buff *nb,
     }
 }
=20
-static char
-hexdigit (grub_uint8_t val)
-{
-  if (val < 10)
-    return val + '0';
-  return val + 'a' - 10;
-}
-
 static grub_err_t
 grub_cmd_dhcpopt (struct grub_command *cmd __attribute__ ((unused)),
 		  int argc, char **args)
diff --git include/grub/net.h include/grub/net.h
index b5fedb28b9c..c00b0ab117c 100644
--- include/grub/net.h
+++ include/grub/net.h
@@ -467,8 +467,10 @@ enum
     GRUB_NET_DHCP_MESSAGE_TYPE =3D 53,
     GRUB_NET_DHCP_SERVER_IDENTIFIER =3D 54,
     GRUB_NET_DHCP_PARAMETER_REQUEST_LIST =3D 55,
+    GRUB_NET_BOOTP_CLIENT_ID =3D 61,
     GRUB_NET_DHCP_TFTP_SERVER_NAME =3D 66,
     GRUB_NET_DHCP_BOOTFILE_NAME =3D 67,
+    GRUB_NET_BOOTP_CLIENT_UUID =3D 97,
     GRUB_NET_BOOTP_END =3D 255
   };
=20
--=20
2.21.0



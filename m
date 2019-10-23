Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNGFv-0006Hp-6r
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2019 09:00:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41032)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iNGFr-0006Ex-Ms
 for grub-devel@gnu.org; Wed, 23 Oct 2019 09:00:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iNGFq-0004nF-G2
 for grub-devel@gnu.org; Wed, 23 Oct 2019 09:00:47 -0400
Received: from mx1.redhat.com ([209.132.183.28]:59760)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iNGFq-0004mj-7p
 for grub-devel@gnu.org; Wed, 23 Oct 2019 09:00:46 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id 384D8A707
 for <grub-devel@gnu.org>; Wed, 23 Oct 2019 13:00:45 +0000 (UTC)
Received: by mail-wm1-f71.google.com with SMTP id a81so5197995wma.4
 for <grub-devel@gnu.org>; Wed, 23 Oct 2019 06:00:45 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=HrEzbOYRv0LWCAO1IMMQVPCLxd7IaGZbvHtGsGMEoqg=;
 b=Y+MJ57Bf5SC3/xa3zj0EehHK4ycmeGVkDFUy8jJ+nTOv+vxnT+J4VpwrVrd+W9mm0m
 /P/musTfr1z8ftNcxKOaqGg/Z0YiP/8LUNusCDCTwatLXVAnsJgEpd+5en7OukhOpf6+
 jHP3h+VNiBoaiijJ4q0/N95RW7Mm0KONp1nLrnTEed/yj1nkaG1hpeZvb3pS21P1LmyP
 1cyYyHxfPkJRZckBAxKSo804kkOdjjrAUsuyjn6nUNg7Yj6YefzKzfD/gVpx4/0AO1tT
 j5ZrpJ1AU8R3Z3b1gZYOAbbtd+ejVV9X/QLhXX5n1nowreFeJKCw7H7vSV8X8sYB0pe8
 R8xQ==
X-Gm-Message-State: APjAAAWi7z1X7on8osiDZwaU6v8QJra59fSGJyJx/7eNlkHar5nriy1O
 wrUD911VwyDTdZTxeoJ42H5/lA+KM5BYvw3/65tQb30D/zzfc1z4I2angQPiGxF/tBHKeoqMyFB
 9wCl1OMnLL9s=
X-Received: by 2002:a05:600c:2196:: with SMTP id
 e22mr7684967wme.79.1571835643479; 
 Wed, 23 Oct 2019 06:00:43 -0700 (PDT)
X-Google-Smtp-Source: APXvYqxHajAJV557SPY6XebHOF/iupG+ozaOwpJXgS0Oj/KDx3A7PFVjsN7Kspeatwrsx8BJMbH4IQ==
X-Received: by 2002:a05:600c:2196:: with SMTP id
 e22mr7684935wme.79.1571835643173; 
 Wed, 23 Oct 2019 06:00:43 -0700 (PDT)
Received: from minerva.redhat.com ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id t123sm27423301wma.40.2019.10.23.06.00.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Oct 2019 06:00:42 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH v4 3/5] net/dhcp: Set net_<interface>_client{id,
 uuid} variables from DHCP options
Date: Wed, 23 Oct 2019 15:00:31 +0200
Message-Id: <20191023130034.12834-4-javierm@redhat.com>
X-Mailer: git-send-email 2.21.0
In-Reply-To: <20191023130034.12834-1-javierm@redhat.com>
References: <20191023130034.12834-1-javierm@redhat.com>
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
X-List-Received-Date: Wed, 23 Oct 2019 13:00:49 -0000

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

Changes in v4: None
Changes in v3:
- Use decimal numbers for the newly added DHCP client ID and UUID options=
.

Changes in v2:
- Use the existing grub_env_set_net_property() and remove duplicated code=
.

 grub-core/net/bootp.c | 48 +++++++++++++++++++++++++++++++++++--------
 include/grub/net.h    |  3 +++
 2 files changed, 43 insertions(+), 8 deletions(-)

diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
index 04cfbb04504..377006da938 100644
--- a/grub-core/net/bootp.c
+++ b/grub-core/net/bootp.c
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
@@ -406,6 +417,35 @@ grub_net_configure_by_dhcp_ack (const char *name,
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
+
+      opt +=3D 1;
+      opt_len -=3D 1;
+
+      char *val =3D grub_malloc (2 * opt_len + 4 + 1);
+      int i =3D 0;
+      int j =3D 0;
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
+    }
+
   inter->dhcp_ack =3D grub_malloc (size);
   if (inter->dhcp_ack)
     {
@@ -631,14 +671,6 @@ grub_net_process_dhcp (struct grub_net_buff *nb,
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
diff --git a/include/grub/net.h b/include/grub/net.h
index b5fedb28b9c..9668808dbca 100644
--- a/include/grub/net.h
+++ b/include/grub/net.h
@@ -454,6 +454,7 @@ struct grub_net_bootp_packet
=20
 enum
   {
+
     GRUB_NET_BOOTP_PAD =3D 0,
     GRUB_NET_BOOTP_NETMASK =3D 1,
     GRUB_NET_BOOTP_ROUTER =3D 3,
@@ -467,8 +468,10 @@ enum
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



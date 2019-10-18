Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iLNAZ-0002B5-Cv
	for mharc-grub-devel@gnu.org; Fri, 18 Oct 2019 03:59:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34133)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iLNAT-00029T-Ax
 for grub-devel@gnu.org; Fri, 18 Oct 2019 03:59:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iLNAR-0005KC-Ah
 for grub-devel@gnu.org; Fri, 18 Oct 2019 03:59:25 -0400
Received: from mx1.redhat.com ([209.132.183.28]:42282)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iLNAR-0005Ji-0P
 for grub-devel@gnu.org; Fri, 18 Oct 2019 03:59:23 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id DEC2FC028320
 for <grub-devel@gnu.org>; Fri, 18 Oct 2019 07:59:21 +0000 (UTC)
Received: by mail-wm1-f72.google.com with SMTP id z205so2320708wmb.7
 for <grub-devel@gnu.org>; Fri, 18 Oct 2019 00:59:21 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=RqV2MWQC55vumHDysn6ptPUUA5jbsAh4ZSV5ZzU5V7E=;
 b=sZ79AY34dSDTyT46C4EUpZbz/Soouz3ss2KdWRP7kDJibKorN0sjhw/ukKRxvp3JMX
 UEQm72e7LVQMQOlKe7UZ/l4qdDqCf5/bXi5KXGpceZYO5LB4HDAPLZFETB4ljOJsPs0f
 QTwlCY3VcavynYSFfwKnHzh/rfyesU1kFS0fMOHcRraByln0l4T4IzltKUSIbGP5b4VV
 jeA9ArruIqX4qtzxB2J4y2UW3ry4PFQTO0+xwmjCl8tupATH5YOcsTElzBVX7LfsRwuO
 XqLdUJSC0VbTOuUljs27VoB9JTyXy8NRqk95Wa1zntjSGv3dFLpuvslzpi9XieiKtkXN
 /+Kg==
X-Gm-Message-State: APjAAAVbBlpkkQ34U9mu2YD5QYr434lMVi+JZoXaoYL12RI7GnJl+kaw
 wRTGqfqOJ2iNgcRD8JpwFwmukj3Q9L91jehJVUPQeRMrBrceI1Qe1QcjFaddtMu8J21ikBbAOsf
 N7bpxi6DJU0o=
X-Received: by 2002:adf:da4a:: with SMTP id r10mr6840028wrl.356.1571385559993; 
 Fri, 18 Oct 2019 00:59:19 -0700 (PDT)
X-Google-Smtp-Source: APXvYqysXmlD2t4W7tPzT6ugIQfES2ZA8xCmCUh1JWUuV1zj2me8vIw5hDZ4h+yBWsHTA4FLHytdPg==
X-Received: by 2002:adf:da4a:: with SMTP id r10mr6840006wrl.356.1571385559732; 
 Fri, 18 Oct 2019 00:59:19 -0700 (PDT)
Received: from minerva.redhat.com ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id z22sm5198245wmf.2.2019.10.18.00.59.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Oct 2019 00:59:18 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH v2 2/3] Set net_<interface>_client{id,
 uuid} variables from DHCP options
Date: Fri, 18 Oct 2019 09:59:09 +0200
Message-Id: <20191018075910.31263-3-javierm@redhat.com>
X-Mailer: git-send-email 2.21.0
In-Reply-To: <20191018075910.31263-1-javierm@redhat.com>
References: <20191018075910.31263-1-javierm@redhat.com>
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
X-List-Received-Date: Fri, 18 Oct 2019 07:59:27 -0000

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

Changes in v2:
- Use the existing grub_env_set_net_property() and remove duplicated code=
.

 grub-core/net/bootp.c | 48 +++++++++++++++++++++++++++++++++++--------
 include/grub/net.h    |  2 ++
 2 files changed, 42 insertions(+), 8 deletions(-)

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
index 4a9069a1474..556c54e579f 100644
--- a/include/grub/net.h
+++ b/include/grub/net.h
@@ -462,6 +462,8 @@ enum
     GRUB_NET_BOOTP_DOMAIN =3D 0x0f,
     GRUB_NET_BOOTP_ROOT_PATH =3D 0x11,
     GRUB_NET_BOOTP_EXTENSIONS_PATH =3D 0x12,
+    GRUB_NET_BOOTP_CLIENT_ID =3D 0x3d,
+    GRUB_NET_BOOTP_CLIENT_UUID =3D 0x61,
     GRUB_NET_DHCP_REQUESTED_IP_ADDRESS =3D 50,
     GRUB_NET_DHCP_OVERLOAD =3D 52,
     GRUB_NET_DHCP_MESSAGE_TYPE =3D 53,
--=20
2.21.0



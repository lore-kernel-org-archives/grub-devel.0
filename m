Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iGWJe-0000hB-HO
	for mharc-grub-devel@gnu.org; Fri, 04 Oct 2019 18:44:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48804)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iGWJb-0000fH-EA
 for grub-devel@gnu.org; Fri, 04 Oct 2019 18:44:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iGWJa-0004js-AF
 for grub-devel@gnu.org; Fri, 04 Oct 2019 18:44:47 -0400
Received: from mx1.redhat.com ([209.132.183.28]:42066)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iGWJa-0004jl-2c
 for grub-devel@gnu.org; Fri, 04 Oct 2019 18:44:46 -0400
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id 11CEFC057F2C
 for <grub-devel@gnu.org>; Fri,  4 Oct 2019 22:44:45 +0000 (UTC)
Received: by mail-wr1-f69.google.com with SMTP id b6so3393929wrx.0
 for <grub-devel@gnu.org>; Fri, 04 Oct 2019 15:44:44 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=mZ2n1hE7OxLAmYWWgw5EJjqCh0hZuBOO4WXoWsglXbs=;
 b=GNlsWjd88k/wYYb1547RRhpX9mtFAndLrS7J8yiUoI3M/n2TE+zpXg7rEk4Hw5FHes
 Ie7fSdJtFk+nfm777SvlcRj3L6rO2sOKpOtl5BNqxZykPlGdWCDzLKzw8XGm0/l1rIj7
 6dbkBH4j+w1SLfCK9yMaoywtc2j7lyQShVYy+1X73+tvzG7XroZ7RSTivo9f9MNnxz3E
 6LvT0XtLujdkvZJ3Vc696X4LBIeuCuQk/bW/vzlpa4sN+53gN1RwjzOhXmLXvD5YoMpy
 eLC8n4f5ltT2AZHK3SM8srUKQogMP3GMaOelGHeF2JATSxaiU9E68vstqmqvdFxtxN0J
 8J8A==
X-Gm-Message-State: APjAAAVP7+UgcesrNioEos2vbv7pNuGB4hzUNxqi3uHxtm2Mmm1JsKJJ
 I8IDlJDZSa5UX09FK/tAvDkYlBrmiHEU3jqkyXVdAS95ONoEZd/vvNhwP+0JS37viqX4D2MVZe7
 3LWnhtHo+I8A=
X-Received: by 2002:adf:ce89:: with SMTP id r9mr5608816wrn.335.1570229083491; 
 Fri, 04 Oct 2019 15:44:43 -0700 (PDT)
X-Google-Smtp-Source: APXvYqxkHfF/5J4VuyeYFILQKA08y27y657TcL/LNOxBIOrXrvItgvsQaAI6LgO++iHUiwlCiGQLRw==
X-Received: by 2002:adf:ce89:: with SMTP id r9mr5608807wrn.335.1570229083283; 
 Fri, 04 Oct 2019 15:44:43 -0700 (PDT)
Received: from minerva.home ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id a204sm13033256wmh.21.2019.10.04.15.44.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Oct 2019 15:44:42 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH 1/3] Set net_<interface>_client{id,
 uuid} variables from DHCP options
Date: Sat,  5 Oct 2019 00:44:25 +0200
Message-Id: <20191004224427.22480-2-javierm@redhat.com>
X-Mailer: git-send-email 2.21.0
In-Reply-To: <20191004224427.22480-1-javierm@redhat.com>
References: <20191004224427.22480-1-javierm@redhat.com>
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
X-List-Received-Date: Fri, 04 Oct 2019 22:44:48 -0000

From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>

This patch sets a net_<interface>_clientid and net_<interface>_clientuuid
GRUB environment variables, using the DHCP client ID and UUID options if
these are found.

In the same way than net_<interface>_<option> variables are set for other
options such domain name, boot file, next server, etc.

Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 grub-core/net/bootp.c | 85 +++++++++++++++++++++++++++++++++++++++----
 include/grub/net.h    |  2 +
 2 files changed, 79 insertions(+), 8 deletions(-)

diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
index 04cfbb04504..0e6e41a1699 100644
--- a/grub-core/net/bootp.c
+++ b/grub-core/net/bootp.c
@@ -95,6 +95,49 @@ enum
 /* Max timeout when waiting for BOOTP/DHCP reply */
 #define GRUB_DHCP_MAX_PACKET_TIMEOUT 32
=20
+static char *
+grub_env_write_readonly (struct grub_env_var *var __attribute__ ((unused=
)),
+                         const char *val __attribute__ ((unused)))
+{
+  return NULL;
+}
+
+static void
+set_env_limn_ro (const char *intername, const char *suffix,
+                 const char *value, grub_size_t len)
+{
+  char *varname, *varvalue;
+  char *ptr;
+  varname =3D grub_xasprintf ("net_%s_%s", intername, suffix);
+  if (!varname)
+    return;
+  for (ptr =3D varname; *ptr; ptr++)
+    if (*ptr =3D=3D ':')
+      *ptr =3D '_';
+  varvalue =3D grub_malloc (len + 1);
+  if (!varvalue)
+    {
+      grub_free (varname);
+      return;
+    }
+
+  grub_memcpy (varvalue, value, len);
+  varvalue[len] =3D 0;
+  grub_env_set (varname, varvalue);
+  grub_register_variable_hook (varname, 0, grub_env_write_readonly);
+  grub_env_export (varname);
+  grub_free (varname);
+  grub_free (varvalue);
+}
+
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
@@ -152,6 +195,9 @@ again:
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
@@ -354,6 +400,37 @@ grub_net_configure_by_dhcp_ack (const char *name,
     }
   grub_net_add_ipv4_local (inter, mask);
=20
+  opt =3D find_dhcp_option (bp, size, GRUB_NET_BOOTP_CLIENT_ID, &opt_len=
);
+  if (opt)
+    {
+      set_env_limn_ro (name, "clientid", (char *) opt, opt_len);
+    }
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
+      set_env_limn_ro (name, "clientuuid", (char *) val, 2 * opt_len + 4=
);
+    }
+
   /* We do not implement dead gateway detection and the first entry SHOU=
LD
      be preferred one */
   opt =3D find_dhcp_option (bp, size, GRUB_NET_BOOTP_ROUTER, &opt_len);
@@ -631,14 +708,6 @@ grub_net_process_dhcp (struct grub_net_buff *nb,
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



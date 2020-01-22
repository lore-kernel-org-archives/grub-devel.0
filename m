Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iuDmE-0007AO-70
	for mharc-grub-devel@gnu.org; Wed, 22 Jan 2020 06:02:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33916)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iuDmA-00076O-1Y
 for grub-devel@gnu.org; Wed, 22 Jan 2020 06:02:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iuDm8-0001HT-RV
 for grub-devel@gnu.org; Wed, 22 Jan 2020 06:02:21 -0500
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:51624
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iuDm8-0001HG-NK
 for grub-devel@gnu.org; Wed, 22 Jan 2020 06:02:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1579690940;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=u0D7WP5n8jh4UDyZWtpFNBXUGClISD2R4/SyExcCXNA=;
 b=DLxIIbfSitjIcWGGCND4vpcoowRk3LOT8UBNpwyQEZCALboPW8a2Ln1hppdzjqSJ0SnpyH
 MKPu+BrTARpUrx0jC99ojBAcLRn4PkVGatgIFcGPUXLIC0y5zZdRlmNaVmNlXqMEq1vn6Q
 Rjhefxl0+gPPCSFBcxfmzak8IJc2Qv0=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-172-7KrnEfMiPEyVNf_GnfxgXQ-1; Wed, 22 Jan 2020 06:02:18 -0500
Received: by mail-wr1-f72.google.com with SMTP id h30so2848237wrh.5
 for <grub-devel@gnu.org>; Wed, 22 Jan 2020 03:02:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=4XBqMfB9wUv3aOVDMTYEX1qY/JTVhOchJaOQMN8z6oA=;
 b=TFHKbyFmQIEthwoTAv7MB//ySxXvWl3Li6foMFWq7rHcuT0iq7OxRaSW5k/uii1Ko/
 dEqC/HJ3f6ZEkASjZyE0QrxPNLrH5ghpWToJX635d+Yk3n9T/DhBg4IUjLtXOBqm4tXr
 ZMzempxhdLcni+LON0FCX96LHLmWPbprOoVyUGA6T7gOjVEvquZeblnh2/V4xdvYtGx3
 jX+5laIlSZ1cJG7B6jV23noK9/5n0wOgWafB6drsnqPyAD1R60swXsk5amJz66qwr9lz
 EX+VENd+Ox0jkmTUzgiu96DI2glty6iDlPAYwAzMgB34sB0bd6jlGSpn5hLrCdD0o/Mi
 9u2g==
X-Gm-Message-State: APjAAAXxf/a41JhJbyA+dtVC9AI8YDqpOslS2iovBO9ylagw68yCfFqk
 vUBPlHIuGyuVR33d/Tnm2x6jgdB4l0GCdeI468ys6rBqmETcnFreDzr6x/4HgV8fJoZWmW15Bfp
 plZgLHlADWpE=
X-Received: by 2002:a5d:6692:: with SMTP id l18mr10196784wru.382.1579690936865; 
 Wed, 22 Jan 2020 03:02:16 -0800 (PST)
X-Google-Smtp-Source: APXvYqyCz/yb7+Xorx2pxrjwyZYBkILZCpH/OgdfkgUU8vwKxHixuyBwd/eYIzxshijENq8moBRjUw==
X-Received: by 2002:a5d:6692:: with SMTP id l18mr10196761wru.382.1579690936598; 
 Wed, 22 Jan 2020 03:02:16 -0800 (PST)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 c2sm56546692wrp.46.2020.01.22.03.02.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 22 Jan 2020 03:02:15 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH v6 3/5] net/dhcp: Set net_<interface>_client{id,
 uuid} variables from DHCP options
Date: Wed, 22 Jan 2020 12:01:54 +0100
Message-Id: <20200122110157.1062269-4-javierm@redhat.com>
X-Mailer: git-send-email 2.24.1
In-Reply-To: <20200122110157.1062269-1-javierm@redhat.com>
References: <20200122110157.1062269-1-javierm@redhat.com>
MIME-Version: 1.0
X-MC-Unique: 7KrnEfMiPEyVNf_GnfxgXQ-1
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 205.139.110.120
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
X-List-Received-Date: Wed, 22 Jan 2020 11:02:24 -0000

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

Changes in v6: None
Changes in v5:
- Don't mix variable declaration and code.
- Don't initialize variable without need.
- Check for memory allocation failure.
- Add missing grub_free().

Changes in v4: None
Changes in v3:
- Use decimal numbers for the newly added DHCP client ID and UUID options.

Changes in v2:
- Use the existing grub_env_set_net_property() and remove duplicated code.

 grub-core/net/bootp.c | 52 ++++++++++++++++++++++++++++++++++++-------
 include/grub/net.h    |  2 ++
 2 files changed, 46 insertions(+), 8 deletions(-)

diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
index 04cfbb04504..351ec2b4565 100644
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
 find_dhcp_option (const struct grub_net_bootp_packet *bp, grub_size_t size=
,
 =09=09  grub_uint8_t opt_code, grub_uint8_t *opt_len)
@@ -152,6 +160,9 @@ again:
       if (i + taglength >=3D size)
 =09return NULL;
=20
+      grub_dprintf("net", "DHCP option %u (0x%02x) found with length %u.\n=
",
+                   tagtype, tagtype, taglength);
+
       /* FIXME RFC 3396 options concatentation */
       if (tagtype =3D=3D opt_code)
 =09{
@@ -406,6 +417,39 @@ grub_net_configure_by_dhcp_ack (const char *name,
   if (opt && opt_len)
     grub_env_set_net_property (name, "extensionspath", (const char *) opt,=
 opt_len);
  =20
+  opt =3D find_dhcp_option (bp, size, GRUB_NET_BOOTP_CLIENT_ID, &opt_len);
+  if (opt && opt_len)
+    grub_env_set_net_property (name, "clientid", (const char *) opt, opt_l=
en);
+
+  opt =3D find_dhcp_option (bp, size, GRUB_NET_BOOTP_CLIENT_UUID, &opt_len=
);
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
+          if ((i =3D=3D 3) || (i =3D=3D 5) || (i =3D=3D 7) || (i =3D=3D 9)=
)
+            {
+              j++;
+              val[2 * i + 1+ j] =3D '-';
+            }
+        }
+      grub_env_set_net_property (name, "clientuuid", (char *) val, 2 * opt=
_len + 4);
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
 =09=09  int argc, char **args)
diff --git a/include/grub/net.h b/include/grub/net.h
index b5fedb28b9c..c00b0ab117c 100644
--- a/include/grub/net.h
+++ b/include/grub/net.h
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
2.24.1



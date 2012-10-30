Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TTEBz-0003WV-2a
	for mharc-grub-devel@gnu.org; Tue, 30 Oct 2012 11:57:27 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56857)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TTEBn-0003Qa-GE
	for grub-devel@gnu.org; Tue, 30 Oct 2012 11:57:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TTEBi-0008G7-KK
	for grub-devel@gnu.org; Tue, 30 Oct 2012 11:57:15 -0400
Received: from e2.ny.us.ibm.com ([32.97.182.142]:57119)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TTEBi-0008FR-Fb
	for grub-devel@gnu.org; Tue, 30 Oct 2012 11:57:10 -0400
Received: from /spool/local
	by e2.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Tue, 30 Oct 2012 11:57:07 -0400
Received: from d01dlp03.pok.ibm.com (9.56.250.168)
	by e2.ny.us.ibm.com (192.168.1.102) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Tue, 30 Oct 2012 11:56:39 -0400
Received: from d01relay03.pok.ibm.com (d01relay03.pok.ibm.com [9.56.227.235])
	by d01dlp03.pok.ibm.com (Postfix) with ESMTP id CDB45C9009B
	for <grub-devel@gnu.org>; Tue, 30 Oct 2012 11:56:34 -0400 (EDT)
Received: from d01av01.pok.ibm.com (d01av01.pok.ibm.com [9.56.224.215])
	by d01relay03.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	q9UFuWlQ311384
	for <grub-devel@gnu.org>; Tue, 30 Oct 2012 11:56:33 -0400
Received: from d01av01.pok.ibm.com (loopback [127.0.0.1])
	by d01av01.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	q9UFuWlK006393
	for <grub-devel@gnu.org>; Tue, 30 Oct 2012 11:56:32 -0400
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av01.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	q9UFuVi1006313
	for <grub-devel@gnu.org>; Tue, 30 Oct 2012 11:56:32 -0400
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 90BC91600AA1; Tue, 30 Oct 2012 11:56:31 -0400 (EDT)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.235.141]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Tue, 30 Oct 2012 11:56:31 -0400
Date: Tue, 30 Oct 2012 11:56:31 -0400
Message-ID: <20121030115631.Horde.R-j6cJir309Qj-iveJbRu0A@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] Add Virtual LAN (VLAN) support
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_NvZ8u5ir309Qj-iveHVhu0A"
MIME-Version: 1.0
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 12103015-5112-0000-0000-00000E0126DB
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 32.97.182.142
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
X-List-Received-Date: Tue, 30 Oct 2012 15:57:25 -0000

This message is in MIME format.

--=_NvZ8u5ir309Qj-iveHVhu0A
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Hi all,

This patch adds support for virtual LAN (VLAN) tagging. VLAN tagging  
allows multiple VLANs in a bridged network to share the same physical  
network link but maintain isolation:

http://en.wikipedia.org/wiki/IEEE_802.1Q

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group

--=_NvZ8u5ir309Qj-iveHVhu0A
Content-Type: text/x-patch; charset=utf-8; name=vlantag_support.patch
Content-Language: NIL
Content-Disposition: attachment; size=5616; filename=vlantag_support.patch
Content-Transfer-Encoding: quoted-printable

=3D=3D=3D modified file 'ChangeLog'=0D
--- ChangeLog	2012-10-28 10:55:22 +0000=0D
+++ ChangeLog	2012-10-30 15:10:13 +0000=0D
@@ -1,3 +1,17 @@=0D
+2012-10-30  Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>=0D
+=0D
+	Virtual LAN (VLAN) support added.=0D
+=0D
+	* grub-core/kern/ieee1275/openfw.c (grub_ieee1275_parse_net_options):=0D
+	New function.=0D
+	* grub-core/kern/ieee1275/init.c (grub_machine_get_bootlocation):=0D
+	Increase buffer.  Add function.=0D
+	* grub-core/net/ethernet.c (send_ethernet_packet): Add vlan-tag=0D
+	validation.=0D
+	(grub_net_recv_ethernet_packet): Likewise.=0D
+	* include/grub/ieee1275/ieee1275.h: New proto.=0D
+	* include/grub/net.h: New define.=0D
+=0D
 2012-10-28  Gr=C3=A9goire Sutre  <gregoire.sutre@gmail.com>=0D
=0D
 	* util/grub.d/10_netbsd.in: Fix tab indentation and make sure=0D
=0D
=3D=3D=3D modified file 'grub-core/kern/ieee1275/init.c'=0D
--- grub-core/kern/ieee1275/init.c	2012-06-11 18:44:38 +0000=0D
+++ grub-core/kern/ieee1275/init.c	2012-10-29 19:08:55 +0000=0D
@@ -82,7 +82,7 @@=0D
 void=0D
 grub_machine_get_bootlocation (char **device, char **path)=0D
 {=0D
-  char bootpath[64]; /* XXX check length */=0D
+  char bootpath[256]; /* XXX check length */=0D
   char *filename;=0D
   char *type;=0D
=0D
@@ -102,6 +102,7 @@=0D
       char *dev, *canon;=0D
       char *ptr;=0D
       dev =3D grub_ieee1275_get_aliasdevname (bootpath);=0D
+      grub_ieee1275_parse_net_options (bootpath);=0D
       canon =3D grub_ieee1275_canonicalise_devname (dev);=0D
       ptr =3D canon + grub_strlen (canon) - 1;=0D
       while (ptr > canon && (*ptr =3D=3D ',' || *ptr =3D=3D ':'))=0D
=0D
=3D=3D=3D modified file 'grub-core/kern/ieee1275/openfw.c'=0D
--- grub-core/kern/ieee1275/openfw.c	2012-06-20 21:31:59 +0000=0D
+++ grub-core/kern/ieee1275/openfw.c	2012-10-29 17:26:41 +0000=0D
@@ -23,6 +23,7 @@=0D
 #include <grub/mm.h>=0D
 #include <grub/ieee1275/ieee1275.h>=0D
 #include <grub/net.h>=0D
+#include <grub/env.h>=0D
=0D
 enum grub_ieee1275_parse_type=0D
 {=0D
@@ -413,6 +414,35 @@=0D
   return ret;=0D
 }=0D
=0D
+int=0D
+grub_ieee1275_parse_net_options (const char *path)=0D
+{=0D
+  char *comma;=0D
+  char *args;=0D
+  char *option =3D 0;=0D
+=0D
+  args =3D grub_ieee1275_get_devargs (path);=0D
+  if (!args)=0D
+    /* There is no option.  */=0D
+    return -1;=0D
+=0D
+  do=0D
+    {=0D
+      comma =3D grub_strchr (args, ',');=0D
+      if (! comma)=0D
+        option =3D grub_strdup (args);=0D
+      else=0D
+        option =3D grub_strndup (args, (grub_size_t)(comma - args));=0D
+      args =3D comma + 1;=0D
+=0D
+      if (! grub_strncmp(option, "vtag", 4))=0D
+          grub_env_set ("vlan-tag", option + grub_strlen("vtag=3D"));=0D
+=0D
+    } while (comma);=0D
+=0D
+  return 0;=0D
+}=0D
+=0D
 char *=0D
 grub_ieee1275_get_device_type (const char *path)=0D
 {=0D
=0D
=3D=3D=3D modified file 'grub-core/net/ethernet.c'=0D
--- grub-core/net/ethernet.c	2011-10-13 18:53:22 +0000=0D
+++ grub-core/net/ethernet.c	2012-10-30 13:15:08 +0000=0D
@@ -23,6 +23,7 @@=0D
 #include <grub/net/arp.h>=0D
 #include <grub/net/netbuff.h>=0D
 #include <grub/net.h>=0D
+#include <grub/env.h>=0D
 #include <grub/time.h>=0D
 #include <grub/net/arp.h>=0D
=0D
@@ -56,10 +57,19 @@=0D
 {=0D
   struct etherhdr *eth;=0D
   grub_err_t err;=0D
-=0D
-  COMPILE_TIME_ASSERT (sizeof (*eth) < GRUB_NET_MAX_LINK_HEADER_SIZE);=0D
-=0D
-  err =3D grub_netbuff_push (nb, sizeof (*eth));=0D
+  grub_uint32_t vlantag =3D 0;=0D
+  grub_uint8_t etherhdr_size;=0D
+=0D
+  etherhdr_size =3D sizeof (*eth);=0D
+  COMPILE_TIME_ASSERT (sizeof (*eth) + 4 < GRUB_NET_MAX_LINK_HEADER_SIZE);=
=0D
+=0D
+  const char *vlantag_text =3D grub_env_get ("vlan-tag");=0D
+  if (vlantag_text !=3D 0) {=0D
+      etherhdr_size +=3D 4;=0D
+      vlantag =3D grub_strtoul (vlantag_text, 0, 16);=0D
+  }=0D
+=0D
+  err =3D grub_netbuff_push (nb, etherhdr_size);=0D
   if (err)=0D
     return err;=0D
   eth =3D (struct etherhdr *) nb->data;=0D
@@ -76,6 +86,19 @@=0D
 	return err;=0D
       inf->card->opened =3D 1;=0D
     }=0D
+=0D
+  /* Check if a vlan-tag is needed. */=0D
+  if (vlantag !=3D 0)=0D
+    {=0D
+      /* Move eth type to the right */=0D
+      grub_memcpy((char *) nb->data + etherhdr_size - 2,=0D
+                  (char *) nb->data + etherhdr_size - 6, 2);=0D
+=0D
+      /* Add the tag in the middle */=0D
+      grub_memcpy((char *) nb->data + etherhdr_size - 6,=0D
+                  &vlantag, 4);=0D
+    }=0D
+=0D
   return inf->card->driver->send (inf->card, nb);=0D
 }=0D
=0D
@@ -90,10 +113,23 @@=0D
   grub_net_link_level_address_t hwaddress;=0D
   grub_net_link_level_address_t src_hwaddress;=0D
   grub_err_t err;=0D
+  grub_uint8_t etherhdr_size =3D sizeof (*eth);=0D
+=0D
+  grub_uint16_t vlantag_identifier =3D 0;=0D
+  grub_memcpy (&vlantag_identifier, nb->data + etherhdr_size - 2, 2);=0D
+=0D
+  /* Check if a vlan-tag is present. */=0D
+  if (vlantag_identifier =3D=3D VLANTAG_IDENTIFIER)=0D
+    {=0D
+      etherhdr_size +=3D 4;=0D
+      /* Move eth type to the original position */=0D
+      grub_memcpy((char *) nb->data + etherhdr_size - 6,=0D
+                  (char *) nb->data + etherhdr_size - 2, 2);=0D
+    }=0D
=0D
   eth =3D (struct etherhdr *) nb->data;=0D
   type =3D grub_be_to_cpu16 (eth->type);=0D
-  err =3D grub_netbuff_pull (nb, sizeof (*eth));=0D
+  err =3D grub_netbuff_pull (nb, etherhdr_size);=0D
   if (err)=0D
     return err;=0D
=0D
=0D
=3D=3D=3D modified file 'include/grub/ieee1275/ieee1275.h'=0D
--- include/grub/ieee1275/ieee1275.h	2012-09-18 09:52:19 +0000=0D
+++ include/grub/ieee1275/ieee1275.h	2012-10-29 17:25:13 +0000=0D
@@ -210,5 +210,6 @@=0D
 char *EXPORT_FUNC(grub_ieee1275_get_aliasdevname) (const char *path);=0D
 char *EXPORT_FUNC(grub_ieee1275_canonicalise_devname) (const char *path);=
=0D
 char *EXPORT_FUNC(grub_ieee1275_get_device_type) (const char *path);=0D
+int EXPORT_FUNC(grub_ieee1275_parse_net_options) (const char *path);=0D
=0D
 #endif /* ! GRUB_IEEE1275_HEADER */=0D
=0D
=3D=3D=3D modified file 'include/grub/net.h'=0D
--- include/grub/net.h	2012-06-22 12:17:46 +0000=0D
+++ include/grub/net.h	2012-10-29 19:10:48 +0000=0D
@@ -523,4 +523,6 @@=0D
 #define GRUB_NET_TRIES 40=0D
 #define GRUB_NET_INTERVAL 400=0D
=0D
+#define VLANTAG_IDENTIFIER 0x8100=0D
+=0D
 #endif /* ! GRUB_NET_HEADER */=0D
=0D

--=_NvZ8u5ir309Qj-iveHVhu0A--



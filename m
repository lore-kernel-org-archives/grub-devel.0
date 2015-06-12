Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z3UQy-0008KJ-F4
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2015 15:16:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50069)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1Z3UQq-00089E-7b
	for grub-devel@gnu.org; Fri, 12 Jun 2015 15:16:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1Z3UQl-0006jU-6d
	for grub-devel@gnu.org; Fri, 12 Jun 2015 15:16:00 -0400
Received: from johnlane.plus.com ([212.159.104.145]:58545
	helo=sodium.amajohn.co.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1Z3UQk-0006ie-02
	for grub-devel@gnu.org; Fri, 12 Jun 2015 15:15:55 -0400
Received: by sodium.amajohn.co.uk (Postfix, from userid 1000)
	id 4CB71854; Fri, 12 Jun 2015 20:15:44 +0100 (BST)
Received: from [10.0.200.1] (hydrogen.amajohn.co.uk [10.0.200.1])
	by sodium.amajohn.co.uk (Postfix) with ESMTPSA id 15476843
	for <grub-devel@gnu.org>; Fri, 12 Jun 2015 20:15:41 +0100 (BST)
Message-ID: <557B2FD4.1030604@jelmail.com>
Date: Fri, 12 Jun 2015 20:15:32 +0100
From: John Lane <grub@jelmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.1.2
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Patches to cryptomount (plain support, keyfiles and LUKS detached
	headers)
References: <548EC66C.2050006@jelmail.com> <54C165DD.4010109@gmail.com>
In-Reply-To: <54C165DD.4010109@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="CDxjm83q940Vs5CBgCwsm62kJcbHlnDoB"
X-Outbound-Checked: Yes
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 212.159.104.145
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
X-List-Received-Date: Fri, 12 Jun 2015 19:16:05 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--CDxjm83q940Vs5CBgCwsm62kJcbHlnDoB
Content-Type: multipart/mixed;
 boundary="------------080608050405030702040309"

This is a multi-part message in MIME format.
--------------080608050405030702040309
Content-Type: multipart/alternative;
 boundary="------------060307090706050704030500"


--------------060307090706050704030500
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

I did some work a while ago to update the crypto routines to support
LUKS detached headers.
I've been busy on other things but just found some time to update to the
current master head.

On 22/01/15 21:04, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 15.12.2014 12:30, John Lane wrote:
>> Hello, I've been working over the past couple of weeks on adding some
>> functionality to the "cryptomount" command to support plain-mode
>> dm-crypt, keyfiles and LUKS detached headers. I've put my work on GitH=
ub
>> and written a few notes on http://grub.johnlane.ie, along with my
>> patches. I believe this is the right list to post this kind of thing o=
n.
>>
> Sorry, we cannot accept patches which aren't sent to this ml by author.=

I've attached the patches here. They apply clean to c945ca75.
> I'm not sure that all features are good. For starters plain mode is jus=
t
> difficult to setup and use. Please provide usecases not already covered=

> by current features.

My target was to establish LUKS volumes with detached headers and key
files and this is not already covered by current features.

My specific use-case is booting secured systems where the boot
environment (Grub, LUKS headers and keys) is contained on removable
media such as a USB key. The non-removable hard-drive has no boot code
on it; it just appears as an unformatted disk unless the removable key
is used.

To support this, it was necessary to add support to Grub for detached
LUKS headers and keys.

I am aware of a number of other people enquiring about this specific
functionality so I am not alone in thinking it's a valid use-case.

Regarding plain mode,  I don't understand why plain mode is "difficult
to setup and use". I did the work on plain mode at the same time because
one of the disks that I needed to work with was a plain mode disk. I
asked about the existing but non-functioning "peter/devmapper" branch
and spent some time trying to get that to work. In the end, and as I
understand how LUKS uses dm-crypt, it seemed better to re-use the
existing code base in the cryptodisk routines because this is more
current, used and tested. By doing that I was able to get it to work
very quickly.

I've been using my changes in daily use since my original postings last
December. I've just updated to the latest head and the patches still
merge cleanly.

I'd appreciate it if these changes could be considered. If any more
information would be useful please let me know.

>> I can explain in detail what I did if there's interest in what I've
>> done. I haven't added much code -  I mostly made use of what was alrea=
dy
>> there, using it in different ways to support some additional use-cases=

>> that I needed.
>>
>> Best,
>> John Lane
>>
>>
>>
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--------------060307090706050704030500
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>
    <meta content=3D"text/html; charset=3Dutf-8" http-equiv=3D"Content-Ty=
pe">
  </head>
  <body bgcolor=3D"#FFFFFF" text=3D"#000000">
    <div class=3D"moz-cite-prefix">I did some work a while ago to update
      the crypto routines to support LUKS detached headers.<br>
      I've been busy on other things but just found some time to update
      to the current master head.<br>
      <br>
      On 22/01/15 21:04, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote=
:<br>
    </div>
    <blockquote cite=3D"mid:54C165DD.4010109@gmail.com" type=3D"cite">
      <pre wrap=3D"">On 15.12.2014 12:30, John Lane wrote:
</pre>
      <blockquote type=3D"cite">
        <pre wrap=3D"">Hello, I've been working over the past couple of w=
eeks on adding some
functionality to the "cryptomount" command to support plain-mode
dm-crypt, keyfiles and LUKS detached headers. I've put my work on GitHub
and written a few notes on <a class=3D"moz-txt-link-freetext" href=3D"htt=
p://grub.johnlane.ie">http://grub.johnlane.ie</a>, along with my
patches. I believe this is the right list to post this kind of thing on.

</pre>
      </blockquote>
      <pre wrap=3D"">Sorry, we cannot accept patches which aren't sent to=
 this ml by author.</pre>
    </blockquote>
    I've attached the patches here. They apply clean to c945ca75.<br>
    <blockquote cite=3D"mid:54C165DD.4010109@gmail.com" type=3D"cite">
      <pre wrap=3D"">
I'm not sure that all features are good. For starters plain mode is just
difficult to setup and use. Please provide usecases not already covered
by current features.</pre>
    </blockquote>
    <br>
    My target was to establish LUKS volumes with detached headers and
    key files and this is not already covered by current features.<br>
    <br>
    My specific use-case is booting secured systems where the boot
    environment (Grub, LUKS headers and keys) is contained on removable
    media such as a USB key. The non-removable hard-drive has no boot
    code on it; it just appears as an unformatted disk unless the
    removable key is used.<br>
    <br>
    To support this, it was necessary to add support to Grub for
    detached LUKS headers and keys.<br>
    <br>
    I am aware of a number of other people enquiring about this specific
    functionality so I am not alone in thinking it's a valid use-case.<br=
>
    <br>
    Regarding plain mode,=C2=A0 I don't understand why plain mode is
    "difficult to setup and use". I did the work on plain mode at the
    same time because one of the disks that I needed to work with was a
    plain mode disk. I asked about the existing but non-functioning
    "peter/devmapper" branch and spent some time trying to get that to
    work. In the end, and as I understand how LUKS uses dm-crypt, it
    seemed better to re-use the existing code base in the cryptodisk
    routines because this is more current, used and tested. By doing
    that I was able to get it to work very quickly.<br>
    <br>
    I've been using my changes in daily use since my original postings
    last December. I've just updated to the latest head and the patches
    still merge cleanly. <br>
    <br>
    I'd appreciate it if these changes could be considered. If any more
    information would be useful please let me know. <br>
    <br>
    <blockquote cite=3D"mid:54C165DD.4010109@gmail.com" type=3D"cite">
      <blockquote type=3D"cite">
        <pre wrap=3D"">I can explain in detail what I did if there's inte=
rest in what I've
done. I haven't added much code -  I mostly made use of what was already
there, using it in different ways to support some additional use-cases
that I needed.

Best,
John Lane






_______________________________________________
Grub-devel mailing list
<a class=3D"moz-txt-link-abbreviated" href=3D"mailto:Grub-devel@gnu.org">=
Grub-devel@gnu.org</a>
<a class=3D"moz-txt-link-freetext" href=3D"https://lists.gnu.org/mailman/=
listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a=
>

</pre>
      </blockquote>
      <pre wrap=3D"">

</pre>
      <br>
      <fieldset class=3D"mimeAttachmentHeader"></fieldset>
      <br>
      <pre wrap=3D"">_______________________________________________
Grub-devel mailing list
<a class=3D"moz-txt-link-abbreviated" href=3D"mailto:Grub-devel@gnu.org">=
Grub-devel@gnu.org</a>
<a class=3D"moz-txt-link-freetext" href=3D"https://lists.gnu.org/mailman/=
listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a=
>
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------060307090706050704030500--

--------------080608050405030702040309
Content-Type: text/x-patch;
 name="0001-Cryptomount-support-for-hyphens-in-UUID.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="0001-Cryptomount-support-for-hyphens-in-UUID.patch"

=46rom be5328baa13459fddcef2e55fde398eb6932ebf5 Mon Sep 17 00:00:00 2001
From: John Lane <john@lane.uk.net>
Date: Sat, 29 Nov 2014 18:59:43 +0000
Subject: [PATCH 1/1] Cryptomount support for hyphens in UUID

---
 grub-core/disk/cryptodisk.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index f0e3a90..cdb9950 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -103,6 +103,14 @@ gf_mul_be (grub_uint8_t *o, const grub_uint8_t *a, c=
onst grub_uint8_t *b)
     }
 }
=20
+void
+grub_crypto_uuid_dehyphenate(char *uuid)
+{
+  char *s, *d;
+  for (s=3Dd=3Duuid;(*d=3D*s);d+=3D(*s++!=3D'-'));
+}
+
+
 static gcry_err_code_t
 grub_crypto_pcbc_decrypt (grub_crypto_cipher_handle_t cipher,
 			 void *out, void *in, grub_size_t size,
@@ -488,6 +496,7 @@ grub_cryptodisk_open (const char *name, grub_disk_t d=
isk)
=20
   if (grub_memcmp (name, "cryptouuid/", sizeof ("cryptouuid/") - 1) =3D=3D=
 0)
     {
+      grub_crypto_uuid_dehyphenate((char *)name + sizeof ("cryptouuid/")=
);
       for (dev =3D cryptodisk_list; dev !=3D NULL; dev =3D dev->next)
 	if (grub_strcasecmp (name + sizeof ("cryptouuid/") - 1, dev->uuid) =3D=3D=
 0)
 	  break;
@@ -925,6 +934,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int=
 argc, char **args)
     {
       grub_cryptodisk_t dev;
=20
+      grub_crypto_uuid_dehyphenate(args[0]);
       dev =3D grub_cryptodisk_get_by_uuid (args[0]);
       if (dev)
 	{
--=20
2.1.2


--------------080608050405030702040309
Content-Type: text/x-patch;
 name="0002-Cryptomount-support-LUKS-detached-header.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="0002-Cryptomount-support-LUKS-detached-header.patch"

=46rom b6bc9bb59d1245a8510948cc5bf51112aa005506 Mon Sep 17 00:00:00 2001
From: John Lane <john@lane.uk.net>
Date: Sun, 30 Nov 2014 19:47:49 +0000
Subject: [PATCH 1/1] Cryptomount support LUKS detached header

---
 grub-core/disk/cryptodisk.c | 20 ++++++++++++++++----
 grub-core/disk/geli.c       |  7 +++++--
 grub-core/disk/luks.c       | 45 +++++++++++++++++++++++++++++++++++++--=
------
 include/grub/cryptodisk.h   |  5 +++--
 4 files changed, 61 insertions(+), 16 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index cdb9950..ef832a2 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -40,6 +40,7 @@ static const struct grub_arg_option options[] =3D
     /* TRANSLATORS: It's still restricted to cryptodisks only.  */
     {"all", 'a', 0, N_("Mount all."), 0, 0},
     {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."), 0, 0=
},
+    {"header", 'H', 0, N_("Read LUKS header from file"), 0, ARG_TYPE_STR=
ING},
     {0, 0, 0, 0, 0, 0}
   };
=20
@@ -804,6 +805,7 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)
=20
 static int check_boot, have_it;
 static char *search_uuid;
+static grub_file_t hdr;
=20
 static void
 cryptodisk_close (grub_cryptodisk_t dev)
@@ -828,13 +830,13 @@ grub_cryptodisk_scan_device_real (const char *name,=
 grub_disk_t source)
=20
   FOR_CRYPTODISK_DEVS (cr)
   {
-    dev =3D cr->scan (source, search_uuid, check_boot);
+    dev =3D cr->scan (source, search_uuid, check_boot, hdr);
     if (grub_errno)
       return grub_errno;
     if (!dev)
       continue;
    =20
-    err =3D cr->recover_key (source, dev);
+    err =3D cr->recover_key (source, dev, hdr);
     if (err)
     {
       cryptodisk_close (dev);
@@ -875,7 +877,7 @@ grub_cryptodisk_cheat_mount (const char *sourcedev, c=
onst char *cheat)
=20
   FOR_CRYPTODISK_DEVS (cr)
   {
-    dev =3D cr->scan (source, search_uuid, check_boot);
+    dev =3D cr->scan (source, search_uuid, check_boot,0);
     if (grub_errno)
       return grub_errno;
     if (!dev)
@@ -929,6 +931,16 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, in=
t argc, char **args)
   if (argc < 1 && !state[1].set && !state[2].set)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
=20
+  if (state[3].set)
+    {
+      hdr =3D grub_file_open (state[3].arg);
+      if (!hdr)
+        return grub_errno;
+      grub_printf ("\nUsing detached header %s\n", state[3].arg);
+    }
+  else
+    hdr =3D NULL;
+
   have_it =3D 0;
   if (state[0].set)
     {
@@ -1127,7 +1139,7 @@ GRUB_MOD_INIT (cryptodisk)
 {
   grub_disk_dev_register (&grub_cryptodisk_dev);
   cmd =3D grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
-			      N_("SOURCE|-u UUID|-a|-b"),
+			      N_("SOURCE|-u UUID|-a|-b|-H file"),
 			      N_("Mount a crypto device."), options);
   grub_procfs_register ("luks_script", &luks_script);
 }
diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
index 1727341..b7f37b6 100644
--- a/grub-core/disk/geli.c
+++ b/grub-core/disk/geli.c
@@ -52,6 +52,7 @@
 #include <grub/dl.h>
 #include <grub/err.h>
 #include <grub/disk.h>
+#include <grub/file.h>
 #include <grub/crypto.h>
 #include <grub/partition.h>
 #include <grub/i18n.h>
@@ -239,7 +240,8 @@ grub_util_get_geli_uuid (const char *dev)
=20
 static grub_cryptodisk_t
 configure_ciphers (grub_disk_t disk, const char *check_uuid,
-		   int boot_only)
+		   int boot_only,
+		   grub_file_t hdr __attribute__ ((unused)) )
 {
   grub_cryptodisk_t newdev;
   struct grub_geli_phdr header;
@@ -394,7 +396,8 @@ configure_ciphers (grub_disk_t disk, const char *chec=
k_uuid,
 }
=20
 static grub_err_t
-recover_key (grub_disk_t source, grub_cryptodisk_t dev)
+recover_key (grub_disk_t source, grub_cryptodisk_t dev,
+	     grub_file_t hdr __attribute__ ((unused)) )
 {
   grub_size_t keysize;
   grub_uint8_t digest[GRUB_CRYPTO_MAX_MDLEN];
diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
index 86c50c6..66e64c0 100644
--- a/grub-core/disk/luks.c
+++ b/grub-core/disk/luks.c
@@ -23,6 +23,7 @@
 #include <grub/dl.h>
 #include <grub/err.h>
 #include <grub/disk.h>
+#include <grub/file.h>
 #include <grub/crypto.h>
 #include <grub/partition.h>
 #include <grub/i18n.h>
@@ -66,7 +67,7 @@ gcry_err_code_t AF_merge (const gcry_md_spec_t * hash, =
grub_uint8_t * src,
=20
 static grub_cryptodisk_t
 configure_ciphers (grub_disk_t disk, const char *check_uuid,
-		   int check_boot)
+		   int check_boot, grub_file_t hdr)
 {
   grub_cryptodisk_t newdev;
   const char *iptr;
@@ -86,11 +87,21 @@ configure_ciphers (grub_disk_t disk, const char *chec=
k_uuid,
   int benbi_log =3D 0;
   grub_err_t err;
=20
+  err =3D GRUB_ERR_NONE;
+
   if (check_boot)
     return NULL;
=20
   /* Read the LUKS header.  */
-  err =3D grub_disk_read (disk, 0, 0, sizeof (header), &header);
+  if (hdr)
+  {
+    grub_file_seek (hdr, 0);
+    if (grub_file_read (hdr, &header, sizeof (header)) !=3D sizeof (head=
er))
+        err =3D GRUB_ERR_READ_ERROR;
+  }
+  else
+    err =3D grub_disk_read (disk, 0, 0, sizeof (header), &header);
+
   if (err)
     {
       if (err =3D=3D GRUB_ERR_OUT_OF_RANGE)
@@ -304,12 +315,14 @@ configure_ciphers (grub_disk_t disk, const char *ch=
eck_uuid,
   grub_memcpy (newdev->uuid, uuid, sizeof (newdev->uuid));
   newdev->modname =3D "luks";
   COMPILE_TIME_ASSERT (sizeof (newdev->uuid) >=3D sizeof (uuid));
+
   return newdev;
 }
=20
 static grub_err_t
 luks_recover_key (grub_disk_t source,
-		  grub_cryptodisk_t dev)
+		  grub_cryptodisk_t dev,
+	          grub_file_t hdr)
 {
   struct grub_luks_phdr header;
   grub_size_t keysize;
@@ -321,8 +334,19 @@ luks_recover_key (grub_disk_t source,
   grub_err_t err;
   grub_size_t max_stripes =3D 1;
   char *tmp;
+  grub_uint32_t sector;
+
+  err =3D GRUB_ERR_NONE;
+
+  if (hdr)
+  {
+    grub_file_seek (hdr, 0);
+    if (grub_file_read (hdr, &header, sizeof (header)) !=3D sizeof (head=
er))
+        err =3D GRUB_ERR_READ_ERROR;
+  }
+  else
+    err =3D grub_disk_read (source, 0, 0, sizeof (header), &header);
=20
-  err =3D grub_disk_read (source, 0, 0, sizeof (header), &header);
   if (err)
     return err;
=20
@@ -391,13 +415,18 @@ luks_recover_key (grub_disk_t source,
 	  return grub_crypto_gcry_error (gcry_err);
 	}
=20
+      sector =3D grub_be_to_cpu32 (header.keyblock[i].keyMaterialOffset)=
;
       length =3D (keysize * grub_be_to_cpu32 (header.keyblock[i].stripes=
));
=20
       /* Read and decrypt the key material from the disk.  */
-      err =3D grub_disk_read (source,
-			    grub_be_to_cpu32 (header.keyblock
-					      [i].keyMaterialOffset), 0,
-			    length, split_key);
+      if (hdr)
+        {
+	  grub_file_seek (hdr, sector * 512);
+          if (grub_file_read (hdr, split_key, length) !=3D (grub_ssize_t=
)length)
+            err =3D GRUB_ERR_READ_ERROR;
+        }
+      else
+        err =3D grub_disk_read (source, sector, 0, length, split_key);
       if (err)
 	{
 	  grub_free (split_key);
diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
index f2ad2a7..16dee3c 100644
--- a/include/grub/cryptodisk.h
+++ b/include/grub/cryptodisk.h
@@ -20,6 +20,7 @@
 #define GRUB_CRYPTODISK_HEADER	1
=20
 #include <grub/disk.h>
+#include <grub/file.h>
 #include <grub/crypto.h>
 #include <grub/list.h>
 #ifdef GRUB_UTIL
@@ -106,8 +107,8 @@ struct grub_cryptodisk_dev
   struct grub_cryptodisk_dev **prev;
=20
   grub_cryptodisk_t (*scan) (grub_disk_t disk, const char *check_uuid,
-			     int boot_only);
-  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t dev);
+			     int boot_only, grub_file_t hdr);
+  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t dev, gr=
ub_file_t hdr);
 };
 typedef struct grub_cryptodisk_dev *grub_cryptodisk_dev_t;
=20
--=20
2.1.2


--------------080608050405030702040309
Content-Type: text/x-patch;
 name="0003-Cryptomount-support-plain-dm-crypt-and-key-files.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename*0="0003-Cryptomount-support-plain-dm-crypt-and-key-files.patch"

=46rom 3a50cd9b4cb7b9e00df60edb480896bd24471511 Mon Sep 17 00:00:00 2001
From: John Lane <john@lane.uk.net>
Date: Tue, 9 Dec 2014 17:17:16 +0000
Subject: [PATCH 1/1] Cryptomount support plain dm-crypt and key files

---
 grub-core/disk/cryptodisk.c | 338 ++++++++++++++++++++++++++++++++++++++=
+++++-
 grub-core/disk/geli.c       |   4 +-
 grub-core/disk/luks.c       | 248 +++++---------------------------
 include/grub/cryptodisk.h   |  17 ++-
 4 files changed, 388 insertions(+), 219 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 7119c91..28e4b46 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -41,6 +41,15 @@ static const struct grub_arg_option options[] =3D
     {"all", 'a', 0, N_("Mount all."), 0, 0},
     {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."), 0, 0=
},
     {"header", 'H', 0, N_("Read LUKS header from file"), 0, ARG_TYPE_STR=
ING},
+    {"plain", 'p', 0, N_("Plain (no LUKS header)"), 0, ARG_TYPE_NONE},
+    {"cipher", 'c', 0, N_("Plain mode cipher"), 0, ARG_TYPE_STRING},
+    {"digest", 'd', 0, N_("Plain mode passphrase digest (hash)"), 0, ARG=
_TYPE_STRING},
+    {"offset", 'o', 0, N_("Plain mode data sector offset"), 0, ARG_TYPE_=
INT},
+    {"size", 's', 0, N_("Size of raw device (sectors, defaults to whole =
device)"), 0, ARG_TYPE_INT},
+    {"keyfile", 'k', 0, N_("Key file"), 0, ARG_TYPE_STRING},
+    {"key-size", 'K', 0, N_("Set key size (bits)"), 0, ARG_TYPE_INT},
+    {"keyfile-offset", 'O', 0, N_("Key file offset (bytes)"), 0, ARG_TYP=
E_INT},
+    {"keyfile-size", 'S', 0, N_("Key file data size (bytes)"), 0, ARG_TY=
PE_INT},
     {0, 0, 0, 0, 0, 0}
   };
=20
@@ -806,6 +815,8 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)
 static int check_boot, have_it;
 static char *search_uuid;
 static grub_file_t hdr;
+static grub_uint8_t *key, keyfile_buffer[GRUB_CRYPTODISK_MAX_KEYFILE_SIZ=
E];
+static grub_size_t keyfile_size;
=20
 static void
 cryptodisk_close (grub_cryptodisk_t dev)
@@ -836,7 +847,7 @@ grub_cryptodisk_scan_device_real (const char *name, g=
rub_disk_t source)
     if (!dev)
       continue;
    =20
-    err =3D cr->recover_key (source, dev, hdr);
+    err =3D cr->recover_key (source, dev, hdr, key, keyfile_size);
     if (err)
     {
       cryptodisk_close (dev);
@@ -923,6 +934,48 @@ grub_cryptodisk_scan_device (const char *name,
   return have_it && search_uuid ? 1 : 0;
 }
=20
+/* Hashes a passphrase into a key and stores it with cipher. */
+static gcry_err_code_t
+set_passphrase (grub_cryptodisk_t dev, grub_size_t keysize, const char *=
passphrase)
+{
+  grub_uint8_t derived_hash[GRUB_CRYPTODISK_MAX_KEYLEN * 2], *dh =3D der=
ived_hash;
+  char *p;
+  unsigned int round, i;
+  unsigned int len, size;
+
+  /* Need no passphrase if there's no key */
+  if (keysize =3D=3D 0)
+    return GPG_ERR_INV_KEYLEN;
+
+  /* Hack to support the "none" hash */
+  if (dev->hash)
+    len =3D dev->hash->mdlen;
+  else
+    len =3D grub_strlen (passphrase);
+
+  if (keysize > GRUB_CRYPTODISK_MAX_KEYLEN || len > GRUB_CRYPTODISK_MAX_=
KEYLEN)
+    return GPG_ERR_INV_KEYLEN;
+
+  p =3D grub_malloc (grub_strlen (passphrase) + 2 + keysize / len);
+  if (!p)
+    return grub_errno;
+
+  for (round =3D 0, size =3D keysize; size; round++, dh +=3D len, size -=
=3D len)
+    {
+      for (i =3D 0; i < round; i++)
+	p[i] =3D 'A';
+
+      grub_strcpy (p + i, passphrase);
+
+      if (len > size)
+	len =3D size;
+
+      grub_crypto_hash (dev->hash, dh, p, grub_strlen (p));
+    }
+
+  return grub_cryptodisk_setkey (dev, derived_hash, keysize);
+}
+
 static grub_err_t
 grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)=

 {
@@ -931,17 +984,44 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, i=
nt argc, char **args)
   if (argc < 1 && !state[1].set && !state[2].set)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
=20
-  if (state[3].set)
+  if (state[3].set) /* LUKS detached header */
     {
+      if (state[0].set) /* Cannot use UUID lookup with detached header *=
/
+        return GRUB_ERR_BAD_ARGUMENT;
+
       hdr =3D grub_file_open (state[3].arg);
       if (!hdr)
         return grub_errno;
-      grub_printf ("\nUsing detached header %s\n", state[3].arg);
     }
   else
     hdr =3D NULL;
=20
   have_it =3D 0;
+
+  if (state[9].set) /* Key file */
+    {
+      grub_file_t keyfile;
+      int keyfile_offset;
+
+      key =3D keyfile_buffer;
+      keyfile_offset =3D state[11].set ? grub_strtoul (state[11].arg, 0,=
 0) : 0;
+      keyfile_size =3D state[12].set ? grub_strtoul (state[12].arg, 0, 0=
) : \
+		                             GRUB_CRYPTODISK_MAX_KEYFILE_SIZE;
+
+      keyfile =3D grub_file_open (state[9].arg);
+      if (!keyfile)
+        return grub_errno;
+
+      if (grub_file_seek (keyfile, keyfile_offset) =3D=3D (grub_off_t)-1=
)
+        return grub_errno;
+
+      keyfile_size =3D grub_file_read (keyfile, key, keyfile_size);
+      if (keyfile_size =3D=3D (grub_size_t)-1)
+         return grub_errno;
+    }
+  else
+    key =3D NULL;
+
   if (state[0].set)
     {
       grub_cryptodisk_t dev;
@@ -1002,7 +1082,64 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, =
int argc, char **args)
 	  return GRUB_ERR_NONE;
 	}
=20
-      err =3D grub_cryptodisk_scan_device_real (args[0], disk);
+      if (state[4].set) /* Plain mode */
+        {
+          char *cipher;
+          char *mode;
+          char *digest;
+          int offset, size, key_size;
+
+          cipher =3D grub_strdup (state[5].set ? state[5].arg : GRUB_CRY=
PTODISK_PLAIN_CIPHER);
+          digest =3D grub_strdup (state[6].set ? state[6].arg : GRUB_CRY=
PTODISK_PLAIN_DIGEST);
+          offset =3D state[7].set ? grub_strtoul (state[7].arg, 0, 0) : =
0;
+          size   =3D state[8].set ? grub_strtoul (state[8].arg, 0, 0) : =
0;
+          key_size =3D ( state[10].set ? grub_strtoul (state[10].arg, 0,=
 0) \
+			             : GRUB_CRYPTODISK_PLAIN_KEYSIZE ) / 8;
+
+          /* no strtok, do it manually */
+          mode =3D grub_strchr(cipher,'-');
+          if (!mode)
+            return GRUB_ERR_BAD_ARGUMENT;
+          else
+            *mode++ =3D 0;
+
+          grub_printf ("\nCipher=3D'%s' mode=3D'%s'\n", cipher, mode);
+          dev =3D grub_cryptodisk_create (disk, NULL, cipher, mode, dige=
st);
+
+          dev->offset =3D offset;
+	  if (size) dev->total_length =3D size;
+
+          if (key)
+	    {
+              err =3D grub_cryptodisk_setkey (dev, key, key_size);
+              if (err)
+                return err;
+	    }
+	  else
+	    {
+              char passphrase[GRUB_CRYPTODISK_MAX_PASSPHRASE] =3D "";
+
+              grub_printf_ (N_("Enter passphrase for %s: "), diskname);
+              if (!grub_password_get (passphrase, GRUB_CRYPTODISK_MAX_PA=
SSPHRASE))
+                return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase no=
t supplied");
+
+              err =3D set_passphrase (dev, key_size, passphrase);
+              if (err)
+                {
+                  grub_crypto_cipher_close (dev->cipher);
+                  return err;
+                }
+	    }
+
+          grub_cryptodisk_insert (dev, diskname, disk);
+
+          grub_free (cipher);
+          grub_free (digest);
+
+          err =3D GRUB_ERR_NONE;
+        }
+      else
+        err =3D grub_cryptodisk_scan_device_real (args[0], disk);
=20
       grub_disk_close (disk);
=20
@@ -1127,6 +1264,197 @@ luks_script_get (grub_size_t *sz)
   return ret;
 }
=20
+grub_cryptodisk_t
+grub_cryptodisk_create (grub_disk_t disk, char *uuid,
+		   char *ciphername, char *ciphermode, char *hashspec)
+{
+  grub_cryptodisk_t newdev;
+  char *cipheriv =3D NULL;
+  grub_crypto_cipher_handle_t cipher =3D NULL, secondary_cipher =3D NULL=
;
+  grub_crypto_cipher_handle_t essiv_cipher =3D NULL;
+  const gcry_md_spec_t *hash =3D NULL, *essiv_hash =3D NULL;
+  const struct gcry_cipher_spec *ciph;
+  grub_cryptodisk_mode_t mode;
+  grub_cryptodisk_mode_iv_t mode_iv =3D GRUB_CRYPTODISK_MODE_IV_PLAIN64;=

+  int benbi_log =3D 0;
+
+  if (!uuid)
+    uuid =3D (char*)"00000000000000000000000000000000";
+
+  ciph =3D grub_crypto_lookup_cipher_by_name (ciphername);
+  if (!ciph)
+    {
+      grub_error (GRUB_ERR_FILE_NOT_FOUND, "Cipher %s isn't available",
+		  ciphername);
+      return NULL;
+    }
+
+  /* Configure the cipher used for the bulk data.  */
+  cipher =3D grub_crypto_cipher_open (ciph);
+  if (!cipher)
+    return NULL;
+
+  /* Configure the cipher mode.  */
+  if (grub_strcmp (ciphermode, "ecb") =3D=3D 0)
+    {
+      mode =3D GRUB_CRYPTODISK_MODE_ECB;
+      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_PLAIN;
+      cipheriv =3D NULL;
+    }
+  else if (grub_strcmp (ciphermode, "plain") =3D=3D 0)
+    {
+      mode =3D GRUB_CRYPTODISK_MODE_CBC;
+      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_PLAIN;
+      cipheriv =3D NULL;
+    }
+  else if (grub_memcmp (ciphermode, "cbc-", sizeof ("cbc-") - 1) =3D=3D =
0)
+    {
+      mode =3D GRUB_CRYPTODISK_MODE_CBC;
+      cipheriv =3D ciphermode + sizeof ("cbc-") - 1;
+    }
+  else if (grub_memcmp (ciphermode, "pcbc-", sizeof ("pcbc-") - 1) =3D=3D=
 0)
+    {
+      mode =3D GRUB_CRYPTODISK_MODE_PCBC;
+      cipheriv =3D ciphermode + sizeof ("pcbc-") - 1;
+    }
+  else if (grub_memcmp (ciphermode, "xts-", sizeof ("xts-") - 1) =3D=3D =
0)
+    {
+      mode =3D GRUB_CRYPTODISK_MODE_XTS;
+      cipheriv =3D ciphermode + sizeof ("xts-") - 1;
+      secondary_cipher =3D grub_crypto_cipher_open (ciph);
+      if (!secondary_cipher)
+	{
+	  grub_crypto_cipher_close (cipher);
+	  return NULL;
+	}
+      if (cipher->cipher->blocksize !=3D GRUB_CRYPTODISK_GF_BYTES)
+	{
+	  grub_error (GRUB_ERR_BAD_ARGUMENT, "Unsupported XTS block size: %d",
+		      cipher->cipher->blocksize);
+	  grub_crypto_cipher_close (cipher);
+	  grub_crypto_cipher_close (secondary_cipher);
+	  return NULL;
+	}
+      if (secondary_cipher->cipher->blocksize !=3D GRUB_CRYPTODISK_GF_BY=
TES)
+	{
+	  grub_crypto_cipher_close (cipher);
+	  grub_error (GRUB_ERR_BAD_ARGUMENT, "Unsupported XTS block size: %d",
+		      secondary_cipher->cipher->blocksize);
+	  grub_crypto_cipher_close (secondary_cipher);
+	  return NULL;
+	}
+    }
+  else if (grub_memcmp (ciphermode, "lrw-", sizeof ("lrw-") - 1) =3D=3D =
0)
+    {
+      mode =3D GRUB_CRYPTODISK_MODE_LRW;
+      cipheriv =3D ciphermode + sizeof ("lrw-") - 1;
+      if (cipher->cipher->blocksize !=3D GRUB_CRYPTODISK_GF_BYTES)
+	{
+	  grub_error (GRUB_ERR_BAD_ARGUMENT, "Unsupported LRW block size: %d",
+		      cipher->cipher->blocksize);
+	  grub_crypto_cipher_close (cipher);
+	  return NULL;
+	}
+    }
+  else
+    {
+      grub_crypto_cipher_close (cipher);
+      grub_error (GRUB_ERR_BAD_ARGUMENT, "Unknown cipher mode: %s",
+		  ciphermode);
+      return NULL;
+    }
+
+  if (cipheriv =3D=3D NULL);
+  else if (grub_memcmp (cipheriv, "plain", sizeof ("plain") - 1) =3D=3D =
0)
+      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_PLAIN;
+  else if (grub_memcmp (cipheriv, "plain64", sizeof ("plain64") - 1) =3D=
=3D 0)
+      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_PLAIN64;
+  else if (grub_memcmp (cipheriv, "benbi", sizeof ("benbi") - 1) =3D=3D =
0)
+    {
+      if (cipher->cipher->blocksize & (cipher->cipher->blocksize - 1)
+	  || cipher->cipher->blocksize =3D=3D 0)
+	grub_error (GRUB_ERR_BAD_ARGUMENT, "Unsupported benbi blocksize: %d",
+		    cipher->cipher->blocksize);
+	/* FIXME should we return an error here? */
+      for (benbi_log =3D 0;
+	   (cipher->cipher->blocksize << benbi_log) < GRUB_DISK_SECTOR_SIZE;
+	   benbi_log++);
+      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_BENBI;
+    }
+  else if (grub_memcmp (cipheriv, "null", sizeof ("null") - 1) =3D=3D 0)=

+      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_NULL;
+  else if (grub_memcmp (cipheriv, "essiv:", sizeof ("essiv:") - 1) =3D=3D=
 0)
+    {
+      char *hash_str =3D cipheriv + 6;
+
+      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_ESSIV;
+
+      /* Configure the hash and cipher used for ESSIV.  */
+      essiv_hash =3D grub_crypto_lookup_md_by_name (hash_str);
+      if (!essiv_hash)
+	{
+	  grub_crypto_cipher_close (cipher);
+	  grub_crypto_cipher_close (secondary_cipher);
+	  grub_error (GRUB_ERR_FILE_NOT_FOUND,
+		      "Couldn't load %s hash", hash_str);
+	  return NULL;
+	}
+      essiv_cipher =3D grub_crypto_cipher_open (ciph);
+      if (!essiv_cipher)
+	{
+	  grub_crypto_cipher_close (cipher);
+	  grub_crypto_cipher_close (secondary_cipher);
+	  return NULL;
+	}
+    }
+  else
+    {
+      grub_crypto_cipher_close (cipher);
+      grub_crypto_cipher_close (secondary_cipher);
+      grub_error (GRUB_ERR_BAD_ARGUMENT, "Unknown IV mode: %s",
+		  cipheriv);
+      return NULL;
+    }
+
+  /* Configure the passphrase hash (LUKS also uses AF splitter and HMAC)=
=2E  */
+  hash =3D grub_crypto_lookup_md_by_name (hashspec);
+  if (!hash)
+    {
+      grub_crypto_cipher_close (cipher);
+      grub_crypto_cipher_close (essiv_cipher);
+      grub_crypto_cipher_close (secondary_cipher);
+      grub_error (GRUB_ERR_FILE_NOT_FOUND, "Couldn't load %s hash",
+		  hashspec);
+      return NULL;
+    }
+
+  newdev =3D grub_zalloc (sizeof (struct grub_cryptodisk));
+  if (!newdev)
+    {
+      grub_crypto_cipher_close (cipher);
+      grub_crypto_cipher_close (essiv_cipher);
+      grub_crypto_cipher_close (secondary_cipher);
+      return NULL;
+    }
+  newdev->cipher =3D cipher;
+  newdev->offset =3D 0;
+  newdev->source_disk =3D NULL;
+  newdev->benbi_log =3D benbi_log;
+  newdev->mode =3D mode;
+  newdev->mode_iv =3D mode_iv;
+  newdev->secondary_cipher =3D secondary_cipher;
+  newdev->essiv_cipher =3D essiv_cipher;
+  newdev->essiv_hash =3D essiv_hash;
+  newdev->hash =3D hash;
+  newdev->log_sector_size =3D 9;
+  newdev->total_length =3D grub_disk_get_size (disk) - newdev->offset;
+  grub_memcpy (newdev->uuid, uuid, sizeof (newdev->uuid));
+  COMPILE_TIME_ASSERT (sizeof (newdev->uuid) >=3D sizeof (uuid));
+
+  return newdev;
+}
+
+
 struct grub_procfs_entry luks_script =3D
 {
   .name =3D "luks_script",
@@ -1139,7 +1467,7 @@ GRUB_MOD_INIT (cryptodisk)
 {
   grub_disk_dev_register (&grub_cryptodisk_dev);
   cmd =3D grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
-			      N_("SOURCE|-u UUID|-a|-b|-H file"),
+			      N_("SOURCE|-u UUID|-a|-b|-H file|-p -c cipher -d digest"),
 			      N_("Mount a crypto device."), options);
   grub_procfs_register ("luks_script", &luks_script);
 }
diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
index b7f37b6..041bb27 100644
--- a/grub-core/disk/geli.c
+++ b/grub-core/disk/geli.c
@@ -397,7 +397,9 @@ configure_ciphers (grub_disk_t disk, const char *chec=
k_uuid,
=20
 static grub_err_t
 recover_key (grub_disk_t source, grub_cryptodisk_t dev,
-	     grub_file_t hdr __attribute__ ((unused)) )
+	     grub_file_t hdr __attribute__ ((unused)),
+	     grub_uint8_t *key __attribute__ ((unused)),
+	     grub_size_t keyfile_size __attribute__ ((unused)) )
 {
   grub_size_t keysize;
   grub_uint8_t digest[GRUB_CRYPTO_MAX_MDLEN];
diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
index 66e64c0..50a652a 100644
--- a/grub-core/disk/luks.c
+++ b/grub-core/disk/luks.c
@@ -30,8 +30,6 @@
=20
 GRUB_MOD_LICENSE ("GPLv3+");
=20
-#define MAX_PASSPHRASE 256
-
 #define LUKS_KEY_ENABLED  0x00AC71F3
=20
 /* On disk LUKS header */
@@ -70,21 +68,11 @@ configure_ciphers (grub_disk_t disk, const char *chec=
k_uuid,
 		   int check_boot, grub_file_t hdr)
 {
   grub_cryptodisk_t newdev;
-  const char *iptr;
   struct grub_luks_phdr header;
-  char *optr;
   char uuid[sizeof (header.uuid) + 1];
   char ciphername[sizeof (header.cipherName) + 1];
   char ciphermode[sizeof (header.cipherMode) + 1];
-  char *cipheriv =3D NULL;
   char hashspec[sizeof (header.hashSpec) + 1];
-  grub_crypto_cipher_handle_t cipher =3D NULL, secondary_cipher =3D NULL=
;
-  grub_crypto_cipher_handle_t essiv_cipher =3D NULL;
-  const gcry_md_spec_t *hash =3D NULL, *essiv_hash =3D NULL;
-  const struct gcry_cipher_spec *ciph;
-  grub_cryptodisk_mode_t mode;
-  grub_cryptodisk_mode_iv_t mode_iv =3D GRUB_CRYPTODISK_MODE_IV_PLAIN64;=

-  int benbi_log =3D 0;
   grub_err_t err;
=20
   err =3D GRUB_ERR_NONE;
@@ -114,21 +102,6 @@ configure_ciphers (grub_disk_t disk, const char *che=
ck_uuid,
       || grub_be_to_cpu16 (header.version) !=3D 1)
     return NULL;
=20
-  optr =3D uuid;
-  for (iptr =3D header.uuid; iptr < &header.uuid[ARRAY_SIZE (header.uuid=
)];
-       iptr++)
-    {
-      if (*iptr !=3D '-')
-	*optr++ =3D *iptr;
-    }
-  *optr =3D 0;
-
-  if (check_uuid && grub_strcasecmp (check_uuid, uuid) !=3D 0)
-    {
-      grub_dprintf ("luks", "%s !=3D %s\n", uuid, check_uuid);
-      return NULL;
-    }
-
   /* Make sure that strings are null terminated.  */
   grub_memcpy (ciphername, header.cipherName, sizeof (header.cipherName)=
);
   ciphername[sizeof (header.cipherName)] =3D 0;
@@ -136,185 +109,20 @@ configure_ciphers (grub_disk_t disk, const char *c=
heck_uuid,
   ciphermode[sizeof (header.cipherMode)] =3D 0;
   grub_memcpy (hashspec, header.hashSpec, sizeof (header.hashSpec));
   hashspec[sizeof (header.hashSpec)] =3D 0;
+  grub_memcpy (uuid, header.uuid, sizeof (header.uuid));
+  uuid[sizeof (header.uuid)] =3D 0;
+  grub_crypto_uuid_dehyphenate (uuid);
=20
-  ciph =3D grub_crypto_lookup_cipher_by_name (ciphername);
-  if (!ciph)
-    {
-      grub_error (GRUB_ERR_FILE_NOT_FOUND, "Cipher %s isn't available",
-		  ciphername);
-      return NULL;
-    }
-
-  /* Configure the cipher used for the bulk data.  */
-  cipher =3D grub_crypto_cipher_open (ciph);
-  if (!cipher)
-    return NULL;
-
-  if (grub_be_to_cpu32 (header.keyBytes) > 1024)
-    {
-      grub_error (GRUB_ERR_BAD_ARGUMENT, "invalid keysize %d",
-		  grub_be_to_cpu32 (header.keyBytes));
-      grub_crypto_cipher_close (cipher);
-      return NULL;
-    }
-
-  /* Configure the cipher mode.  */
-  if (grub_strcmp (ciphermode, "ecb") =3D=3D 0)
-    {
-      mode =3D GRUB_CRYPTODISK_MODE_ECB;
-      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_PLAIN;
-      cipheriv =3D NULL;
-    }
-  else if (grub_strcmp (ciphermode, "plain") =3D=3D 0)
-    {
-      mode =3D GRUB_CRYPTODISK_MODE_CBC;
-      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_PLAIN;
-      cipheriv =3D NULL;
-    }
-  else if (grub_memcmp (ciphermode, "cbc-", sizeof ("cbc-") - 1) =3D=3D =
0)
-    {
-      mode =3D GRUB_CRYPTODISK_MODE_CBC;
-      cipheriv =3D ciphermode + sizeof ("cbc-") - 1;
-    }
-  else if (grub_memcmp (ciphermode, "pcbc-", sizeof ("pcbc-") - 1) =3D=3D=
 0)
-    {
-      mode =3D GRUB_CRYPTODISK_MODE_PCBC;
-      cipheriv =3D ciphermode + sizeof ("pcbc-") - 1;
-    }
-  else if (grub_memcmp (ciphermode, "xts-", sizeof ("xts-") - 1) =3D=3D =
0)
-    {
-      mode =3D GRUB_CRYPTODISK_MODE_XTS;
-      cipheriv =3D ciphermode + sizeof ("xts-") - 1;
-      secondary_cipher =3D grub_crypto_cipher_open (ciph);
-      if (!secondary_cipher)
-	{
-	  grub_crypto_cipher_close (cipher);
-	  return NULL;
-	}
-      if (cipher->cipher->blocksize !=3D GRUB_CRYPTODISK_GF_BYTES)
-	{
-	  grub_error (GRUB_ERR_BAD_ARGUMENT, "Unsupported XTS block size: %d",
-		      cipher->cipher->blocksize);
-	  grub_crypto_cipher_close (cipher);
-	  grub_crypto_cipher_close (secondary_cipher);
-	  return NULL;
-	}
-      if (secondary_cipher->cipher->blocksize !=3D GRUB_CRYPTODISK_GF_BY=
TES)
-	{
-	  grub_crypto_cipher_close (cipher);
-	  grub_error (GRUB_ERR_BAD_ARGUMENT, "Unsupported XTS block size: %d",
-		      secondary_cipher->cipher->blocksize);
-	  grub_crypto_cipher_close (secondary_cipher);
-	  return NULL;
-	}
-    }
-  else if (grub_memcmp (ciphermode, "lrw-", sizeof ("lrw-") - 1) =3D=3D =
0)
-    {
-      mode =3D GRUB_CRYPTODISK_MODE_LRW;
-      cipheriv =3D ciphermode + sizeof ("lrw-") - 1;
-      if (cipher->cipher->blocksize !=3D GRUB_CRYPTODISK_GF_BYTES)
-	{
-	  grub_error (GRUB_ERR_BAD_ARGUMENT, "Unsupported LRW block size: %d",
-		      cipher->cipher->blocksize);
-	  grub_crypto_cipher_close (cipher);
-	  return NULL;
-	}
-    }
-  else
-    {
-      grub_crypto_cipher_close (cipher);
-      grub_error (GRUB_ERR_BAD_ARGUMENT, "Unknown cipher mode: %s",
-		  ciphermode);
-      return NULL;
-    }
-
-  if (cipheriv =3D=3D NULL);
-  else if (grub_memcmp (cipheriv, "plain", sizeof ("plain") - 1) =3D=3D =
0)
-      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_PLAIN;
-  else if (grub_memcmp (cipheriv, "plain64", sizeof ("plain64") - 1) =3D=
=3D 0)
-      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_PLAIN64;
-  else if (grub_memcmp (cipheriv, "benbi", sizeof ("benbi") - 1) =3D=3D =
0)
-    {
-      if (cipher->cipher->blocksize & (cipher->cipher->blocksize - 1)
-	  || cipher->cipher->blocksize =3D=3D 0)
-	grub_error (GRUB_ERR_BAD_ARGUMENT, "Unsupported benbi blocksize: %d",
-		    cipher->cipher->blocksize);
-	/* FIXME should we return an error here? */
-      for (benbi_log =3D 0;=20
-	   (cipher->cipher->blocksize << benbi_log) < GRUB_DISK_SECTOR_SIZE;
-	   benbi_log++);
-      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_BENBI;
-    }
-  else if (grub_memcmp (cipheriv, "null", sizeof ("null") - 1) =3D=3D 0)=

-      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_NULL;
-  else if (grub_memcmp (cipheriv, "essiv:", sizeof ("essiv:") - 1) =3D=3D=
 0)
-    {
-      char *hash_str =3D cipheriv + 6;
-
-      mode_iv =3D GRUB_CRYPTODISK_MODE_IV_ESSIV;
-
-      /* Configure the hash and cipher used for ESSIV.  */
-      essiv_hash =3D grub_crypto_lookup_md_by_name (hash_str);
-      if (!essiv_hash)
-	{
-	  grub_crypto_cipher_close (cipher);
-	  grub_crypto_cipher_close (secondary_cipher);
-	  grub_error (GRUB_ERR_FILE_NOT_FOUND,
-		      "Couldn't load %s hash", hash_str);
-	  return NULL;
-	}
-      essiv_cipher =3D grub_crypto_cipher_open (ciph);
-      if (!essiv_cipher)
-	{
-	  grub_crypto_cipher_close (cipher);
-	  grub_crypto_cipher_close (secondary_cipher);
-	  return NULL;
-	}
-    }
-  else
+  if (check_uuid && grub_strcasecmp (check_uuid, uuid) !=3D 0)
     {
-      grub_crypto_cipher_close (cipher);
-      grub_crypto_cipher_close (secondary_cipher);
-      grub_error (GRUB_ERR_BAD_ARGUMENT, "Unknown IV mode: %s",
-		  cipheriv);
+      grub_dprintf ("luks", "%s !=3D %s\n", uuid, check_uuid);
       return NULL;
     }
=20
-  /* Configure the hash used for the AF splitter and HMAC.  */
-  hash =3D grub_crypto_lookup_md_by_name (hashspec);
-  if (!hash)
-    {
-      grub_crypto_cipher_close (cipher);
-      grub_crypto_cipher_close (essiv_cipher);
-      grub_crypto_cipher_close (secondary_cipher);
-      grub_error (GRUB_ERR_FILE_NOT_FOUND, "Couldn't load %s hash",
-		  hashspec);
-      return NULL;
-    }
+  newdev =3D grub_cryptodisk_create (disk, uuid, ciphername, ciphermode,=
 hashspec);
=20
-  newdev =3D grub_zalloc (sizeof (struct grub_cryptodisk));
-  if (!newdev)
-    {
-      grub_crypto_cipher_close (cipher);
-      grub_crypto_cipher_close (essiv_cipher);
-      grub_crypto_cipher_close (secondary_cipher);
-      return NULL;
-    }
-  newdev->cipher =3D cipher;
   newdev->offset =3D grub_be_to_cpu32 (header.payloadOffset);
-  newdev->source_disk =3D NULL;
-  newdev->benbi_log =3D benbi_log;
-  newdev->mode =3D mode;
-  newdev->mode_iv =3D mode_iv;
-  newdev->secondary_cipher =3D secondary_cipher;
-  newdev->essiv_cipher =3D essiv_cipher;
-  newdev->essiv_hash =3D essiv_hash;
-  newdev->hash =3D hash;
-  newdev->log_sector_size =3D 9;
-  newdev->total_length =3D grub_disk_get_size (disk) - newdev->offset;
-  grub_memcpy (newdev->uuid, uuid, sizeof (newdev->uuid));
   newdev->modname =3D "luks";
-  COMPILE_TIME_ASSERT (sizeof (newdev->uuid) >=3D sizeof (uuid));
=20
   return newdev;
 }
@@ -322,12 +130,16 @@ configure_ciphers (grub_disk_t disk, const char *ch=
eck_uuid,
 static grub_err_t
 luks_recover_key (grub_disk_t source,
 		  grub_cryptodisk_t dev,
-	          grub_file_t hdr)
+	          grub_file_t hdr,
+	          grub_uint8_t *keyfile_bytes,
+	          grub_size_t keyfile_bytes_size)
 {
   struct grub_luks_phdr header;
   grub_size_t keysize;
   grub_uint8_t *split_key =3D NULL;
-  char passphrase[MAX_PASSPHRASE] =3D "";
+  char interactive_passphrase[GRUB_CRYPTODISK_MAX_PASSPHRASE] =3D "";
+  grub_uint8_t *passphrase;
+  grub_size_t passphrase_length;
   grub_uint8_t candidate_digest[sizeof (header.mkDigest)];
   unsigned i;
   grub_size_t length;
@@ -364,18 +176,30 @@ luks_recover_key (grub_disk_t source,
   if (!split_key)
     return grub_errno;
=20
-  /* Get the passphrase from the user.  */
-  tmp =3D NULL;
-  if (source->partition)
-    tmp =3D grub_partition_get_name (source->partition);
-  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
-	       source->partition ? "," : "", tmp ? : "",
-	       dev->uuid);
-  grub_free (tmp);
-  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
+  if (keyfile_bytes)
     {
-      grub_free (split_key);
-      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not supplied=
");
+      /* Use bytestring from key file as passphrase */
+      passphrase =3D keyfile_bytes;
+      passphrase_length =3D keyfile_bytes_size;
+    }
+  else
+    {
+      /* Get the passphrase from the user.  */
+      tmp =3D NULL;
+      if (source->partition)
+        tmp =3D grub_partition_get_name (source->partition);
+        grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->=
name,
+                      source->partition ? "," : "", tmp ? : "", dev->uui=
d);
+      grub_free (tmp);
+      if (!grub_password_get (interactive_passphrase, GRUB_CRYPTODISK_MA=
X_PASSPHRASE))
+        {
+          grub_free (split_key);
+          return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not supp=
lied");
+        }
+
+      passphrase =3D (grub_uint8_t *)interactive_passphrase;
+      passphrase_length =3D grub_strlen (interactive_passphrase);
+
     }
=20
   /* Try to recover master key from each active keyslot.  */
@@ -393,7 +217,7 @@ luks_recover_key (grub_disk_t source,
=20
       /* Calculate the PBKDF2 of the user supplied passphrase.  */
       gcry_err =3D grub_crypto_pbkdf2 (dev->hash, (grub_uint8_t *) passp=
hrase,
-				     grub_strlen (passphrase),
+				     passphrase_length,
 				     header.keyblock[i].passwordSalt,
 				     sizeof (header.keyblock[i].passwordSalt),
 				     grub_be_to_cpu32 (header.keyblock[i].
diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
index 16dee3c..97ed988 100644
--- a/include/grub/cryptodisk.h
+++ b/include/grub/cryptodisk.h
@@ -54,6 +54,13 @@ typedef enum
 #define GRUB_CRYPTODISK_GF_LOG_BYTES (GRUB_CRYPTODISK_GF_LOG_SIZE - 3)
 #define GRUB_CRYPTODISK_GF_BYTES (1U << GRUB_CRYPTODISK_GF_LOG_BYTES)
 #define GRUB_CRYPTODISK_MAX_KEYLEN 128
+#define GRUB_CRYPTODISK_MAX_PASSPHRASE 512
+
+#define GRUB_CRYPTODISK_MAX_KEYFILE_SIZE 8192
+
+#define GRUB_CRYPTODISK_PLAIN_CIPHER  "aes-cbc-essiv:sha256"
+#define GRUB_CRYPTODISK_PLAIN_DIGEST  "ripemd160"
+#define GRUB_CRYPTODISK_PLAIN_KEYSIZE 256
=20
 struct grub_cryptodisk;
=20
@@ -108,7 +115,8 @@ struct grub_cryptodisk_dev
=20
   grub_cryptodisk_t (*scan) (grub_disk_t disk, const char *check_uuid,
 			     int boot_only, grub_file_t hdr);
-  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t dev, gr=
ub_file_t hdr);
+  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t dev,
+		             grub_file_t hdr, grub_uint8_t *key, grub_size_t keyfile_s=
ize);
 };
 typedef struct grub_cryptodisk_dev *grub_cryptodisk_dev_t;
=20
@@ -156,4 +164,11 @@ grub_util_get_geli_uuid (const char *dev);
 grub_cryptodisk_t grub_cryptodisk_get_by_uuid (const char *uuid);
 grub_cryptodisk_t grub_cryptodisk_get_by_source_disk (grub_disk_t disk);=

=20
+void
+grub_crypto_uuid_dehyphenate(char *uuid);
+
+grub_cryptodisk_t
+grub_cryptodisk_create (grub_disk_t disk, char *uuid,
+		        char *ciphername, char *ciphermode, char *digest);
+
 #endif
--=20
2.1.2


--------------080608050405030702040309--

--CDxjm83q940Vs5CBgCwsm62kJcbHlnDoB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iQIcBAEBAgAGBQJVey/cAAoJEGnTYCRabxPGtnsP/jtG71vqSnp9SfX0s7FLS0vi
nXFij4ENqNxO7NO6CxlRVxLg96F3K7qtUDq3bFYWUdTfjSOOHHmNQ7/jT1Y1B3LI
gYIh65AswnfdK/8AEToAqoUea0+5ikzKfYoD98QxZOacMOvc6j1a5Fb/2mo0hcE3
yeScs3rMOXR11Juue7QrhRGjpoB3RhzBcCBP62qAqZ3GCwb3YJ4qnHLf1d5mzu9t
8OeY2XIGpFRZRsk6Gojm+Fj8BfXGqvky+5//phu5w8a8Hk0oU3WmShUGH5wnMTcq
X/BGWBnsj1ogk9U/c/aD0VsWG3myizk47xVEk0KPv9yzEtCQN2h7gD3XC057tPiM
CVFT1WydKQJcfTnV3ix0JNKU0nJj9VMnwvsgszyCqykN5s5RzRYGJvQHvlRNaV7g
79XeuuOiXKkEBb8XyKn0ePjVDGRHBY/4K14hsGQnP/719ASZtgdc9sXvE6azC/mX
HoN681r/RW/DTKVj0NjjW7GJFyoCu1XjuCjpBr+YAq5PbFD3ZE9btQmyqhAZDlgB
b/sVRzYkmkvRjxCf51eC/trjZshP/x4xjWX29nYP9l5G2JH/00/zGXwFXWIB4x08
OlKc6VGqo28MqLB/Fh/lzX2IVgh2IsHL6vnuXeCz7NOfSOFpDRkjeDiUhfUEhHG3
WSTMRtMykAo0HShBJRa5
=BphW
-----END PGP SIGNATURE-----

--CDxjm83q940Vs5CBgCwsm62kJcbHlnDoB--



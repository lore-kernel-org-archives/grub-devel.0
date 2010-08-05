Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oh2a6-0002fl-7w
	for mharc-grub-devel@gnu.org; Thu, 05 Aug 2010 11:42:06 -0400
Received: from [140.186.70.92] (port=36068 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oh2Zz-0002bF-37
	for grub-devel@gnu.org; Thu, 05 Aug 2010 11:42:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <raphael.bossek@googlemail.com>) id 1Oh2Zt-0006UT-GF
	for grub-devel@gnu.org; Thu, 05 Aug 2010 11:41:58 -0400
Received: from mail-yw0-f41.google.com ([209.85.213.41]:47365)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <raphael.bossek@googlemail.com>) id 1Oh2Zt-0006UG-Cu
	for grub-devel@gnu.org; Thu, 05 Aug 2010 11:41:53 -0400
Received: by ywg8 with SMTP id 8so3389754ywg.0
	for <grub-devel@gnu.org>; Thu, 05 Aug 2010 08:41:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:cc:content-type;
	bh=djwczFE5hw8NDtGfosdKkwsDYQP9/LPFgwMH7IMLDgE=;
	b=e0NgAUIP43gV/haluPnMEKh1feGPZbi9c0T0HzNwF7UOw4GlgkXW8f/oBH67naAplF
	6QLkNeG8oYrM4sA02pGTCXs8O+nzPoQiHVXhK0JX04R20858RlC6pApJVv2hr7DX3MSi
	7hsem2pqv9kdIPki/Hz4xD9GK/KZXDuAiyxHA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type;
	b=Cn5ADsZVaUCERRooyaB9qDZLiqKLVsYqYO37R7HJZpFTrYtbEeAr9wVW088pKLdFP0
	yJF/jJT3n4+2DjtiPW5CeRXp7MeC8gZ2WpJebkpaynWjUq1iR6a2CzIiAGG4eszIcJ0h
	qJnWI/fkGKl7iPTz60byyQibXURIVusgiI6o8=
MIME-Version: 1.0
Received: by 10.229.37.3 with SMTP id v3mr3073189qcd.169.1280997288204; Thu, 
	05 Aug 2010 01:34:48 -0700 (PDT)
Sender: raphael.bossek@googlemail.com
Received: by 10.229.17.70 with HTTP; Thu, 5 Aug 2010 01:34:48 -0700 (PDT)
In-Reply-To: <AANLkTikGpT+cAT-=W2qRt6sWL3GzY-xErbN9WW2-JgKc@mail.gmail.com>
References: <AANLkTimuEVXO54WIN0jcJdaMgteiUA6F-TqGB4IrZqor@mail.gmail.com>
	<4C45A606.8010201@gmail.com>
	<AANLkTilOKTx97NNN5zbFG-1nxQ_-ZqRkDKSQYbJAvBIa@mail.gmail.com>
	<AANLkTikGpT+cAT-=W2qRt6sWL3GzY-xErbN9WW2-JgKc@mail.gmail.com>
Date: Thu, 5 Aug 2010 10:34:48 +0200
X-Google-Sender-Auth: ONUG9ydfHGBhIpXaEa6tVAIIG0o
Message-ID: <AANLkTikewoy4VxRzftjc_j8ytDd2GpRs5LjuBt6cJBmi@mail.gmail.com>
From: Raphael Bossek <bossekr@debian.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636834228525b96048d0f6cb7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: phcoder@gmail.com, Colin Watson <cjwatson@debian.org>
Subject: Re: [PATCH] Software RAID (fakeraid) support for Linux device mapper
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 05 Aug 2010 15:42:04 -0000

--001636834228525b96048d0f6cb7
Content-Type: text/plain; charset=UTF-8

Hi GRUB-developers,

here an update of my patch which apply clean with Colin's Debian
1.98+20100804 release.
Coments are welcome in hope my modification will be applied upstream
because I've to do this for my confing each time Colin release a new
version of grub2 for Debian ;-)

--->8--->8--->8--->8--->8--->8--->8---
diff -r 1de1becf5f1b include/grub/emu/misc.h
--- a/include/grub/emu/misc.h	Thu Aug 05 10:27:19 2010 +0200
+++ b/include/grub/emu/misc.h	Thu Aug 05 10:29:04 2010 +0200
@@ -36,6 +36,7 @@
 #else
 # define DEFAULT_DIRECTORY	"/boot/grub"
 #endif
+int device_is_mapped (const char *dev);

 #define DEFAULT_DEVICE_MAP	DEFAULT_DIRECTORY "/device.map"

diff -r 1de1becf5f1b kern/emu/getroot.c
--- a/kern/emu/getroot.c	Thu Aug 05 10:27:19 2010 +0200
+++ b/kern/emu/getroot.c	Thu Aug 05 10:29:04 2010 +0200
@@ -147,9 +147,6 @@
       free (ret);
       ret = NULL;

-      if (major != 0)
-	continue; /* not a virtual device */
-
       sep = strstr (buf + count, " - ");
       if (!sep)
 	continue;
@@ -164,6 +161,9 @@
       if (!S_ISBLK (st.st_mode))
 	continue; /* not a block device */

+      if (major != 0 && ! device_is_mapped (device))
+	continue; /* not a virtual device */
+
       ret = strdup (device);
     }

diff -r 1de1becf5f1b kern/emu/hostdisk.c
--- a/kern/emu/hostdisk.c	Thu Aug 05 10:27:19 2010 +0200
+++ b/kern/emu/hostdisk.c	Thu Aug 05 10:29:04 2010 +0200
@@ -316,19 +316,6 @@
   return GRUB_ERR_NONE;
 }

-#ifdef HAVE_DEVICE_MAPPER
-static int
-device_is_mapped (const char *dev)
-{
-  struct stat st;
-
-  if (stat (dev, &st) < 0)
-    return 0;
-
-  return dm_is_dm_major (major (st.st_rdev));
-}
-#endif /* HAVE_DEVICE_MAPPER */
-
 #if defined(__linux__) || defined(__CYGWIN__) || defined(__NetBSD__)
 static grub_disk_addr_t
 find_partition_start (const char *dev)
@@ -342,7 +329,7 @@
 # endif /* !defined(__NetBSD__) */

 # ifdef HAVE_DEVICE_MAPPER
-  if (grub_device_mapper_supported () && device_is_mapped (dev)) {
+  if (device_is_mapped (dev)) {
     struct dm_task *task = NULL;
     grub_uint64_t start, length;
     char *target_type, *params, *space;
@@ -1145,7 +1132,7 @@

 #ifdef HAVE_DEVICE_MAPPER
       /* If this is a DM-RAID device.  */
-      if ((strncmp ("mapper/", p, 7) == 0))
+      if (device_is_mapped (path))
 	{
 	  static struct dm_tree *tree = NULL;
 	  uint32_t maj, min;
diff -r 1de1becf5f1b kern/emu/misc.c
--- a/kern/emu/misc.c	Thu Aug 05 10:27:19 2010 +0200
+++ b/kern/emu/misc.c	Thu Aug 05 10:29:04 2010 +0200
@@ -551,3 +551,21 @@
   return supported;
 }
 #endif /* HAVE_DEVICE_MAPPER */
+
+int
+device_is_mapped (const char *dev)
+{
+#ifdef HAVE_DEVICE_MAPPER
+  struct stat st;
+
+  if (! grub_device_mapper_supported ())
+    return 0;
+
+  if (stat (dev, &st) < 0)
+    return 0;
+
+  return dm_is_dm_major (major (st.st_rdev));
+#else
+  return 0;
+#endif /* HAVE_DEVICE_MAPPER */
+}
---8<---8<---8<---8<---8<---8<---8<---8<---

Greetings,
Raphael

--001636834228525b96048d0f6cb7
Content-Type: text/x-diff; charset=US-ASCII; name="bossekr-fakeraid.patch"
Content-Disposition: attachment; filename="bossekr-fakeraid.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gchcon6r1

IyBIRyBjaGFuZ2VzZXQgcGF0Y2gKIyBQYXJlbnQgMWRlMWJlY2Y1ZjFiNzgxYmFjMmE3MWExZGFi
ZTg1ZDU4MTRiNDY1NwoKZGlmZiAtciAxZGUxYmVjZjVmMWIgaW5jbHVkZS9ncnViL2VtdS9taXNj
LmgKLS0tIGEvaW5jbHVkZS9ncnViL2VtdS9taXNjLmgJVGh1IEF1ZyAwNSAxMDoyNzoxOSAyMDEw
ICswMjAwCisrKyBiL2luY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oCVRodSBBdWcgMDUgMTA6Mjk6MDQg
MjAxMCArMDIwMApAQCAtMzYsNiArMzYsNyBAQAogI2Vsc2UKICMgZGVmaW5lIERFRkFVTFRfRElS
RUNUT1JZCSIvYm9vdC9ncnViIgogI2VuZGlmCitpbnQgZGV2aWNlX2lzX21hcHBlZCAoY29uc3Qg
Y2hhciAqZGV2KTsKIAogI2RlZmluZSBERUZBVUxUX0RFVklDRV9NQVAJREVGQVVMVF9ESVJFQ1RP
UlkgIi9kZXZpY2UubWFwIgogCmRpZmYgLXIgMWRlMWJlY2Y1ZjFiIGtlcm4vZW11L2dldHJvb3Qu
YwotLS0gYS9rZXJuL2VtdS9nZXRyb290LmMJVGh1IEF1ZyAwNSAxMDoyNzoxOSAyMDEwICswMjAw
CisrKyBiL2tlcm4vZW11L2dldHJvb3QuYwlUaHUgQXVnIDA1IDEwOjI5OjA0IDIwMTAgKzAyMDAK
QEAgLTE0Nyw5ICsxNDcsNiBAQAogICAgICAgZnJlZSAocmV0KTsKICAgICAgIHJldCA9IE5VTEw7
CiAKLSAgICAgIGlmIChtYWpvciAhPSAwKQotCWNvbnRpbnVlOyAvKiBub3QgYSB2aXJ0dWFsIGRl
dmljZSAqLwotCiAgICAgICBzZXAgPSBzdHJzdHIgKGJ1ZiArIGNvdW50LCAiIC0gIik7CiAgICAg
ICBpZiAoIXNlcCkKIAljb250aW51ZTsKQEAgLTE2NCw2ICsxNjEsOSBAQAogICAgICAgaWYgKCFT
X0lTQkxLIChzdC5zdF9tb2RlKSkKIAljb250aW51ZTsgLyogbm90IGEgYmxvY2sgZGV2aWNlICov
CiAKKyAgICAgIGlmIChtYWpvciAhPSAwICYmICEgZGV2aWNlX2lzX21hcHBlZCAoZGV2aWNlKSkK
Kwljb250aW51ZTsgLyogbm90IGEgdmlydHVhbCBkZXZpY2UgKi8KKwogICAgICAgcmV0ID0gc3Ry
ZHVwIChkZXZpY2UpOwogICAgIH0KIApkaWZmIC1yIDFkZTFiZWNmNWYxYiBrZXJuL2VtdS9ob3N0
ZGlzay5jCi0tLSBhL2tlcm4vZW11L2hvc3RkaXNrLmMJVGh1IEF1ZyAwNSAxMDoyNzoxOSAyMDEw
ICswMjAwCisrKyBiL2tlcm4vZW11L2hvc3RkaXNrLmMJVGh1IEF1ZyAwNSAxMDoyOTowNCAyMDEw
ICswMjAwCkBAIC0zMTYsMTkgKzMxNiw2IEBACiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQog
Ci0jaWZkZWYgSEFWRV9ERVZJQ0VfTUFQUEVSCi1zdGF0aWMgaW50Ci1kZXZpY2VfaXNfbWFwcGVk
IChjb25zdCBjaGFyICpkZXYpCi17Ci0gIHN0cnVjdCBzdGF0IHN0OwotCi0gIGlmIChzdGF0IChk
ZXYsICZzdCkgPCAwKQotICAgIHJldHVybiAwOwotCi0gIHJldHVybiBkbV9pc19kbV9tYWpvciAo
bWFqb3IgKHN0LnN0X3JkZXYpKTsKLX0KLSNlbmRpZiAvKiBIQVZFX0RFVklDRV9NQVBQRVIgKi8K
LQogI2lmIGRlZmluZWQoX19saW51eF9fKSB8fCBkZWZpbmVkKF9fQ1lHV0lOX18pIHx8IGRlZmlu
ZWQoX19OZXRCU0RfXykKIHN0YXRpYyBncnViX2Rpc2tfYWRkcl90CiBmaW5kX3BhcnRpdGlvbl9z
dGFydCAoY29uc3QgY2hhciAqZGV2KQpAQCAtMzQyLDcgKzMyOSw3IEBACiAjIGVuZGlmIC8qICFk
ZWZpbmVkKF9fTmV0QlNEX18pICovCiAKICMgaWZkZWYgSEFWRV9ERVZJQ0VfTUFQUEVSCi0gIGlm
IChncnViX2RldmljZV9tYXBwZXJfc3VwcG9ydGVkICgpICYmIGRldmljZV9pc19tYXBwZWQgKGRl
dikpIHsKKyAgaWYgKGRldmljZV9pc19tYXBwZWQgKGRldikpIHsKICAgICBzdHJ1Y3QgZG1fdGFz
ayAqdGFzayA9IE5VTEw7CiAgICAgZ3J1Yl91aW50NjRfdCBzdGFydCwgbGVuZ3RoOwogICAgIGNo
YXIgKnRhcmdldF90eXBlLCAqcGFyYW1zLCAqc3BhY2U7CkBAIC0xMTQ1LDcgKzExMzIsNyBAQAog
CiAjaWZkZWYgSEFWRV9ERVZJQ0VfTUFQUEVSCiAgICAgICAvKiBJZiB0aGlzIGlzIGEgRE0tUkFJ
RCBkZXZpY2UuICAqLwotICAgICAgaWYgKChzdHJuY21wICgibWFwcGVyLyIsIHAsIDcpID09IDAp
KQorICAgICAgaWYgKGRldmljZV9pc19tYXBwZWQgKHBhdGgpKQogCXsKIAkgIHN0YXRpYyBzdHJ1
Y3QgZG1fdHJlZSAqdHJlZSA9IE5VTEw7CiAJICB1aW50MzJfdCBtYWosIG1pbjsKZGlmZiAtciAx
ZGUxYmVjZjVmMWIga2Vybi9lbXUvbWlzYy5jCi0tLSBhL2tlcm4vZW11L21pc2MuYwlUaHUgQXVn
IDA1IDEwOjI3OjE5IDIwMTAgKzAyMDAKKysrIGIva2Vybi9lbXUvbWlzYy5jCVRodSBBdWcgMDUg
MTA6Mjk6MDQgMjAxMCArMDIwMApAQCAtNTUxLDMgKzU1MSwyMSBAQAogICByZXR1cm4gc3VwcG9y
dGVkOwogfQogI2VuZGlmIC8qIEhBVkVfREVWSUNFX01BUFBFUiAqLworCitpbnQKK2RldmljZV9p
c19tYXBwZWQgKGNvbnN0IGNoYXIgKmRldikKK3sKKyNpZmRlZiBIQVZFX0RFVklDRV9NQVBQRVIK
KyAgc3RydWN0IHN0YXQgc3Q7CisKKyAgaWYgKCEgZ3J1Yl9kZXZpY2VfbWFwcGVyX3N1cHBvcnRl
ZCAoKSkKKyAgICByZXR1cm4gMDsKKworICBpZiAoc3RhdCAoZGV2LCAmc3QpIDwgMCkKKyAgICBy
ZXR1cm4gMDsKKworICByZXR1cm4gZG1faXNfZG1fbWFqb3IgKG1ham9yIChzdC5zdF9yZGV2KSk7
CisjZWxzZQorICByZXR1cm4gMDsKKyNlbmRpZiAvKiBIQVZFX0RFVklDRV9NQVBQRVIgKi8KK30K
--001636834228525b96048d0f6cb7--


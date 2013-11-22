Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vjlf2-0000I1-Jz
	for mharc-grub-devel@gnu.org; Fri, 22 Nov 2013 03:00:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34036)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vjlew-0000Ho-Hs
	for grub-devel@gnu.org; Fri, 22 Nov 2013 03:00:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vjles-0006bE-8b
	for grub-devel@gnu.org; Fri, 22 Nov 2013 03:00:14 -0500
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:50034)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vjler-0006ap-UB
	for grub-devel@gnu.org; Fri, 22 Nov 2013 03:00:10 -0500
Received: by mail-ea0-f178.google.com with SMTP id d10so342148eaj.9
	for <grub-devel@gnu.org>; Fri, 22 Nov 2013 00:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=pr3/vDIcEDA5Em3OxiNWnVDvBqe1mkTwnv0zOozBZRk=;
	b=wV5SgyNeaEQRSld8+Cf0gjhCVy2ZGB7/Ze+N36UAfUN2dHPX3eXnW3/c1DHrI5OS38
	+34SKyZ8vqNHBfQafhkIt7HxSOQiYbod5rS8PVPwnIp9i2nf7YXUZlUk591mB0dUBHNw
	Z8HeIpEdbQmx6JLbSiSSSOdvaG7f6FoA1QZ2jNx85t8271luQaZMLrt7ietaXjjvYwKd
	wSgeOFbB4w8XcyrcXilKrcKx2+SwfUtPQvYuEilMh+s3hVoZPpaUFhCi7/YfgBlwxFQl
	P0V33A6vI+lZuigwZhHHVWWkYO4kfBDUHqGVz1edKzJIIFayPC5pFrtHhqeqLX0Y7n+c
	5rAw==
X-Received: by 10.14.8.136 with SMTP id 8mr7103161eer.25.1385107208800;
	Fri, 22 Nov 2013 00:00:08 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	g47sm76445854eeo.19.2013.11.22.00.00.07 for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 22 Nov 2013 00:00:08 -0800 (PST)
Message-ID: <528F0F06.3010405@gmail.com>
Date: Fri, 22 Nov 2013 09:00:06 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: jackie.huang@windriver.com
Subject: Re: [PATCH 2/2] grub-efi: allow compilation without large model
	support
References: <cover.1385104509.git.jackie.huang@windriver.com>
	<b55ef9e73d2bcd60a3faabd9c65c3704ec732eeb.1385104509.git.jackie.huang@windriver.com>
In-Reply-To: <b55ef9e73d2bcd60a3faabd9c65c3704ec732eeb.1385104509.git.jackie.huang@windriver.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2SLCAOEIEGKGHGPMVKRVA"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
Cc: The development of GRUB 2 <grub-devel@gnu.org>, dvhart@linux.intel.com,
	openembedded-core@lists.openembedded.org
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
X-List-Received-Date: Fri, 22 Nov 2013 08:00:18 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2SLCAOEIEGKGHGPMVKRVA
Content-Type: multipart/mixed;
 boundary="------------020905030906040605010106"

This is a multi-part message in MIME format.
--------------020905030906040605010106
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 22.11.2013 08:23, jackie.huang@windriver.com wrote:
> From: Jackie Huang <jackie.huang@windriver.com>
>=20
> -mcmodel=3Dlarge is not supported by gcc with version lower
> than 4.4, but we don't need to use memory over 4GiB, so add
> a patch to allow compilation without large model support.
>=20
Please try attached patch instead
> Signed-off-by: Jackie Huang <jackie.huang@windriver.com>
> ---
>  ...allow-a-compilation-without-mcmodel-large.patch | 81 ++++++++++++++=
++++++++
>  meta/recipes-bsp/grub/grub-efi_2.00.bb             |  1 +
>  2 files changed, 82 insertions(+)
>  create mode 100644 meta/recipes-bsp/grub/files/grub-efi-allow-a-compil=
ation-without-mcmodel-large.patch
>=20
> diff --git a/meta/recipes-bsp/grub/files/grub-efi-allow-a-compilation-w=
ithout-mcmodel-large.patch b/meta/recipes-bsp/grub/files/grub-efi-allow-a=
-compilation-without-mcmodel-large.patch
> new file mode 100644
> index 0000000..c6a30c8
> --- /dev/null
> +++ b/meta/recipes-bsp/grub/files/grub-efi-allow-a-compilation-without-=
mcmodel-large.patch
> @@ -0,0 +1,81 @@
> +From 0cea0e4266214da1f11e812834f5d5c47a6e04e6 Mon Sep 17 00:00:00 2001=

> +From: Jackie Huang <jackie.huang@windriver.com>
> +Date: Tue, 5 Nov 2013 07:23:32 -0500
> +Subject: [PATCH] Allow a compilation without -mcmodel=3Dlarge
> +
> +* kern/efi/mm.c (grub_efi_allocate_pages): don't allocate >4GiB
> +  when compiled without -mcmodel=3Dlarge
> +  (filter_memory_map): remove memory post 4 GiB when compiled
> +  without -mcmodel=3Dlarge
> +* configure.ac: add -DMCMODEL_SMALL=3D1 to TARGET_CFLAGS when
> +  -mcmodel=3Dlarge isn't supported
> +
> +It's ported from old version of grub which was deliberately
> +removed in current and newer version:
> +
> +2009-06-04  Vladimir Serbinenko  <phcoder@gmail.com>
> +
> +         Allow a compilation without -mcmodel=3Dlarge
> +
> +2010-04-21  Vladimir Serbinenko  <phcoder@gmail.com>
> +
> +   * configure.ac: Refuse to compile for x86_64-efi is mcmodel=3Dlarge=

> +     is not supported.
> +
> +Upstream-Status: Inappropriate [compatibility]
> +
> +Signed-off-by: Jackie Huang <jackie.huang@windriver.com>
> +---
> + configure.ac            |    4 +++-
> + grub-core/kern/efi/mm.c |    6 +++---
> + 2 files changed, 6 insertions(+), 4 deletions(-)
> +
> +diff --git a/configure.ac b/configure.ac
> +index 319d063..ee72fee 100644
> +--- a/configure.ac
> ++++ b/configure.ac
> +@@ -567,7 +567,9 @@ if test "$target_cpu"-"$platform" =3D x86_64-efi; =
then
> + 		      [grub_cv_cc_mcmodel=3Dno])
> +   ])
> +   if test "x$grub_cv_cc_mcmodel" =3D xno; then
> +-    AC_MSG_ERROR([-mcmodel=3Dlarge not supported. Upgrade your gcc.])=

> ++    CFLAGS=3D"$SAVED_CFLAGS -m64 -DMCMODEL_SMALL=3D1"
> ++    TARGET_CFLAGS=3D"$TARGET_CFLAGS -DMCMODEL_SMALL=3D1"
> ++    AC_MSG_WARN([-mcmodel=3Dlarge not supported. You won't be able to=
 use the memory over 4GiB. Upgrade your gcc.])
> +   else
> +     TARGET_CFLAGS=3D"$TARGET_CFLAGS -mcmodel=3Dlarge"
> +   fi
> +diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> +index a2edc84..c67dd13 100644
> +--- a/grub-core/kern/efi/mm.c
> ++++ b/grub-core/kern/efi/mm.c
> +@@ -62,7 +62,7 @@ grub_efi_allocate_pages (grub_efi_physical_address_t=
 address,
> +     return 0;
> + #endif
> +
> +-#if 1
> ++#if defined (MCMODEL_SMALL)
> +   if (address =3D=3D 0)
> +     {
> +       type =3D GRUB_EFI_ALLOCATE_MAX_ADDRESS;
> +@@ -305,7 +305,7 @@ filter_memory_map (grub_efi_memory_descriptor_t *m=
emory_map,
> +        desc =3D NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
> +     {
> +       if (desc->type =3D=3D GRUB_EFI_CONVENTIONAL_MEMORY
> +-#if 1
> ++#if defined (MCMODEL_SMALL)
> + 	  && desc->physical_start <=3D 0xffffffff
> + #endif
> + 	  && desc->physical_start + PAGES_TO_BYTES (desc->num_pages) > 0x100=
000
> +@@ -321,7 +321,7 @@ filter_memory_map (grub_efi_memory_descriptor_t *m=
emory_map,
> + 	      desc->physical_start =3D 0x100000;
> + 	    }
> +
> +-#if 1
> ++#if defined (MCMODEL_SMALL)
> + 	  if (BYTES_TO_PAGES (filtered_desc->physical_start)
> + 	      + filtered_desc->num_pages
> + 	      > BYTES_TO_PAGES (0x100000000LL))
> +--
> +1.7.1
> +
> diff --git a/meta/recipes-bsp/grub/grub-efi_2.00.bb b/meta/recipes-bsp/=
grub/grub-efi_2.00.bb
> index 2fe688c..deb9514 100644
> --- a/meta/recipes-bsp/grub/grub-efi_2.00.bb
> +++ b/meta/recipes-bsp/grub/grub-efi_2.00.bb
> @@ -27,6 +27,7 @@ SRC_URI =3D "ftp://ftp.gnu.org/gnu/grub/grub-${PV}.ta=
r.gz \
>             file://grub-no-unused-result.patch \
>             file://grub-2.00-ignore-gnulib-gets-stupidity.patch \
>             file://fix-issue-with-flex-2.5.37.patch \
> +           file://grub-efi-allow-a-compilation-without-mcmodel-large.p=
atch \
>            "
>  SRC_URI[md5sum] =3D "e927540b6eda8b024fb0391eeaa4091c"
>  SRC_URI[sha256sum] =3D "65b39a0558f8c802209c574f4d02ca263a804e8a564bc6=
caf1cd0fd3b3cc11e3"
>=20


--------------020905030906040605010106
Content-Type: application/x-patch;
 name="mcmodel.diff"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="mcmodel.diff"

ZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCA5ZjhmYjhh
Li4yYzVlNmVkIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFj
CkBAIC03MjMsOSArNzIzLDcgQEAgaWYgdGVzdCAiJHRhcmdldF9jcHUiID0geDg2XzY0OyB0
aGVuCiAJCSAgICAgIFtncnViX2N2X2NjX21jbW9kZWw9eWVzXSwKIAkJICAgICAgW2dydWJf
Y3ZfY2NfbWNtb2RlbD1ub10pCiAgIF0pCi0gIGlmIHRlc3QgIngkZ3J1Yl9jdl9jY19tY21v
ZGVsIiA9IHhubzsgdGhlbgotICAgIEFDX01TR19FUlJPUihbLW1jbW9kZWw9bGFyZ2Ugbm90
IHN1cHBvcnRlZC4gVXBncmFkZSB5b3VyIGdjYy5dKQotICBlbHNlCisgIGlmIHRlc3QgIngk
Z3J1Yl9jdl9jY19tY21vZGVsIiA9IHh5ZXM7IHRoZW4KICAgICBUQVJHRVRfQ0ZMQUdTPSIk
VEFSR0VUX0NGTEFHUyAtbWNtb2RlbD1sYXJnZSIKICAgZmkKIGZpCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUva2Vybi9lZmkvbW0uYyBiL2dydWItY29yZS9rZXJuL2VmaS9tbS5jCmluZGV4
IDE0MDliNWQuLjZlOWRhY2UgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9tbS5j
CisrKyBiL2dydWItY29yZS9rZXJuL2VmaS9tbS5jCkBAIC0zMiw2ICszMiwxMiBAQAogI2Rl
ZmluZSBCWVRFU19UT19QQUdFUyhieXRlcykJKCgoYnl0ZXMpICsgMHhmZmYpID4+IDEyKQog
I2RlZmluZSBQQUdFU19UT19CWVRFUyhwYWdlcykJKChwYWdlcykgPDwgMTIpCiAKKyNpZiBk
ZWZpbmVkIChfX2NvZGVfbW9kZWxfbGFyZ2VfXykgfHwgIWRlZmluZWQgKF9feDg2XzY0X18p
CisjZGVmaW5lIE1BWF9VU0FCTEVfQUREUkVTUyAweGZmZmZmZmZmCisjZWxzZQorI2RlZmlu
ZSBNQVhfVVNBQkxFX0FERFJFU1MgMHg3ZmZmZmZmZgorI2VuZGlmCisKIC8qIFRoZSBzaXpl
IG9mIGEgbWVtb3J5IG1hcCBvYnRhaW5lZCBmcm9tIHRoZSBmaXJtd2FyZS4gVGhpcyBtdXN0
IGJlCiAgICBhIG11bHRpcGxpZXIgb2YgNEtCLiAgKi8KICNkZWZpbmUgTUVNT1JZX01BUF9T
SVpFCTB4MzAwMApAQCAtNTgsNyArNjQsNyBAQCBncnViX2VmaV9hbGxvY2F0ZV9wYWdlcyAo
Z3J1Yl9lZmlfcGh5c2ljYWxfYWRkcmVzc190IGFkZHJlc3MsCiAKICNpZiAxCiAgIC8qIExp
bWl0IHRoZSBtZW1vcnkgYWNjZXNzIHRvIGxlc3MgdGhhbiA0R0IgZm9yIDMyLWJpdCBwbGF0
Zm9ybXMuICAqLwotICBpZiAoYWRkcmVzcyA+IDB4ZmZmZmZmZmYpCisgIGlmIChhZGRyZXNz
ID4gTUFYX1VTQUJMRV9BRERSRVNTKQogICAgIHJldHVybiAwOwogI2VuZGlmCiAKQEAgLTY2
LDcgKzcyLDcgQEAgZ3J1Yl9lZmlfYWxsb2NhdGVfcGFnZXMgKGdydWJfZWZpX3BoeXNpY2Fs
X2FkZHJlc3NfdCBhZGRyZXNzLAogICBpZiAoYWRkcmVzcyA9PSAwKQogICAgIHsKICAgICAg
IHR5cGUgPSBHUlVCX0VGSV9BTExPQ0FURV9NQVhfQUREUkVTUzsKLSAgICAgIGFkZHJlc3Mg
PSAweGZmZmZmZmZmOworICAgICAgYWRkcmVzcyA9IE1BWF9VU0FCTEVfQUREUkVTUzsKICAg
ICB9CiAgIGVsc2UKICAgICB0eXBlID0gR1JVQl9FRklfQUxMT0NBVEVfQUREUkVTUzsKQEAg
LTg2LDcgKzkyLDcgQEAgZ3J1Yl9lZmlfYWxsb2NhdGVfcGFnZXMgKGdydWJfZWZpX3BoeXNp
Y2FsX2FkZHJlc3NfdCBhZGRyZXNzLAogICAgIHsKICAgICAgIC8qIFVnZ2gsIHRoZSBhZGRy
ZXNzIDAgd2FzIGFsbG9jYXRlZC4uLiBUaGlzIGlzIHRvbyBhbm5veWluZywKIAkgc28gcmVh
bGxvY2F0ZSBhbm90aGVyIG9uZS4gICovCi0gICAgICBhZGRyZXNzID0gMHhmZmZmZmZmZjsK
KyAgICAgIGFkZHJlc3MgPSBNQVhfVVNBQkxFX0FERFJFU1M7CiAgICAgICBzdGF0dXMgPSBl
ZmlfY2FsbF80IChiLT5hbGxvY2F0ZV9wYWdlcywgdHlwZSwgR1JVQl9FRklfTE9BREVSX0RB
VEEsIHBhZ2VzLCAmYWRkcmVzcyk7CiAgICAgICBncnViX2VmaV9mcmVlX3BhZ2VzICgwLCBw
YWdlcyk7CiAgICAgICBpZiAoc3RhdHVzICE9IEdSVUJfRUZJX1NVQ0NFU1MpCkBAIC0zMTks
NyArMzI1LDcgQEAgZmlsdGVyX21lbW9yeV9tYXAgKGdydWJfZWZpX21lbW9yeV9kZXNjcmlw
dG9yX3QgKm1lbW9yeV9tYXAsCiAgICAgewogICAgICAgaWYgKGRlc2MtPnR5cGUgPT0gR1JV
Ql9FRklfQ09OVkVOVElPTkFMX01FTU9SWQogI2lmIDEKLQkgICYmIGRlc2MtPnBoeXNpY2Fs
X3N0YXJ0IDw9IDB4ZmZmZmZmZmYKKwkgICYmIGRlc2MtPnBoeXNpY2FsX3N0YXJ0IDw9IE1B
WF9VU0FCTEVfQUREUkVTUwogI2VuZGlmCiAJICAmJiBkZXNjLT5waHlzaWNhbF9zdGFydCAr
IFBBR0VTX1RPX0JZVEVTIChkZXNjLT5udW1fcGFnZXMpID4gMHgxMDAwMDAKIAkgICYmIGRl
c2MtPm51bV9wYWdlcyAhPSAwKQpAQCAtMzM3LDkgKzM0Myw5IEBAIGZpbHRlcl9tZW1vcnlf
bWFwIChncnViX2VmaV9tZW1vcnlfZGVzY3JpcHRvcl90ICptZW1vcnlfbWFwLAogI2lmIDEK
IAkgIGlmIChCWVRFU19UT19QQUdFUyAoZmlsdGVyZWRfZGVzYy0+cGh5c2ljYWxfc3RhcnQp
CiAJICAgICAgKyBmaWx0ZXJlZF9kZXNjLT5udW1fcGFnZXMKLQkgICAgICA+IEJZVEVTX1RP
X1BBR0VTICgweDEwMDAwMDAwMExMKSkKKwkgICAgICA+IEJZVEVTX1RPX1BBR0VTIChNQVhf
VVNBQkxFX0FERFJFU1MrMUxMKSkKIAkgICAgZmlsdGVyZWRfZGVzYy0+bnVtX3BhZ2VzCi0J
ICAgICAgPSAoQllURVNfVE9fUEFHRVMgKDB4MTAwMDAwMDAwTEwpCisJICAgICAgPSAoQllU
RVNfVE9fUEFHRVMgKE1BWF9VU0FCTEVfQUREUkVTUysxTEwpCiAJCSAtIEJZVEVTX1RPX1BB
R0VTIChmaWx0ZXJlZF9kZXNjLT5waHlzaWNhbF9zdGFydCkpOwogI2VuZGlmCiAKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9rZXJuL3g4Nl82NC9kbC5jIGIvZ3J1Yi1jb3JlL2tlcm4veDg2
XzY0L2RsLmMKaW5kZXggNjVmMDllZi4uMTdjMTIxNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2tlcm4veDg2XzY0L2RsLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4veDg2XzY0L2RsLmMKQEAg
LTEwMCwxNCArMTAwLDMyIEBAIGdydWJfYXJjaF9kbF9yZWxvY2F0ZV9zeW1ib2xzIChncnVi
X2RsX3QgbW9kLCB2b2lkICplaGRyKQogCQkgICAgYnJlYWs7CiAKIAkJICBjYXNlIFJfWDg2
XzY0X1BDMzI6Ci0JCSAgICAqYWRkcjMyICs9IHJlbC0+cl9hZGRlbmQgKyBzeW0tPnN0X3Zh
bHVlIC0KLQkJICAgICAgICAgICAgICAoRWxmNjRfWHdvcmQpIHNlZy0+YWRkciAtIHJlbC0+
cl9vZmZzZXQ7CisJCSAgICB7CisJCSAgICAgIGdydWJfaW50NjRfdCB2YWx1ZTsKKwkJICAg
ICAgdmFsdWUgPSAoKGdydWJfaW50MzJfdCkgKmFkZHIzMikgKyByZWwtPnJfYWRkZW5kICsg
c3ltLT5zdF92YWx1ZSAtCisJCQkoRWxmNjRfWHdvcmQpIHNlZy0+YWRkciAtIHJlbC0+cl9v
ZmZzZXQ7CisJCSAgICAgIGlmICh2YWx1ZSAhPSAoZ3J1Yl9pbnQzMl90KSB2YWx1ZSkKKwkJ
CXJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfTU9EVUxFLCAicmVsb2NhdGlvbiBv
dXQgb2YgcmFuZ2UiKTsKKwkJICAgICAgKmFkZHIzMiA9IHZhbHVlOworCQkgICAgfQogCQkg
ICAgYnJlYWs7CiAKICAgICAgICAgICAgICAgICAgIGNhc2UgUl9YODZfNjRfMzI6CisJCSAg
ICB7CisJCSAgICAgIGdydWJfdWludDY0X3QgdmFsdWUgPSAqYWRkcjMyICsgcmVsLT5yX2Fk
ZGVuZCArIHN5bS0+c3RfdmFsdWU7CisJCSAgICAgIGlmICh2YWx1ZSAhPSAoZ3J1Yl91aW50
MzJfdCkgdmFsdWUpCisJCQlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX01PRFVM
RSwgInJlbG9jYXRpb24gb3V0IG9mIHJhbmdlIik7CisJCSAgICAgICphZGRyMzIgPSB2YWx1
ZTsKKwkJICAgIH0KKwkJICAgIGJyZWFrOwogICAgICAgICAgICAgICAgICAgY2FzZSBSX1g4
Nl82NF8zMlM6Ci0gICAgICAgICAgICAgICAgICAgICphZGRyMzIgKz0gcmVsLT5yX2FkZGVu
ZCArIHN5bS0+c3RfdmFsdWU7Ci0gICAgICAgICAgICAgICAgICAgIGJyZWFrOworCQkgICAg
eworCQkgICAgICBncnViX2ludDY0X3QgdmFsdWUgPSAoKGdydWJfaW50MzJfdCkgKmFkZHIz
MikgKyByZWwtPnJfYWRkZW5kICsgc3ltLT5zdF92YWx1ZTsKKwkJICAgICAgaWYgKHZhbHVl
ICE9IChncnViX2ludDMyX3QpIHZhbHVlKQorCQkJcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJf
RVJSX0JBRF9NT0RVTEUsICJyZWxvY2F0aW9uIG91dCBvZiByYW5nZSIpOworCQkgICAgICAq
YWRkcjMyID0gdmFsdWU7CisJCSAgICB9CisJCSAgICBicmVhazsKIAogCQkgIGRlZmF1bHQ6
CiAJCSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfTk9UX0lNUExFTUVOVEVEX1lF
VCwK
--------------020905030906040605010106--

------enig2SLCAOEIEGKGHGPMVKRVA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKPDwYACgkQmBXlbbo5nOtH8wEAnma5coaIet6lLF4vlHbR4UpY
nQvbX0LWZmHAqA/qqLsBAK0vR16oK0oXM+zun4nef2DgWM1ozeoAbnuSqyCMq9J7
=KLLw
-----END PGP SIGNATURE-----

------enig2SLCAOEIEGKGHGPMVKRVA--


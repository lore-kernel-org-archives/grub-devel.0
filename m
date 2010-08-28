Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OpLNO-0002Gv-8g
	for mharc-grub-devel@gnu.org; Sat, 28 Aug 2010 09:23:18 -0400
Received: from [140.186.70.92] (port=42615 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OpLNK-0002Gp-S0
	for grub-devel@gnu.org; Sat, 28 Aug 2010 09:23:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OpLNJ-00036T-Hy
	for grub-devel@gnu.org; Sat, 28 Aug 2010 09:23:14 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:56453)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OpLNJ-00036G-74
	for grub-devel@gnu.org; Sat, 28 Aug 2010 09:23:13 -0400
Received: by eyh5 with SMTP id 5so2678197eyh.0
	for <grub-devel@gnu.org>; Sat, 28 Aug 2010 06:23:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=xTbJgdVtjrxROaqkuVJlVvxTWdyomdGtU5hqZKl+Pgg=;
	b=YfWmBLrsLYBb0qm+3yTspPRrAnVp3auFcShFJZD0XbCsl7y3+fG+hMGicpNIkIhGv/
	32+QzkEM1Cz6brnD/20w/Q1TEyTG+5IGBzcz9e2R3fYA4aIKLkuBeGvrs4ICu4V33RBs
	JaxcVyPFvZQEs64IrsWvyE0htM5YTmGbvwRUo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=h9M32MqU4BztRoLuP12ixgNAYNjXBlyhpt/LSZWKvulWKgCldzs6vc517uLHksovBn
	XHYqMOTKjQpWvTrb0laOaz/22T6bzumzldOM5QNGJLRW5GDFmhnLO8K0RjEsVIUcKp5m
	jR/YTorNIbXgYShloj0dcjffgt/H15uREbgYw=
MIME-Version: 1.0
Received: by 10.213.101.3 with SMTP id a3mr618903ebo.28.1283001791437; Sat, 28
	Aug 2010 06:23:11 -0700 (PDT)
Received: by 10.14.119.144 with HTTP; Sat, 28 Aug 2010 06:23:11 -0700 (PDT)
In-Reply-To: <4C78FFAB.1000906@t-online.de>
References: <4C78FFAB.1000906@t-online.de>
Date: Sat, 28 Aug 2010 18:53:11 +0530
Message-ID: <AANLkTi=M9_Vm4oDG5j--N+E8fk6K_hPy39E=hJk7yWNB@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174c3d2e065bc0048ee222ce
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Build fails due to wrong placement of -llibrary options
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
X-List-Received-Date: Sat, 28 Aug 2010 13:23:16 -0000

--0015174c3d2e065bc0048ee222ce
Content-Type: text/plain; charset=ISO-8859-1

On Sat, Aug 28, 2010 at 5:53 PM, Christian Franke
<Christian.Franke@t-online.de> wrote:
>
> $ grep ^grub_bin2h_LD Makefile
> grub_bin2h_LDADD = libgrub.a
> grub_bin2h_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) $(LIBINTL)
> $(LIBDEVMAPPER)
>
> The above should be:
> grub_bin2h_LDADD = libgrub.a $(LIBINTL) $(LIBDEVMAPPER)
> grub_bin2h_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
>
> Same for all other utils. This likely needs to be fixed in gentpl.py.
>

It is not necessary to modify gentpl.py, fixing in Makefile.util.def
should be sufficient.  Attached patch fixes all these AFAICS.



thanks,
-- 
bvk.chaitanya

--0015174c3d2e065bc0048ee222ce
Content-Type: text/x-diff; charset=US-ASCII; name="ldadd.patch"
Content-Disposition: attachment; filename="ldadd.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gdehpvbx0

PT09IG1vZGlmaWVkIGZpbGUgJ01ha2VmaWxlLnV0aWwuZGVmJwotLS0gTWFrZWZpbGUudXRpbC5k
ZWYJMjAxMC0wOC0yMyAxNTo1MzozOSArMDAwMAorKysgTWFrZWZpbGUudXRpbC5kZWYJMjAxMC0w
OC0yOCAxMzowNTozNCArMDAwMApAQCAtOTksNyArOTksNyBAQAogICBuYW1lID0gZ3J1Yi1iaW4y
aDsKICAgY29tbW9uID0gdXRpbC9iaW4yaC5jOwogICBsZGFkZCA9IGxpYmdydWIuYTsKLSAgbGRm
bGFncyA9ICckKExJQklOVEwpICQoTElCREVWTUFQUEVSKSc7CisgIGxkYWRkID0gJyQoTElCSU5U
TCkgJChMSUJERVZNQVBQRVIpJzsKICAgbWFuc2VjdGlvbiA9IDE7CiB9OwogCkBAIC0xMTIsNyAr
MTEyLDcgQEAKICAgZXh0cmFfZGlzdCA9IHV0aWwvZ3J1Yi1ta2ltYWdleHguYzsKIAogICBsZGFk
ZCA9IGxpYmdydWIuYTsKLSAgbGRmbGFncyA9ICckKExJQklOVEwpICQoTElCREVWTUFQUEVSKSc7
CisgIGxkYWRkID0gJyQoTElCSU5UTCkgJChMSUJERVZNQVBQRVIpJzsKICAgY3BwZmxhZ3MgPSAn
LURHUlVCX1BLR0xJQlJPT1RESVI9XCIkKHBrZ2xpYnJvb3RkaXIpXCInOwogfTsKIApAQCAtMTIz
LDcgKzEyMyw3IEBACiAgIGNvbW1vbiA9IHV0aWwvZ3J1Yi1ta3JlbHBhdGguYzsKIAogICBsZGFk
ZCA9IGxpYmdydWIuYTsKLSAgbGRmbGFncyA9ICckKExJQklOVEwpICQoTElCREVWTUFQUEVSKSc7
CisgIGxkYWRkID0gJyQoTElCSU5UTCkgJChMSUJERVZNQVBQRVIpJzsKIH07CiAKIHByb2dyYW0g
PSB7CkBAIC0xMzMsNyArMTMzLDcgQEAKICAgY29tbW9uID0gdXRpbC9ncnViLXNjcmlwdC1jaGVj
ay5jOwogCiAgIGxkYWRkID0gbGliZ3J1Yi5hOwotICBsZGZsYWdzID0gJyQoTElCSU5UTCkgJChM
SUJERVZNQVBQRVIpJzsKKyAgbGRhZGQgPSAnJChMSUJJTlRMKSAkKExJQkRFVk1BUFBFUiknOwog
fTsKIAogcHJvZ3JhbSA9IHsKQEAgLTE0Myw3ICsxNDMsNyBAQAogICBjb21tb24gPSB1dGlsL2dy
dWItZWRpdGVudi5jOwogCiAgIGxkYWRkID0gbGliZ3J1Yi5hOwotICBsZGZsYWdzID0gJyQoTElC
SU5UTCkgJChMSUJERVZNQVBQRVIpJzsKKyAgbGRhZGQgPSAnJChMSUJJTlRMKSAkKExJQkRFVk1B
UFBFUiknOwogfTsKIAogcHJvZ3JhbSA9IHsKQEAgLTE1Myw3ICsxNTMsNyBAQAogICBjb21tb24g
PSB1dGlsL2dydWItbWtwYXNzd2QtcGJrZGYyLmM7CiAKICAgbGRhZGQgPSBsaWJncnViLmE7Ci0g
IGxkZmxhZ3MgPSAnJChMSUJJTlRMKSAkKExJQkRFVk1BUFBFUiknOworICBsZGFkZCA9ICckKExJ
QklOVEwpICQoTElCREVWTUFQUEVSKSc7CiAgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZKSc7CiAg
IGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSknOwogfTsKQEAgLTE3MSw3ICsxNzEsNyBAQAog
ICBjb21tb24gPSB1dGlsL2dydWItcGUyZWxmLmM7CiAKICAgbGRhZGQgPSBsaWJncnViLmE7Ci0g
IGxkZmxhZ3MgPSAnJChMSUJJTlRMKSc7CisgIGxkYWRkID0gJyQoTElCSU5UTCknOwogICBjb25k
aXRpb24gPSBDT05EX0dSVUJfUEUyRUxGOwogfTsKIApAQCAtMTgxLDcgKzE4MSw3IEBACiAgIGNv
bW1vbiA9IHV0aWwvZ3J1Yi1mc3Rlc3QuYzsKIAogICBsZGFkZCA9IGxpYmdydWIuYTsKLSAgbGRm
bGFncyA9ICckKExJQklOVEwpICQoTElCREVWTUFQUEVSKSc7CisgIGxkYWRkID0gJyQoTElCSU5U
TCkgJChMSUJERVZNQVBQRVIpJzsKICAgY29uZGl0aW9uID0gQ09ORF9HUlVCX0ZTVEVTVDsKIH07
CiAKQEAgLTE5NCw4ICsxOTQsOCBAQAogICBjZmxhZ3MgPSAnJChmcmVldHlwZV9jZmxhZ3MpJzsK
IAogICBsZGFkZCA9IGxpYmdydWIuYTsKLSAgbGRmbGFncyA9ICckKExJQklOVEwpICQoTElCREVW
TUFQUEVSKSc7Ci0gIGxkZmxhZ3MgPSAnJChmcmVldHlwZV9saWJzKSc7CisgIGxkYWRkID0gJyQo
TElCSU5UTCkgJChMSUJERVZNQVBQRVIpJzsKKyAgbGRhZGQgPSAnJChmcmVldHlwZV9saWJzKSc7
CiAgIGNvbmRpdGlvbiA9IENPTkRfR1JVQl9NS0ZPTlQ7CiB9OwogCkBAIC0yMTIsNyArMjEyLDcg
QEAKICAgc3BhcmM2NF9pZWVlMTI3NSA9IHV0aWwvaWVlZTEyNzUvZGV2aWNlbWFwLmM7CiAKICAg
bGRhZGQgPSBsaWJncnViLmE7Ci0gIGxkZmxhZ3MgPSAnJChMSUJJTlRMKSAkKExJQkRFVk1BUFBF
UikgJChMSUJVVElMKSc7CisgIGxkYWRkID0gJyQoTElCSU5UTCkgJChMSUJERVZNQVBQRVIpICQo
TElCVVRJTCknOwogfTsKIAogcHJvZ3JhbSA9IHsKQEAgLTIyMiw3ICsyMjIsNyBAQAogICBjb21t
b24gPSB1dGlsL2dydWItcHJvYmUuYzsKIAogICBsZGFkZCA9IGxpYmdydWIuYTsKLSAgbGRmbGFn
cyA9ICckKExJQklOVEwpICQoTElCREVWTUFQUEVSKSAkKExJQlVUSUwpJzsKKyAgbGRhZGQgPSAn
JChMSUJJTlRMKSAkKExJQkRFVk1BUFBFUikgJChMSUJVVElMKSc7CiB9OwogCiBwcm9ncmFtID0g
ewpAQCAtMjM5LDcgKzIzOSw3IEBACiAgIHNwYXJjNjRfaWVlZTEyNzUgPSB1dGlsL2x2bS5jOwog
CiAgIGxkYWRkID0gbGliZ3J1Yi5hOwotICBsZGZsYWdzID0gJyQoTElCSU5UTCkgJChMSUJERVZN
QVBQRVIpICQoTElCVVRJTCknOworICBsZGFkZCA9ICckKExJQklOVEwpICQoTElCREVWTUFQUEVS
KSAkKExJQlVUSUwpJzsKIAogICBlbmFibGUgPSBpMzg2X3BjOwogICBlbmFibGUgPSBzcGFyYzY0
X2llZWUxMjc1OwpAQCAtNTA2LDUgKzUwNiw1IEBACiAgIGNvbW1vbiA9IGdydWItY29yZS90ZXN0
cy9saWIvdGVzdC5jOwogICBjZmxhZ3MgPSAtV25vLWZvcm1hdDsKICAgbGRhZGQgPSBsaWJncnVi
LmE7Ci0gIGxkZmxhZ3MgPSAnJChMSUJERVZNQVBQRVIpJzsKKyAgbGRhZGQgPSAnJChMSUJERVZN
QVBQRVIpJzsKIH07Cgo=
--0015174c3d2e065bc0048ee222ce--


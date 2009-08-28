Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh1Ok-0008Ou-7b
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 09:21:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh1Oh-0008L3-La
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:21:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh1Oc-0008EH-EY
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:21:42 -0400
Received: from [199.232.76.173] (port=36214 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh1Oc-0008Dx-8R
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:21:38 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:51742)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh1Ob-0001g3-2j
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:21:37 -0400
Received: by bwz22 with SMTP id 22so1884995bwz.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 06:21:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=su0Rpw40iVQuzPdazPBx7vWmwEkK705dPfn+x3Iswu4=;
	b=GrSXXS6g0wdW3p8DwNETiwwrdBVuhjUCaFgDAHPx6etlmrHcOnd222OTK9osVtcpls
	lNiijXmCWjFe6GwQK+wlMQ+OHTxSG9MAneTDxuWQhD9DLu+1ampaSL3nIim6YKp9nj27
	TOkT55w9mbFwOaU8jXc/C/w7IzMygCWvROddA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=b1gSUlC2rQ8ZPP8fsSMzem+kN/ilKPJrkf+phlen5v0FBH8DJ2Rp5LzrNezSmtR0l9
	BvijSY5yqAJ5fBHHgYqNBDSXtJ6BjinS+gRh5RBYXcr6bxaqWROD4/DDRJm0OEVsLqXR
	z4i2gDN5HxqBSZ/qOpdveN30CKRzvDHX7v9nU=
MIME-Version: 1.0
Received: by 10.204.160.70 with SMTP id m6mr898716bkx.212.1251465695492; Fri, 
	28 Aug 2009 06:21:35 -0700 (PDT)
In-Reply-To: <d7ead6de0908271431q55bf5b7bna79d15a37fb481a2@mail.gmail.com>
References: <d7ead6de0908241222p3e61a83bg5f4cff7e57f26f25@mail.gmail.com>
	<d7ead6de0908241223g54a60ab9yf32d6319db24db7f@mail.gmail.com>
	<20090826003131.GC25183@thorin>
	<d7ead6de0908271431q55bf5b7bna79d15a37fb481a2@mail.gmail.com>
Date: Fri, 28 Aug 2009 15:21:35 +0200
Message-ID: <d7ead6de0908280621p4ec2e680x9078e26dc4f2aa9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015175cdb1a3a7975047233902b
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] UTF-8 to UTF-16 transformation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 28 Aug 2009 13:21:44 -0000

--0015175cdb1a3a7975047233902b
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Thu, Aug 27, 2009 at 11:31 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Wed, Aug 26, 2009 at 2:31 AM, Robert Millan<rmh@aybabtu.com> wrote:
>> On Mon, Aug 24, 2009 at 09:23:22PM +0200, Vladimir 'phcoder' Serbinenko =
wrote:
>>
>>> 2009-08-24 =A0Vladimir Serbinenko =A0<phcoder@gmail.com>
>>>
>>> =A0 =A0 =A0 UTF-8 to UTF-16 transformation.
>>>
>>> =A0 =A0 =A0 * conf/common.rmk (pkglib_MODULES): Add utf.mod
>>> =A0 =A0 =A0 (utf_mod_SOURCES): New variable.
>>> =A0 =A0 =A0 (utf_mod_CFLAGS): Likewise.
>>> =A0 =A0 =A0 (utf_mod_LDFLAGS): Likewise.
>>> =A0 =A0 =A0 * include/grub/utf.h: New file.
>>> =A0 =A0 =A0 * lib/utf.c: New file. (Based on grub_utf8_to_ucs4 from ker=
n/misc.c)
>>
>> Sounds like we could end up needing more of this (to other charsets), so
>> why not give this module a generic name to hint as to where it can be ad=
ded?
>>
> I'm ok with renaming but whether a conversion goes to charset.mod is
> perhaps to be decided on case-by-case basis-
>> The conversion functions in kern/misc.c could eventually move there as w=
ell,
>> once UTF-8 support becomes optional in the kernel.
> utf16_to_utf8 can be moved now out of the kernel but it's used by some
> fs modules (e.g. fat). Perhaps utf16_to_utf8 should be a separate
> module? This would decrease the size of biggest cores with the price
> of its increase in smaller cores.
>>
>> GNU libc has "iconv" command and "iconv_*" facilities for charset conver=
sion,
>> how about iconv.mod for consistency?
>>
>>> + =A0 =A0 =A0 if ((c & 0x80) =3D=3D 0x00)
>>> + =A0 =A0 =A0 =A0 code =3D c;
>>> + =A0 =A0 =A0 else if ((c & 0xe0) =3D=3D 0xc0)
>>
>> These should be macroified.
>>
> Actually this are accelerated bitchecks (bit numbers follow specific
> and easy pattern) and for real readability would have to be written in
> binary but AFAIK binary notation isn't supported in C code and would
> result in overly long strings
>> --
>> Robert Millan
>>
>> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when=
 (and
>> =A0how) you may access your data; but nobody's threatening your freedom:=
 we
>> =A0still allow you to remove your data and not access it at all."
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0015175cdb1a3a7975047233902b
Content-Type: text/plain; charset=US-ASCII; name="utf.diff"
Content-Disposition: attachment; filename="utf.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fywyc9680

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBhYjU0MmUyLi4zNjdhYjA1
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xNTgsNiArMTU4LDE3
IEBACiAKIDIwMDktMDgtMjQgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNv
bT4KIAorCVVURi04IHRvIFVURi0xNiB0cmFuc2Zvcm1hdGlvbi4KKworCSogY29uZi9jb21tb24u
cm1rIChwa2dsaWJfTU9EVUxFUyk6IEFkZCB1dGYubW9kCisJKHV0Zl9tb2RfU09VUkNFUyk6IE5l
dyB2YXJpYWJsZS4KKwkodXRmX21vZF9DRkxBR1MpOiBMaWtld2lzZS4KKwkodXRmX21vZF9MREZM
QUdTKTogTGlrZXdpc2UuCisJKiBpbmNsdWRlL2dydWIvdXRmLmg6IE5ldyBmaWxlLgorCSogbGli
L3V0Zi5jOiBOZXcgZmlsZS4gKEJhc2VkIG9uIGdydWJfdXRmOF90b191Y3M0IGZyb20ga2Vybi9t
aXNjLmMpCisKKzIwMDktMDgtMjQgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWls
LmNvbT4KKwogCSogc2NyaXB0L3NoL2Z1bmN0aW9uLmMgKGdydWJfc2NyaXB0X2Z1bmN0aW9uX2Zp
bmQpOiBDdXQgZXJyb3IgbWVzc2FnZQogCW5vdCB0byBmbG9vZCB0ZXJtaW5hbC4KIAkqIHNjcmlw
dC9zaC9sZXhlci5jIChncnViX3NjcmlwdF95eWxleCk6IFJlbW92ZSBjb21tYW5kIGxpbmUgbGVu
Z3RoCmRpZmYgLS1naXQgYS9jb25mL2NvbW1vbi5ybWsgYi9jb25mL2NvbW1vbi5ybWsKaW5kZXgg
NzcyN2YxOS4uNzM1ZTU3YSAxMDA2NDQKLS0tIGEvY29uZi9jb21tb24ucm1rCisrKyBiL2NvbmYv
Y29tbW9uLnJtawpAQCAtNjMzLDMgKzYzMyw4IEBAIHBrZ2xpYl9NT0RVTEVTICs9IHNldGptcC5t
b2QKIHNldGptcF9tb2RfU09VUkNFUyA9IGxpYi8kKHRhcmdldF9jcHUpL3NldGptcC5TCiBzZXRq
bXBfbW9kX0FTRkxBR1MgPSAkKENPTU1PTl9BU0ZMQUdTKQogc2V0am1wX21vZF9MREZMQUdTID0g
JChDT01NT05fTERGTEFHUykKKworcGtnbGliX01PRFVMRVMgKz0gY2hhcnNldC5tb2QKK2NoYXJz
ZXRfbW9kX1NPVVJDRVMgPSBsaWIvY2hhcnNldC5jCitjaGFyc2V0X21vZF9DRkxBR1MgPSAkKENP
TU1PTl9DRkxBR1MpCitjaGFyc2V0X21vZF9MREZMQUdTID0gJChDT01NT05fTERGTEFHUykKZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9jaGFyc2V0LmggYi9pbmNsdWRlL2dydWIvY2hhcnNldC5o
Cm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAuLjIyYjY3MjQKLS0tIC9kZXYvbnVs
bAorKysgYi9pbmNsdWRlL2dydWIvY2hhcnNldC5oCkBAIC0wLDAgKzEsNTAgQEAKKy8qCisgKiAg
R1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAw
OSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKgorICogIEdSVUIgaXMgZnJlZSBz
b2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQorICogIGl0IHVu
ZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlz
aGVkIGJ5CisgKiAgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24g
MyBvZiB0aGUgTGljZW5zZSwgb3IKKyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJz
aW9uLgorICoKKyAqICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2ls
bCBiZSB1c2VmdWwsCisgKiAgYnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4g
dGhlIGltcGxpZWQgd2FycmFudHkgb2YKKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBG
T1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwgUHVibGlj
IExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2Vp
dmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKKyAqICBhbG9uZyB3
aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCisg
Ki8KKworI2lmbmRlZiBHUlVCX0NIQVJTRVRfSEVBREVSCisjZGVmaW5lIEdSVUJfQ0hBUlNFVF9I
RUFERVIJMQorCisjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgorCisjZGVmaW5lIEdSVUJfVUlOVDhf
MV9MRUFESU5HQklUIDB4ODAKKyNkZWZpbmUgR1JVQl9VSU5UOF8yX0xFQURJTkdCSVRTIDB4YzAK
KyNkZWZpbmUgR1JVQl9VSU5UOF8zX0xFQURJTkdCSVRTIDB4ZTAKKyNkZWZpbmUgR1JVQl9VSU5U
OF80X0xFQURJTkdCSVRTIDB4ZjAKKyNkZWZpbmUgR1JVQl9VSU5UOF81X0xFQURJTkdCSVRTIDB4
ZjgKKyNkZWZpbmUgR1JVQl9VSU5UOF82X0xFQURJTkdCSVRTIDB4ZmMKKyNkZWZpbmUgR1JVQl9V
SU5UOF83X0xFQURJTkdCSVRTIDB4ZmUKKworI2RlZmluZSBHUlVCX1VJTlQ4XzFfVFJBSUxJTkdC
SVQgMHgwMQorI2RlZmluZSBHUlVCX1VJTlQ4XzJfVFJBSUxJTkdCSVRTIDB4MDMKKyNkZWZpbmUg
R1JVQl9VSU5UOF8zX1RSQUlMSU5HQklUUyAweDA3CisjZGVmaW5lIEdSVUJfVUlOVDhfNF9UUkFJ
TElOR0JJVFMgMHgwZgorI2RlZmluZSBHUlVCX1VJTlQ4XzVfVFJBSUxJTkdCSVRTIDB4MWYKKyNk
ZWZpbmUgR1JVQl9VSU5UOF82X1RSQUlMSU5HQklUUyAweDNmCisKKyNkZWZpbmUgR1JVQl9VQ1My
X0xJTUlUIDB4MTAwMDAKKyNkZWZpbmUgR1JVQl9VVEYxNl9VUFBFUl9TVVJST0dBVEUoY29kZSkg
XAorICAoMHhEODAwICsgKCgoKGNvZGUpIC0gR1JVQl9VQ1MyX0xJTUlUKSA+PiAxMikgJiAweGZm
ZikpCisjZGVmaW5lIEdSVUJfVVRGMTZfTE9XRVJfU1VSUk9HQVRFKGNvZGUpIFwKKyAgKDB4REMw
MCArICgoKGNvZGUpIC0gR1JVQl9VQ1MyX0xJTUlUKSAmIDB4ZmZmKSkKKworZ3J1Yl9zc2l6ZV90
CitncnViX3V0ZjhfdG9fdXRmMTYgKGdydWJfdWludDE2X3QgKmRlc3QsIGdydWJfc2l6ZV90IGRl
c3RzaXplLAorCQkgICAgY29uc3QgZ3J1Yl91aW50OF90ICpzcmMsIGdydWJfc2l6ZV90IHNyY3Np
emUsCisJCSAgICBjb25zdCBncnViX3VpbnQ4X3QgKipzcmNlbmQpOworCisjZW5kaWYKZGlmZiAt
LWdpdCBhL2xpYi9jaGFyc2V0LmMgYi9saWIvY2hhcnNldC5jCm5ldyBmaWxlIG1vZGUgMTAwNjQ0
CmluZGV4IDAwMDAwMDAuLjhiYzViOTEKLS0tIC9kZXYvbnVsbAorKysgYi9saWIvY2hhcnNldC5j
CkBAIC0wLDAgKzEsMTE2IEBACisvKgorICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rs
b2FkZXIKKyAqICBDb3B5cmlnaHQgKEMpIDE5OTksMjAwMCwyMDAxLDIwMDIsMjAwMywyMDA0LDIw
MDUsMjAwNiwyMDA3LDIwMDgsMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisg
KgorICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5k
L29yIG1vZGlmeQorICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVi
bGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CisgKiAgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwgb3IKKyAqICAoYXQgeW91ciBv
cHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgorICoKKyAqICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGlu
IHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCisgKiAgYnV0IFdJVEhPVVQgQU5ZIFdB
UlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YKKyAqICBNRVJDSEFO
VEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlCisg
KiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4KKyAqCisgKiAg
WW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGlj
IExpY2Vuc2UKKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5n
bnUub3JnL2xpY2Vuc2VzLz4uCisgKi8KKworLyogQ29udmVydCBhIChwb3NzaWJseSBudWxsLXRl
cm1pbmF0ZWQpIFVURi04IHN0cmluZyBvZiBhdCBtb3N0IFNSQ1NJWkUKKyAgIGJ5dGVzIChpZiBT
UkNTSVpFIGlzIC0xLCBpdCBpcyBpZ25vcmVkKSBpbiBsZW5ndGggdG8gYSBVVEYtMTYgc3RyaW5n
LgorICAgUmV0dXJuIHRoZSBudW1iZXIgb2YgY2hhcmFjdGVycyBjb252ZXJ0ZWQuIERFU1QgbXVz
dCBiZSBhYmxlIHRvIGhvbGQKKyAgIGF0IGxlYXN0IERFU1RTSVpFIGNoYXJhY3RlcnMuIElmIGFu
IGludmFsaWQgc2VxdWVuY2UgaXMgZm91bmQsIHJldHVybiAtMS4KKyAgIElmIFNSQ0VORCBpcyBu
b3QgTlVMTCwgdGhlbiAqU1JDRU5EIGlzIHNldCB0byB0aGUgbmV4dCBieXRlIGFmdGVyIHRoZQor
ICAgbGFzdCBieXRlIHVzZWQgaW4gU1JDLiAgKi8KKworI2luY2x1ZGUgPGdydWIvY2hhcnNldC5o
PgorCitncnViX3NzaXplX3QKK2dydWJfdXRmOF90b191dGYxNiAoZ3J1Yl91aW50MTZfdCAqZGVz
dCwgZ3J1Yl9zaXplX3QgZGVzdHNpemUsCisJCSAgICBjb25zdCBncnViX3VpbnQ4X3QgKnNyYywg
Z3J1Yl9zaXplX3Qgc3Jjc2l6ZSwKKwkJICAgIGNvbnN0IGdydWJfdWludDhfdCAqKnNyY2VuZCkK
K3sKKyAgZ3J1Yl91aW50MTZfdCAqcCA9IGRlc3Q7CisgIGludCBjb3VudCA9IDA7CisgIGdydWJf
dWludDMyX3QgY29kZSA9IDA7CisKKyAgaWYgKHNyY2VuZCkKKyAgICAqc3JjZW5kID0gc3JjOwor
CisgIHdoaWxlIChzcmNzaXplICYmIGRlc3RzaXplKQorICAgIHsKKyAgICAgIGdydWJfdWludDMy
X3QgYyA9ICpzcmMrKzsKKyAgICAgIGlmIChzcmNzaXplICE9IChncnViX3NpemVfdCktMSkKKwlz
cmNzaXplLS07CisgICAgICBpZiAoY291bnQpCisJeworCSAgaWYgKChjICYgR1JVQl9VSU5UOF8y
X0xFQURJTkdCSVRTKSAhPSBHUlVCX1VJTlQ4XzFfTEVBRElOR0JJVCkKKwkgICAgeworCSAgICAg
IC8qIGludmFsaWQgKi8KKwkgICAgICByZXR1cm4gLTE7CisJICAgIH0KKwkgIGVsc2UKKwkgICAg
eworCSAgICAgIGNvZGUgPDw9IDY7CisJICAgICAgY29kZSB8PSAoYyAmIEdSVUJfVUlOVDhfNl9U
UkFJTElOR0JJVFMpOworCSAgICAgIGNvdW50LS07CisJICAgIH0KKwl9CisgICAgICBlbHNlCisJ
eworCSAgaWYgKGMgPT0gMCkKKwkgICAgYnJlYWs7CisKKwkgIGlmICgoYyAmIEdSVUJfVUlOVDhf
MV9MRUFESU5HQklUKSA9PSAwKQorCSAgICBjb2RlID0gYzsKKwkgIGVsc2UgaWYgKChjICYgR1JV
Ql9VSU5UOF8zX0xFQURJTkdCSVRTKSA9PSBHUlVCX1VJTlQ4XzJfTEVBRElOR0JJVFMpCisJICAg
IHsKKwkgICAgICBjb3VudCA9IDE7CisJICAgICAgY29kZSA9IGMgJiBHUlVCX1VJTlQ4XzVfVFJB
SUxJTkdCSVRTOworCSAgICB9CisJICBlbHNlIGlmICgoYyAmIEdSVUJfVUlOVDhfNF9MRUFESU5H
QklUUykgPT0gR1JVQl9VSU5UOF8zX0xFQURJTkdCSVRTKQorCSAgICB7CisJICAgICAgY291bnQg
PSAyOworCSAgICAgIGNvZGUgPSBjICYgR1JVQl9VSU5UOF80X1RSQUlMSU5HQklUUzsKKwkgICAg
fQorCSAgZWxzZSBpZiAoKGMgJiBHUlVCX1VJTlQ4XzVfTEVBRElOR0JJVFMpID09IEdSVUJfVUlO
VDhfNF9MRUFESU5HQklUUykKKwkgICAgeworCSAgICAgIGNvdW50ID0gMzsKKwkgICAgICBjb2Rl
ID0gYyAmIEdSVUJfVUlOVDhfM19UUkFJTElOR0JJVFM7CisJICAgIH0KKwkgIGVsc2UgaWYgKChj
ICYgR1JVQl9VSU5UOF82X0xFQURJTkdCSVRTKSA9PSBHUlVCX1VJTlQ4XzVfTEVBRElOR0JJVFMp
CisJICAgIHsKKwkgICAgICBjb3VudCA9IDQ7CisJICAgICAgY29kZSA9IGMgJiBHUlVCX1VJTlQ4
XzJfVFJBSUxJTkdCSVRTOworCSAgICB9CisJICBlbHNlIGlmICgoYyAmIEdSVUJfVUlOVDhfN19M
RUFESU5HQklUUykgPT0gR1JVQl9VSU5UOF82X0xFQURJTkdCSVRTKQorCSAgICB7CisJICAgICAg
Y291bnQgPSA1OworCSAgICAgIGNvZGUgPSBjICYgR1JVQl9VSU5UOF8xX1RSQUlMSU5HQklUOwor
CSAgICB9CisJICBlbHNlCisJICAgIHJldHVybiAtMTsKKwl9CisKKyAgICAgIGlmIChjb3VudCA9
PSAwKQorCXsKKwkgIGlmIChkZXN0c2l6ZSA8IDIgJiYgY29kZSA+PSBHUlVCX1VDUzJfTElNSVQp
CisJICAgIGJyZWFrOworCSAgaWYgKGNvZGUgPj0gR1JVQl9VQ1MyX0xJTUlUKQorCSAgICB7CisJ
ICAgICAgKnArKyA9IEdSVUJfVVRGMTZfVVBQRVJfU1VSUk9HQVRFIChjb2RlKTsKKwkgICAgICAq
cCsrID0gR1JVQl9VVEYxNl9MT1dFUl9TVVJST0dBVEUgKGNvZGUpOworCSAgICAgIGRlc3RzaXpl
IC09IDI7CisJICAgIH0KKwkgIGVsc2UKKwkgICAgeworCSAgICAgICpwKysgPSBjb2RlOworCSAg
ICAgIGRlc3RzaXplLS07CisJICAgIH0KKwl9CisgICAgfQorCisgIGlmIChzcmNlbmQpCisgICAg
KnNyY2VuZCA9IHNyYzsKKyAgcmV0dXJuIHAgLSBkZXN0OworfQo=
--0015175cdb1a3a7975047233902b--



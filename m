Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAWUM-00052w-Ut
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 17:53:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAWUL-00052R-Pf
	for grub-devel@gnu.org; Sat, 30 May 2009 17:53:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAWUH-00050J-57
	for grub-devel@gnu.org; Sat, 30 May 2009 17:53:13 -0400
Received: from [199.232.76.173] (port=35048 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAWUG-00050B-UK
	for grub-devel@gnu.org; Sat, 30 May 2009 17:53:08 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:40745)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAWUG-0003BJ-DO
	for grub-devel@gnu.org; Sat, 30 May 2009 17:53:08 -0400
Received: by bwz5 with SMTP id 5so7460503bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 14:53:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=fzzDy0oiV4a4pd2KUW9pgW8EMCXbYm7vyp91IDVQT7Q=;
	b=gyKrdOr6nzqLQBnpU1+C6pQV8VH7aGmpSIvD4Pr+YnmwOqunIl/Ljm/Wdq35FGkaRC
	R+9ftB9w19sUNYA6JnOU30IMH6h1nzXCGIMFpg3kW5HUKwke+k0Ro+4lprvnIcFIpguC
	eflyaDQ0UMXmVBwt7tbbO3poqLsiuCjToIsqM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=yF1amO4uxFLrIz7AG95FLQbGSzCTAXu/hC8WE/dNyVRmbqWj11J5ASCg92y3vjHwoY
	NqvLkmjDRbGQwH8FSUJxJVZQfqhNzQSpm+dovzIgfo0UemkF6PWYHZ0U2u/bsosL0JUX
	1YlAychxQXzYsEcsTAcrxNg+TNgfCi2GS0pUc=
MIME-Version: 1.0
Received: by 10.204.8.84 with SMTP id g20mr3892127bkg.167.1243720387332; Sat, 
	30 May 2009 14:53:07 -0700 (PDT)
In-Reply-To: <1243720101.26819.3.camel@mj>
References: <d7ead6de0905300803w393f6e14x9e33048a129437e5@mail.gmail.com>
	<1243720101.26819.3.camel@mj>
Date: Sat, 30 May 2009 23:53:07 +0200
Message-ID: <d7ead6de0905301453o76b4aaf9lfac8a44122c9560c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174c358ce30cba046b2837bc
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATH 13/18] Don't use aliases when compiled with Apple's CC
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
X-List-Received-Date: Sat, 30 May 2009 21:53:14 -0000

--0015174c358ce30cba046b2837bc
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Sat, May 30, 2009 at 11:48 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Sat, 2009-05-30 at 17:03 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> Apple's toolchain has troubles handling aliases. Disable them when
>> Apple's toolchain detected.
>
> The patch does some other things. =A0In particular, it introduces
> grub_macho2img.
Sorry. Shouldn't have been the case. Bad branches diff'ed
>
>> + =A0 =A0 =A0printf ("Invalid Mach-O fle\n");
Thanks
>
> I think you mean "file".
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

--0015174c358ce30cba046b2837bc
Content-Type: text/x-patch; charset=US-ASCII; name="13_alias.diff"
Content-Disposition: attachment; filename="13_alias.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcuzp8g0

ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9saXN0LmggYi9pbmNsdWRlL2dydWIvbGlzdC5oCmlu
ZGV4IGViYTEyMzcuLjZlMDM0OTIgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9saXN0LmgKKysr
IGIvaW5jbHVkZS9ncnViL2xpc3QuaApAQCAtNDEsNyArNDEsMTggQEAgdm9pZCBFWFBPUlRfRlVO
QyhncnViX2xpc3RfaW5zZXJ0KSAoZ3J1Yl9saXN0X3QgKmhlYWQsIGdydWJfbGlzdF90IGl0ZW0s
CiAKIC8qIFRoaXMgZnVuY3Rpb24gZG9lc24ndCBleGlzdCwgc28gaWYgYXNzZXJ0aW9uIGlzIGZh
bHNlIGZvciBzb21lIHJlYXNvbiwgdGhlCiAgICBsaW5rZXIgd291bGQgZmFpbC4gICovCisjaWZk
ZWYgQVBQTEVfQ0MKKy8qIFRoaXMgYXBwcm9hY2ggZmFpbHMgd2l0aCBBcHBsZSdzIGdjYy4gVXNl
IGdydWJfYWJvcnQuICAqLworI2luY2x1ZGUgPGdydWIvbWlzYy5oPgorc3RhdGljIGlubGluZSB2
b2lkICoKK2dydWJfYXNzZXJ0X2ZhaWwgKHZvaWQpCit7CisJZ3J1Yl9hYm9ydCAoKTsKKwlyZXR1
cm4gMDsKK30KKyNlbHNlCiBleHRlcm4gdm9pZCogZ3J1Yl9hc3NlcnRfZmFpbCAodm9pZCk7Cisj
ZW5kaWYKIAogI2RlZmluZSBHUlVCX0ZJRUxEX01BVENIKHB0ciwgdHlwZSwgZmllbGQpIFwKICAg
KChjaGFyICopICYocHRyKS0+ZmllbGQgPT0gKGNoYXIgKikgJigodHlwZSkgKHB0cikpLT5maWVs
ZCkKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9taXNjLmggYi9pbmNsdWRlL2dydWIvbWlzYy5o
CmluZGV4IDVjOGJhYTEuLjIzZTBjZTYgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9taXNjLmgK
KysrIGIvaW5jbHVkZS9ncnViL21pc2MuaApAQCAtNDAsOCArNDAsMTAgQEAgY2hhciAqRVhQT1JU
X0ZVTkMoZ3J1Yl9zdHJjYXQpIChjaGFyICpkZXN0LCBjb25zdCBjaGFyICpzcmMpOwogY2hhciAq
RVhQT1JUX0ZVTkMoZ3J1Yl9zdHJuY2F0KSAoY2hhciAqZGVzdCwgY29uc3QgY2hhciAqc3JjLCBp
bnQgYyk7CiAKIC8qIFByb3RvdHlwZXMgZm9yIGFsaWFzZXMuICAqLworI2lmICFkZWZpbmVkIChH
UlVCX1VUSUwpIHx8ICFkZWZpbmVkIChBUFBMRV9DQykKIHZvaWQgKkVYUE9SVF9GVU5DKG1lbW1v
dmUpICh2b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pOwogdm9pZCAq
RVhQT1JUX0ZVTkMobWVtY3B5KSAodm9pZCAqZGVzdCwgY29uc3Qgdm9pZCAqc3JjLCBncnViX3Np
emVfdCBuKTsKKyNlbmRpZgogCiBpbnQgRVhQT1JUX0ZVTkMoZ3J1Yl9tZW1jbXApIChjb25zdCB2
b2lkICpzMSwgY29uc3Qgdm9pZCAqczIsIGdydWJfc2l6ZV90IG4pOwogaW50IEVYUE9SVF9GVU5D
KGdydWJfc3RyY21wKSAoY29uc3QgY2hhciAqczEsIGNvbnN0IGNoYXIgKnMyKTsKZGlmZiAtLWdp
dCBhL2tlcm4vbWlzYy5jIGIva2Vybi9taXNjLmMKaW5kZXggNGM3MWNhOC4uNGI0NmM2NyAxMDA2
NDQKLS0tIGEva2Vybi9taXNjLmMKKysrIGIva2Vybi9taXNjLmMKQEAgLTQ0LDExICs0NCwyMyBA
QCBncnViX21lbW1vdmUgKHZvaWQgKmRlc3QsIGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9zaXplX3Qg
bikKICAgCiAgIHJldHVybiBkZXN0OwogfQorCisjaWZuZGVmIEFQUExFX0NDCiB2b2lkICptZW1t
b3ZlICh2b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pCiAgIF9fYXR0
cmlidXRlX18gKChhbGlhcyAoImdydWJfbWVtbW92ZSIpKSk7CiAvKiBHQ0MgZW1pdHMgcmVmZXJl
bmNlcyB0byBtZW1jcHkoKSBmb3Igc3RydWN0IGNvcGllcyBldGMuICAqLwogdm9pZCAqbWVtY3B5
ICh2b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pCiAgIF9fYXR0cmli
dXRlX18gKChhbGlhcyAoImdydWJfbWVtbW92ZSIpKSk7CisjZWxzZQordm9pZCAqbWVtY3B5ICh2
b2lkICpkZXN0LCBjb25zdCB2b2lkICpzcmMsIGdydWJfc2l6ZV90IG4pCit7CisJcmV0dXJuIGdy
dWJfbWVtbW92ZSAoZGVzdCwgc3JjLCBuKTsKK30KK3ZvaWQgKm1lbW1vdmUgKHZvaWQgKmRlc3Qs
IGNvbnN0IHZvaWQgKnNyYywgZ3J1Yl9zaXplX3QgbikKK3sKKwlyZXR1cm4gZ3J1Yl9tZW1tb3Zl
IChkZXN0LCBzcmMsIG4pOworfQorI2VuZGlmCiAKIGNoYXIgKgogZ3J1Yl9zdHJjcHkgKGNoYXIg
KmRlc3QsIGNvbnN0IGNoYXIgKnNyYykKQEAgLTEzNCw3ICsxNDYsMjIgQEAgZ3J1Yl9wcmludGYg
KGNvbnN0IGNoYXIgKmZtdCwgLi4uKQogICByZXR1cm4gcmV0OwogfSAgCiAKLSNpZm5kZWYgR1JV
Ql9VVElMCisjaWYgZGVmaW5lZCAoQVBQTEVfQ0MpICYmICEgZGVmaW5lZCAoR1JVQl9VVElMKQor
aW50CitncnViX2Vycl9wcmludGYgKGNvbnN0IGNoYXIgKmZtdCwgLi4uKQoreworCXZhX2xpc3Qg
YXA7CisJaW50IHJldDsKKwkKKwl2YV9zdGFydCAoYXAsIGZtdCk7CisJcmV0ID0gZ3J1Yl92cHJp
bnRmIChmbXQsIGFwKTsKKwl2YV9lbmQgKGFwKTsKKwkKKwlyZXR1cm4gcmV0OworfSAgCisjZW5k
aWYKKworI2lmICEgZGVmaW5lZCAoQVBQTEVfQ0MpICYmICEgZGVmaW5lZCAoR1JVQl9VVElMKQog
aW50IGdydWJfZXJyX3ByaW50ZiAoY29uc3QgY2hhciAqZm10LCAuLi4pCiBfX2F0dHJpYnV0ZV9f
ICgoYWxpYXMoImdydWJfcHJpbnRmIikpKTsKICNlbmRpZgpAQCAtMTg1LDggKzIxMiwxMCBAQCBn
cnViX21lbWNtcCAoY29uc3Qgdm9pZCAqczEsIGNvbnN0IHZvaWQgKnMyLCBncnViX3NpemVfdCBu
KQogCiAgIHJldHVybiAwOwogfQorI2lmbmRlZiBBUFBMRV9DQwogaW50IG1lbWNtcCAoY29uc3Qg
dm9pZCAqczEsIGNvbnN0IHZvaWQgKnMyLCBncnViX3NpemVfdCBuKQogICBfX2F0dHJpYnV0ZV9f
ICgoYWxpYXMgKCJncnViX21lbWNtcCIpKSk7CisjZW5kaWYKIAogaW50CiBncnViX3N0cmNtcCAo
Y29uc3QgY2hhciAqczEsIGNvbnN0IGNoYXIgKnMyKQpAQCAtNTM0LDggKzU2MywxMCBAQCBncnVi
X21lbXNldCAodm9pZCAqcywgaW50IGMsIGdydWJfc2l6ZV90IG4pCiAKICAgcmV0dXJuIHM7CiB9
CisjaWZuZGVmIEFQUExFX0NDCiB2b2lkICptZW1zZXQgKHZvaWQgKnMsIGludCBjLCBncnViX3Np
emVfdCBuKQogICBfX2F0dHJpYnV0ZV9fICgoYWxpYXMgKCJncnViX21lbXNldCIpKSk7CisjZW5k
aWYKIAogZ3J1Yl9zaXplX3QKIGdydWJfc3RybGVuIChjb25zdCBjaGFyICpzKQpAQCAtMTA2Niw4
ICsxMDk3LDExIEBAIGdydWJfYWJvcnQgKHZvaWQpCiAKICAgZ3J1Yl9leGl0ICgpOwogfQorCisj
aWZuZGVmIEFQUExFX0NDCiAvKiBHQ0MgZW1pdHMgcmVmZXJlbmNlcyB0byBhYm9ydCgpLiAgKi8K
IHZvaWQgYWJvcnQgKHZvaWQpIF9fYXR0cmlidXRlX18gKChhbGlhcyAoImdydWJfYWJvcnQiKSkp
OworI2VuZGlmCiAKICNpZmRlZiBORUVEX0VOQUJMRV9FWEVDVVRFX1NUQUNLCiAvKiBTb21lIGdj
YyB2ZXJzaW9ucyBnZW5lcmF0ZSBhIGNhbGwgdG8gdGhpcyBmdW5jdGlvbgo=
--0015174c358ce30cba046b2837bc--



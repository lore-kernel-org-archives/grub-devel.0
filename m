Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M3hCm-0007iX-HS
	for mharc-grub-devel@gnu.org; Mon, 11 May 2009 21:54:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M3hCk-0007iP-Kx
	for grub-devel@gnu.org; Mon, 11 May 2009 21:54:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M3hCk-0007iD-3S
	for grub-devel@gnu.org; Mon, 11 May 2009 21:54:50 -0400
Received: from [199.232.76.173] (port=60245 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M3hCj-0007iA-Uv
	for grub-devel@gnu.org; Mon, 11 May 2009 21:54:49 -0400
Received: from ey-out-1920.google.com ([74.125.78.145]:31157)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M3hCj-0003pd-BK
	for grub-devel@gnu.org; Mon, 11 May 2009 21:54:49 -0400
Received: by ey-out-1920.google.com with SMTP id 13so773686eye.24
	for <grub-devel@gnu.org>; Mon, 11 May 2009 18:54:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=nj19BNj8sVVy7Ow+/aeQnlBwbjcTrrPHd0a+kTBnqJk=;
	b=GmLcrgyDP5WNkeEyYEHhmM4LtcC2FcMnt8m2/HfnPKo8CiE85m+JB/kAMyUs0bd1l4
	tsbn166ksa54p8GSdk6+0j4IjZaYkMB+EYnT4WA6aEliXM0mkD1T1V23ADr994sR37mP
	T5f5W2PTGuKaqx9POwDO0zHeOIErtCoP556QM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=K2y5rHIUgTxdZoGrs4CgzStqIfLzgXa6C50oU3kDdgAd5cTYdxNhfrEoLgDKYGLtDH
	SUn8DAAeyOLSAQ24Wz2aVdXrbodj9Yvuwc8twwmPdrmRULnlCNF+zdRqxHNW408Sf9sQ
	zVxUVgqjB34dIIe1j5zqlChqDkMMNG/UX8xXo=
MIME-Version: 1.0
Received: by 10.210.130.14 with SMTP id c14mr5971716ebd.90.1242093287121; Mon, 
	11 May 2009 18:54:47 -0700 (PDT)
In-Reply-To: <acc911d90905111104m3d976968h16d8e71d30e2e472@mail.gmail.com>
References: <d7ead6de0905100946q561ce8bcgab880b6efcd22d0a@mail.gmail.com>
	<48f46e890905110348u23ca548bh68b068cb4cc9008@mail.gmail.com>
	<d7ead6de0905110930o26f8aa8cu489e5f4f0923e32c@mail.gmail.com>
	<d7ead6de0905110945rf897e8exa7869954ab28dec6@mail.gmail.com>
	<acc911d90905111104m3d976968h16d8e71d30e2e472@mail.gmail.com>
Date: Tue, 12 May 2009 03:54:47 +0200
Message-ID: <d7ead6de0905111854u1583f0daua7ced6083094261f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174c3d622821ff0469ad61c5
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Make grub2 compile with Apple's gcc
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
X-List-Received-Date: Tue, 12 May 2009 01:54:51 -0000

--0015174c3d622821ff0469ad61c5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Mon, May 11, 2009 at 8:04 PM, step21 <flo@terrorpop.de> wrote:
> It compiles for me, but even with outcommented line in grub-mkimage.c
> it does not start.
It's a bug in objconv with 64-bit images. Add this patch workaround
(prefix workaround still applies). Also this patch-on-patch contains
another improvement for 64-bit apple compiler
>
> On Mon, May 11, 2009 at 6:45 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>> On Mon, May 11, 2009 at 6:30 PM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>>> On Mon, May 11, 2009 at 12:48 PM, Peter Cros <pxwpxw8@gmail.com> wrote:
>>>>
>>>> Hi,
>>>> patches were applied with grub2 rev 2202, compiles and builds grub.efi=
 in Mac OSX 10.5.6 , i686-apple-darwin9-gcc-4.0.1, with no errors, but fail=
s to run grub.efi.
>>>> ./configure =A0--with-platform=3Defi --target=3Dx86_64
>>>> ./grub-mkimage -d . -o grubosx.efi appleldr boot cat cmp chain configf=
ile crc date echo ext2 fixvideo fat fs_uuid gpt gptsync halt help hexdump h=
fs =A0hfsplus iso9660 linux loopback loadbios lspci ls minicmd memrw ntfs p=
c pci reboot reiserfs read scsi sleep search sh video videotest xfs
>>>> rEFIt then gives -
>>>> =A0=A0 =A0Starting grubosx.efi
>>>> and hangs there (i.e. before the Welcome to GRUB).
>>>
>> Also it looks like the problems are limited to kernel.mod. If you take
>> this file from linux build rest should be fine
>>> It's a bug in grub-mkimage - it inappropriately assumes that text is a
>>> first segment. I'll fix it. Temporarily you can just comment out the
>>> following line:
>>> util/i386/efi/grub-mkimage.c: line 104: strcpy (kernel_image + sizeof
>>> (Elf_Ehdr) + GRUB_KERNEL_MACHINE_PREFIX, prefix);
>>>>
>>>> Attempt to compile macho2img.c gave error, but is this needed for x86_=
64?
>>>>
>>>> On Mon, May 11, 2009 at 2:46 AM, Vladimir 'phcoder' Serbinenko <phcode=
r@gmail.com> wrote:
>>>>>
>>>>> Hello. With this patch you can compile grub2 using Apple's gcc. Only =
partially tested. You need objconv available from http://www.agner.org/opti=
mize/ licensed under GPL and additionally patched with attached patch
>>>>> Then you need to patch grub2 with attached patch. If you compile for =
i386-pcbefore you begin you need to compile execute:
>>>>> gcc -o macho2img util/macho2img.c -Iinclude
>>>>> Then just compile grub2 normally. I will look how to automatise the c=
ompilation of macho2img
>>>>> --
>>>>> Regards
>>>>> Vladimir 'phcoder' Serbinenko
>>>>>
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>
>>>>
>>>>
>>>>
>>>> --
>>>> Cros (pxw)
>>>>
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>
>>>
>>>
>>> --
>>> Regards
>>> Vladimir 'phcoder' Serbinenko
>>>
>>
>>
>>
>> --
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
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

--0015174c3d622821ff0469ad61c5
Content-Type: text/x-patch; charset=US-ASCII; name="apple2.diff"
Content-Disposition: attachment; filename="apple2.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fuly8m5e0

ZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCBhZDQ1ZTJjLi45
ZDBhOGI5IDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0z
NDQsMTYgKzM0NCwyMSBAQCBpZiB0ZXN0ICJ4JHRhcmdldF9tNjQiID0geDE7IHRoZW4KICAgVEFS
R0VUX01PRFVMRV9GT1JNQVQ9ImVsZjY0IgogZmkKIAotaWYgdGVzdCAiJHRhcmdldF9jcHUiLSIk
cGxhdGZvcm0iID0geDg2XzY0LWVmaSAmJiB0ZXN0IHgkVEFSR0VUX0FQUExFX0NDID09IHgwOyB0
aGVuCitpZiB0ZXN0ICIkdGFyZ2V0X2NwdSItIiRwbGF0Zm9ybSIgPSB4ODZfNjQtZWZpOyB0aGVu
CiAgICMgVXNlIGxhcmdlIG1vZGVsIHRvIHN1cHBvcnQgNEcgbWVtb3J5CiAgIEFDX0NBQ0hFX0NI
RUNLKFt3aGV0aGVyIG9wdGlvbiAtbWNtb2RlbD1sYXJnZSB3b3Jrc10sIGdydWJfY3ZfY2NfbWNt
b2RlbCwgWworICAgIFNBVkVEX0NGTEFHUz0kQ0ZMQUdTCiAgICAgQ0ZMQUdTPSIkQ0ZMQUdTIC1t
NjQgLW1jbW9kZWw9bGFyZ2UiCiAgICAgQUNfQ09NUElMRV9JRkVMU0UoW0FDX0xBTkdfUFJPR1JB
TShbW11dLCBbW11dKV0sCiAJCSAgICAgIFtncnViX2N2X2NjX21jbW9kZWw9eWVzXSwKIAkJICAg
ICAgW2dydWJfY3ZfY2NfbWNtb2RlbD1ub10pCiAgIF0pCi0gIGlmIHRlc3QgIngkZ3J1Yl9jdl9j
Y19ub19tY21vZGVsIiA9IHhubzsgdGhlbgotICAgIEFDX01TR19FUlJPUihbLW1jbW9kZWw9bGFy
Z2Ugbm90IHN1cHBvcnRlZCwgdXBncmFkZSB5b3VyIGdjY10pCisgIGlmIHRlc3QgIngkZ3J1Yl9j
dl9jY19tY21vZGVsIiA9IHhubzsgdGhlbgorICAgIENGTEFHUz0iJFNBVkVEX0NGTEFHUyAtbTY0
IC1ETUNNT0RFTF9TTUFMTD0xIgorICAgIFRBUkdFVF9DRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1E
TUNNT0RFTF9TTUFMTD0xIiAgICAKKyAgICBBQ19NU0dfV0FSTihbLW1jbW9kZWw9bGFyZ2Ugbm90
IHN1cHBvcnRlZC4gWW91IHdhbid0IGJlIGFibGUgdG8gdXNlIHRoZSBtZW1vcnkgb3ZlciA0R2lC
LiBVcGdyYWRlIHlvdXIgZ2NjXSkKKyAgZWxzZQorICAgIFRBUkdFVF9DRkxBR1M9IiRUQVJHRVRf
Q0ZMQUdTIC1tY21vZGVsPWxhcmdlIgogICBmaQogCiAgICMgRUZJIHdyaXRlcyB0byBzdGFjayBi
ZWxvdyAlcnNwLCB3ZSBtdXN0IG5vdCB1c2UgdGhlIHJlZCB6b25lCkBAIC0zNjcsNyArMzcyLDcg
QEAgaWYgdGVzdCAiJHRhcmdldF9jcHUiLSIkcGxhdGZvcm0iID0geDg2XzY0LWVmaSAmJiB0ZXN0
IHgkVEFSR0VUX0FQUExFX0NDID09IHgwOwogICAgIEFDX01TR19FUlJPUihbLW1uby1yZWQtem9u
ZSBub3Qgc3VwcG9ydGVkLCB1cGdyYWRlIHlvdXIgZ2NjXSkKICAgZmkKIAotICBUQVJHRVRfQ0ZM
QUdTPSIkVEFSR0VUX0NGTEFHUyAtbWNtb2RlbD1sYXJnZSAtbW5vLXJlZC16b25lIgorICBUQVJH
RVRfQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtbW5vLXJlZC16b25lIgogZmkKIAogIwpkaWZmIC0t
Z2l0IGEva2Vybi9lZmkvbW0uYyBiL2tlcm4vZWZpL21tLmMKaW5kZXggNDYzNTc3Ni4uYmU4NTM1
MyAxMDA2NDQKLS0tIGEva2Vybi9lZmkvbW0uYworKysgYi9rZXJuL2VmaS9tbS5jCkBAIC02Myw3
ICs2Myw4IEBAIGdydWJfZWZpX2FsbG9jYXRlX3BhZ2VzIChncnViX2VmaV9waHlzaWNhbF9hZGRy
ZXNzX3QgYWRkcmVzcywKICAgLyogTGltaXQgdGhlIG1lbW9yeSBhY2Nlc3MgdG8gbGVzcyB0aGFu
IDRHQiBmb3IgMzItYml0IHBsYXRmb3Jtcy4gICovCiAgIGlmIChhZGRyZXNzID4gMHhmZmZmZmZm
ZikKICAgICByZXR1cm4gMDsKLSAgCisjZW5kaWYKKyNpZiBHUlVCX1RBUkdFVF9TSVpFT0ZfVk9J
RF9QIDwgOCB8fCBkZWZpbmVkIChNQ01PREVMX1NNQUxMKQogICBpZiAoYWRkcmVzcyA9PSAwKQog
ICAgIHsKICAgICAgIHR5cGUgPSBHUlVCX0VGSV9BTExPQ0FURV9NQVhfQUREUkVTUzsKQEAgLTIx
OCw3ICsyMTksNyBAQCBmaWx0ZXJfbWVtb3J5X21hcCAoZ3J1Yl9lZmlfbWVtb3J5X2Rlc2NyaXB0
b3JfdCAqbWVtb3J5X21hcCwKICAgICAgICBkZXNjID0gTkVYVF9NRU1PUllfREVTQ1JJUFRPUiAo
ZGVzYywgZGVzY19zaXplKSkKICAgICB7CiAgICAgICBpZiAoZGVzYy0+dHlwZSA9PSBHUlVCX0VG
SV9DT05WRU5USU9OQUxfTUVNT1JZCi0jaWYgR1JVQl9UQVJHRVRfU0laRU9GX1ZPSURfUCA8IDgK
KyNpZiBHUlVCX1RBUkdFVF9TSVpFT0ZfVk9JRF9QIDwgOCB8fCBkZWZpbmVkIChNQ01PREVMX1NN
QUxMKQogCSAgJiYgZGVzYy0+cGh5c2ljYWxfc3RhcnQgPD0gMHhmZmZmZmZmZgogI2VuZGlmCiAJ
ICAmJiBkZXNjLT5waHlzaWNhbF9zdGFydCArIFBBR0VTX1RPX0JZVEVTIChkZXNjLT5udW1fcGFn
ZXMpID4gMHgxMDAwMDAKQEAgLTIzNCw3ICsyMzUsNyBAQCBmaWx0ZXJfbWVtb3J5X21hcCAoZ3J1
Yl9lZmlfbWVtb3J5X2Rlc2NyaXB0b3JfdCAqbWVtb3J5X21hcCwKIAkgICAgICBkZXNjLT5waHlz
aWNhbF9zdGFydCA9IDB4MTAwMDAwOwogCSAgICB9CiAJICAKLSNpZiBHUlVCX1RBUkdFVF9TSVpF
T0ZfVk9JRF9QIDwgOAorI2lmIEdSVUJfVEFSR0VUX1NJWkVPRl9WT0lEX1AgPCA4IHx8IGRlZmlu
ZWQgKE1DTU9ERUxfU01BTEwpCiAJICBpZiAoQllURVNfVE9fUEFHRVMgKGZpbHRlcmVkX2Rlc2Mt
PnBoeXNpY2FsX3N0YXJ0KQogCSAgICAgICsgZmlsdGVyZWRfZGVzYy0+bnVtX3BhZ2VzCiAJICAg
ICAgPiBCWVRFU19UT19QQUdFUyAoMHgxMDAwMDAwMDBMTCkpCmRpZmYgLS1naXQgYS91dGlsL2kz
ODYvZWZpL2dydWItbWtpbWFnZS5jIGIvdXRpbC9pMzg2L2VmaS9ncnViLW1raW1hZ2UuYwppbmRl
eCBkYjg4YTBmLi45MGU2MWEyIDEwMDY0NAotLS0gYS91dGlsL2kzODYvZWZpL2dydWItbWtpbWFn
ZS5jCisrKyBiL3V0aWwvaTM4Ni9lZmkvZ3J1Yi1ta2ltYWdlLmMKQEAgLTM4Niw4ICszODYsOCBA
QCByZWxvY2F0ZV9hZGRyZXNzZXMgKEVsZl9FaGRyICplLCBFbGZfU2hkciAqc2VjdGlvbnMsCiAJ
ICAgIHN5bV9hZGRyID0gZ2V0X3N5bWJvbF9hZGRyZXNzIChlLCBzeW10YWJfc2VjdGlvbiwKIAkJ
CQkJICAgRUxGX1JfU1lNIChpbmZvKSk7CiAKLSAgICAgICAgICAgIHZhbHVlID0gKHMtPnNoX3R5
cGUgPT0gZ3J1Yl9jcHVfdG9fbGUzMiAoU0hUX1JFTEEpKSA/Ci0gICAgICAgICAgICAgICAoRWxm
X0FkZHIgKikgJnItPnJfYWRkZW5kIDogdGFyZ2V0OworICAgICAgICAgICAgdmFsdWUgPSAvKihz
LT5zaF90eXBlID09IGdydWJfY3B1X3RvX2xlMzIgKFNIVF9SRUxBKSkgPworCQkgICAgICAoRWxm
X0FkZHIgKikgJnItPnJfYWRkZW5kIDoqLyB0YXJnZXQ7CiAKICAgICAgICAgICAgIHN3aXRjaCAo
RUxGX1JfVFlQRSAoaW5mbykpCiAJICAgICAgewo=
--0015174c3d622821ff0469ad61c5--



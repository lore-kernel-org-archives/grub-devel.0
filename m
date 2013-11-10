Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfaPO-00066H-4l
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 14:10:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50846)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VfaPM-000666-1c
	for grub-devel@gnu.org; Sun, 10 Nov 2013 14:10:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VfaPL-0002BX-5a
	for grub-devel@gnu.org; Sun, 10 Nov 2013 14:10:51 -0500
Received: from mail-vb0-x22e.google.com ([2607:f8b0:400c:c02::22e]:48391)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VfaPK-0002BS-Ut
	for grub-devel@gnu.org; Sun, 10 Nov 2013 14:10:51 -0500
Received: by mail-vb0-f46.google.com with SMTP id 10so2643164vbe.5
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 11:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=yEz8OUqqIiojOGVD3wmFqLyIsJjzwj+mIBUyBDObiDU=;
	b=It+x9QFP5TGlJu7XkGOirmQADmemG2RrunBTCXtoiD66mEkpGdkL+uaV2C2hiznM1l
	HfP+KHKecaEMoO2Lnxd2Eu7+Q7OvxpHkaGiEjONF8uKAN07MJwEpK4p6ejPyNofbY12U
	gCvfDNfnxPR6txg+KQSEkyV/Id5PwpBvtmCmOrizn500RL2joQJmrVJ0IcZkcTyUpfP7
	9DEGOJsY3cA0DABsCdFYfqBvjLEoGUNv+Ac/iJfIxaH7gFuKP8owJGP4eu9XYRBXnt4U
	MFHfCx802vfJ68matl/WSKxu+tPGjSL0q3kTWb+H7F7CWtGVSW3+dxnttgoR06D23PES
	y3tw==
MIME-Version: 1.0
X-Received: by 10.52.233.2 with SMTP id ts2mr14405vdc.44.1384110650608; Sun,
	10 Nov 2013 11:10:50 -0800 (PST)
Received: by 10.220.214.73 with HTTP; Sun, 10 Nov 2013 11:10:50 -0800 (PST)
In-Reply-To: <CALUrRGd0FazN+a=q7eyk6-GcWuAAreyNfzE-nnkC5D-1M3UrNA@mail.gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<CALUrRGfOaz=kOjmshpWqr3PJwFcrB5aB37Ewa426RtbsgjrOgw@mail.gmail.com>
	<754db81ef5b348866aa9285809d3889d@mail.volny.cz>
	<51F2960A.6030805@volny.cz>
	<CALUrRGfQ4LEuSRGmotvT6odFwy7nh+WkDXjSDzFmPEtqJWjYJA@mail.gmail.com>
	<51F2AE5E.5070700@gmail.com>
	<CALUrRGchN_chd5L_A0BVHyZ7e3LJ0gv7tqry0q8yFeKffZVyDQ@mail.gmail.com>
	<51F522F1.1030507@volny.cz> <51F524DE.4040903@volny.cz>
	<CALUrRGeS7zMGhz6A_SRrv0YLo5gvwoaPZngoKGn69Puu5a6kbw@mail.gmail.com>
	<5238AD0C.60608@gmail.com>
	<CALUrRGeduz4CEZmCq-oQRVp=u+6uRNP2UqZOQuVjxLe0FKWG=A@mail.gmail.com>
	<CALUrRGeXHE7pCAtdEc0vR1KD0DLR2b_yfbKhFLF3DBuD4tRJ3g@mail.gmail.com>
	<526D5531.7030601@gmail.com>
	<CALUrRGcXHm+S9cFxGc+kUYYZaKEobJBWjCVAEB_S-KfntS6vLw@mail.gmail.com>
	<526D7190.2090305@volny.cz> <526D9702.4060403@gmail.com>
	<52700009.1020903@volny.cz> <52741C88.8090803@volny.cz>
	<5274243E.3080101@gmail.com>
	<CALUrRGeai5wPs2rJb_bA6DRCPxrkGuwmGzCDm7H19Z=nbTHuZA@mail.gmail.com>
	<5276F585.6020701@gmail.com>
	<CALUrRGd0FazN+a=q7eyk6-GcWuAAreyNfzE-nnkC5D-1M3UrNA@mail.gmail.com>
Date: Sun, 10 Nov 2013 13:10:50 -0600
Message-ID: <CALUrRGfy-dCSkQiPRom_uvD+b1i3ufhQL1W2eGsTQgMmV5VyVw@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=089e0111bbe4a8d4dc04ead75f97
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c02::22e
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
X-List-Received-Date: Sun, 10 Nov 2013 19:10:52 -0000

--089e0111bbe4a8d4dc04ead75f97
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11/10/13, Javier Vasquez <j.e.vasquez.v@gmail.com> wrote:
> On Sun, Nov 3, 2013 at 7:16 PM, Vladimir '=CF=86-coder/phcoder' Serbinenk=
o
>> When you do grub_dprintf change you have to do it like:
>>   if (!debug)
>> #ifdef GRUB_UTIL
>>      return;
>> #else
>>      debug=3D"all";
>> #endif
>
>
> I'll be sending the grub.cfg from the mini-pc later, but now I'm able
> to see very little output through the serial interface.  Attached goes
> this output.

Attached goes the grub.cfg used...

--=20
Javier.

--089e0111bbe4a8d4dc04ead75f97
Content-Type: application/octet-stream; name="grub.cfg"
Content-Disposition: attachment; filename="grub.cfg"
Content-Transfer-Encoding: base64
X-Attachment-Id: file0

IwojIERPIE5PVCBFRElUIFRISVMgRklMRQojCiMgSXQgaXMgYXV0b21hdGljYWxseSBnZW5lcmF0
ZWQgYnkgZ3J1Yi1ta2NvbmZpZyB1c2luZyB0ZW1wbGF0ZXMKIyBmcm9tIC9ldGMvZ3J1Yi5kIGFu
ZCBzZXR0aW5ncyBmcm9tIC9ldGMvZGVmYXVsdC9ncnViCiMKCiMjIyBCRUdJTiAvZXRjL2dydWIu
ZC8wMF9oZWFkZXIgIyMjCnNlcmlhbAp0ZXJtaW5hbF9vdXRwdXQgY29uc29sZSBzZXJpYWwKZGVi
dWc9YWxsCmluc21vZCBlaGNpCmluc21vZCBvaGNpCmluc21vZCB1c2Jfa2V5Ym9hcmQKbHMKaWYg
WyAtcyAkcHJlZml4L2dydWJlbnYgXTsgdGhlbgogIGxvYWRfZW52CmZpCmlmIFsgIiR7bmV4dF9l
bnRyeX0iIF0gOyB0aGVuCiAgIHNldCBkZWZhdWx0PSIke25leHRfZW50cnl9IgogICBzZXQgbmV4
dF9lbnRyeT0KICAgc2F2ZV9lbnYgbmV4dF9lbnRyeQogICBzZXQgYm9vdF9vbmNlPXRydWUKZWxz
ZQogICBzZXQgZGVmYXVsdD0iMCIKZmkKCmlmIFsgeCIke2ZlYXR1cmVfbWVudWVudHJ5X2lkfSIg
PSB4eSBdOyB0aGVuCiAgbWVudWVudHJ5X2lkX29wdGlvbj0iLS1pZCIKZWxzZQogIG1lbnVlbnRy
eV9pZF9vcHRpb249IiIKZmkKCmV4cG9ydCBtZW51ZW50cnlfaWRfb3B0aW9uCgppZiBbICIke3By
ZXZfc2F2ZWRfZW50cnl9IiBdOyB0aGVuCiAgc2V0IHNhdmVkX2VudHJ5PSIke3ByZXZfc2F2ZWRf
ZW50cnl9IgogIHNhdmVfZW52IHNhdmVkX2VudHJ5CiAgc2V0IHByZXZfc2F2ZWRfZW50cnk9CiAg
c2F2ZV9lbnYgcHJldl9zYXZlZF9lbnRyeQogIHNldCBib290X29uY2U9dHJ1ZQpmaQoKZnVuY3Rp
b24gc2F2ZWRlZmF1bHQgewogIGlmIFsgLXogIiR7Ym9vdF9vbmNlfSIgXTsgdGhlbgogICAgc2F2
ZWRfZW50cnk9IiR7Y2hvc2VufSIKICAgIHNhdmVfZW52IHNhdmVkX2VudHJ5CiAgZmkKfQoKZnVu
Y3Rpb24gbG9hZF92aWRlbyB7CiAgaWYgWyB4JGZlYXR1cmVfYWxsX3ZpZGVvX21vZHVsZSA9IHh5
IF07IHRoZW4KICAgIGluc21vZCBhbGxfdmlkZW8KICBlbHNlCiAgICBpbnNtb2QgZWZpX2dvcAog
ICAgaW5zbW9kIGVmaV91Z2EKICAgIGluc21vZCBpZWVlMTI3NV9mYgogICAgaW5zbW9kIHZiZQog
ICAgaW5zbW9kIHZnYQogICAgaW5zbW9kIHZpZGVvX2JvY2hzCiAgICBpbnNtb2QgdmlkZW9fY2ly
cnVzCiAgZmkKfQoKI3Rlcm1pbmFsX291dHB1dCBjb25zb2xlCnNldCB0aW1lb3V0PTUKIyMjIEVO
RCAvZXRjL2dydWIuZC8wMF9oZWFkZXIgIyMjCgojIyMgQkVHSU4gL2V0Yy9ncnViLmQvMTBfbGlu
dXggIyMjCm1lbnVlbnRyeSAnRGViaWFuIEdOVS9MaW51eCcgLS1jbGFzcyBkZWJpYW4gLS1jbGFz
cyBnbnUtbGludXggLS1jbGFzcyBnbnUgLS1jbGFzcyBvcyAkbWVudWVudHJ5X2lkX29wdGlvbiAn
Z251bGludXgtc2ltcGxlLThjZjk2OTUxLThkYTctNDQxOS1hMDdmLWNiMGFmYzNmNmNkZCcgewoJ
bG9hZF92aWRlbwoJaW5zbW9kIGd6aW8KCWluc21vZCBwYXJ0X21zZG9zIAoJaW5zbW9kIGV4dDIK
CXNldCByb290PSdoZDAsbXNkb3MxJwoJaWYgWyB4JGZlYXR1cmVfcGxhdGZvcm1fc2VhcmNoX2hp
bnQgPSB4eSBdOyB0aGVuCgkgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9v
dCAtLWhpbnQtYmlvcz1oZDAsbXNkb3MxIC0taGludC1lZmk9aGQwLG1zZG9zMSAtLWhpbnQtYmFy
ZW1ldGFsPWFoY2kwLG1zZG9zMSAgYzI0Yjk2OTAtMzE3ZC00OWIyLTlmZTktNWRkYmQ5Y2FmZTVk
CgllbHNlCgkgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCBjMjRiOTY5
MC0zMTdkLTQ5YjItOWZlOS01ZGRiZDljYWZlNWQKCWZpCgllY2hvCSdMb2FkaW5nIExpbnV4IDMu
MTEtMS1sb29uZ3Nvbi0yZiAuLi4nCglsaW51eAkvdm1saW51eC0zLjExLTEtbG9vbmdzb24tMmYg
cm9vdD0vZGV2L3NkYTYgcm8gY29uc29sZT10dHkgbWFjaHR5cGU9bGVtb3RlLWZ1bG9vbmctMmYt
Ym94IHZpZGVvPXNpc2ZiOjEyODB4MTAyNC0yNEA2MCByZXN1bWU9L2Rldi9zZGE1CgllY2hvCSdM
b2FkaW5nIGluaXRpYWwgcmFtZGlzayAuLi4nCglpbml0cmQJL2luaXRyZC5pbWctMy4xMS0xLWxv
b25nc29uLTJmCn0Kc3VibWVudSAnQWR2YW5jZWQgb3B0aW9ucyBmb3IgRGViaWFuIEdOVS9MaW51
eCcgJG1lbnVlbnRyeV9pZF9vcHRpb24gJ2dudWxpbnV4LWFkdmFuY2VkLThjZjk2OTUxLThkYTct
NDQxOS1hMDdmLWNiMGFmYzNmNmNkZCcgewoJbWVudWVudHJ5ICdEZWJpYW4gR05VL0xpbnV4LCB3
aXRoIExpbnV4IDMuMTEtMS1sb29uZ3Nvbi0yZicgLS1jbGFzcyBkZWJpYW4gLS1jbGFzcyBnbnUt
bGludXggLS1jbGFzcyBnbnUgLS1jbGFzcyBvcyAkbWVudWVudHJ5X2lkX29wdGlvbiAnZ251bGlu
dXgtMy4xMS0xLWxvb25nc29uLTJmLWFkdmFuY2VkLThjZjk2OTUxLThkYTctNDQxOS1hMDdmLWNi
MGFmYzNmNmNkZCcgewoJCWxvYWRfdmlkZW8KCQlpbnNtb2QgZ3ppbwoJCWluc21vZCBwYXJ0X21z
ZG9zIAoJCWluc21vZCBleHQyCgkJc2V0IHJvb3Q9J2hkMCxtc2RvczEnCgkJaWYgWyB4JGZlYXR1
cmVfcGxhdGZvcm1fc2VhcmNoX2hpbnQgPSB4eSBdOyB0aGVuCgkJICBzZWFyY2ggLS1uby1mbG9w
cHkgLS1mcy11dWlkIC0tc2V0PXJvb3QgLS1oaW50LWJpb3M9aGQwLG1zZG9zMSAtLWhpbnQtZWZp
PWhkMCxtc2RvczEgLS1oaW50LWJhcmVtZXRhbD1haGNpMCxtc2RvczEgIGMyNGI5NjkwLTMxN2Qt
NDliMi05ZmU5LTVkZGJkOWNhZmU1ZAoJCWVsc2UKCQkgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZz
LXV1aWQgLS1zZXQ9cm9vdCBjMjRiOTY5MC0zMTdkLTQ5YjItOWZlOS01ZGRiZDljYWZlNWQKCQlm
aQoJCWVjaG8JJ0xvYWRpbmcgTGludXggMy4xMS0xLWxvb25nc29uLTJmIC4uLicKCQlsaW51eAkv
dm1saW51eC0zLjExLTEtbG9vbmdzb24tMmYgcm9vdD0vZGV2L3NkYTYgcm8gY29uc29sZT10dHkg
bWFjaHR5cGU9bGVtb3RlLWZ1bG9vbmctMmYtYm94IHZpZGVvPXNpc2ZiOjEyODB4MTAyNC0yNEA2
MCByZXN1bWU9L2Rldi9zZGE1CgkJZWNobwknTG9hZGluZyBpbml0aWFsIHJhbWRpc2sgLi4uJwoJ
CWluaXRyZAkvaW5pdHJkLmltZy0zLjExLTEtbG9vbmdzb24tMmYKCX0KCW1lbnVlbnRyeSAnRGVi
aWFuIEdOVS9MaW51eCwgd2l0aCBMaW51eCAzLjExLTEtbG9vbmdzb24tMmYgKHJlY292ZXJ5IG1v
ZGUpJyAtLWNsYXNzIGRlYmlhbiAtLWNsYXNzIGdudS1saW51eCAtLWNsYXNzIGdudSAtLWNsYXNz
IG9zICRtZW51ZW50cnlfaWRfb3B0aW9uICdnbnVsaW51eC0zLjExLTEtbG9vbmdzb24tMmYtcmVj
b3ZlcnktOGNmOTY5NTEtOGRhNy00NDE5LWEwN2YtY2IwYWZjM2Y2Y2RkJyB7CgkJbG9hZF92aWRl
bwoJCWluc21vZCBnemlvCgkJaW5zbW9kIHBhcnRfbXNkb3MgCgkJaW5zbW9kIGV4dDIKCQlzZXQg
cm9vdD0naGQwLG1zZG9zMScKCQlpZiBbIHgkZmVhdHVyZV9wbGF0Zm9ybV9zZWFyY2hfaGludCA9
IHh5IF07IHRoZW4KCQkgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAt
LWhpbnQtYmlvcz1oZDAsbXNkb3MxIC0taGludC1lZmk9aGQwLG1zZG9zMSAtLWhpbnQtYmFyZW1l
dGFsPWFoY2kwLG1zZG9zMSAgYzI0Yjk2OTAtMzE3ZC00OWIyLTlmZTktNWRkYmQ5Y2FmZTVkCgkJ
ZWxzZQoJCSAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVpZCAtLXNldD1yb290IGMyNGI5Njkw
LTMxN2QtNDliMi05ZmU5LTVkZGJkOWNhZmU1ZAoJCWZpCgkJZWNobwknTG9hZGluZyBMaW51eCAz
LjExLTEtbG9vbmdzb24tMmYgLi4uJwoJCWxpbnV4CS92bWxpbnV4LTMuMTEtMS1sb29uZ3Nvbi0y
ZiByb290PS9kZXYvc2RhNiBybyBzaW5nbGUgY29uc29sZT10dHkgbWFjaHR5cGU9bGVtb3RlLWZ1
bG9vbmctMmYtYm94IHZpZGVvPXNpc2ZiOjEyODB4MTAyNC0yNEA2MAoJCWVjaG8JJ0xvYWRpbmcg
aW5pdGlhbCByYW1kaXNrIC4uLicKCQlpbml0cmQJL2luaXRyZC5pbWctMy4xMS0xLWxvb25nc29u
LTJmCgl9Cn0KCiMjIyBFTkQgL2V0Yy9ncnViLmQvMTBfbGludXggIyMjCgojIyMgQkVHSU4gL2V0
Yy9ncnViLmQvMjBfbGludXhfeGVuICMjIwojIyMgRU5EIC9ldGMvZ3J1Yi5kLzIwX2xpbnV4X3hl
biAjIyMKCiMjIyBCRUdJTiAvZXRjL2dydWIuZC8zMF9vcy1wcm9iZXIgIyMjCiMjIyBFTkQgL2V0
Yy9ncnViLmQvMzBfb3MtcHJvYmVyICMjIwoKIyMjIEJFR0lOIC9ldGMvZ3J1Yi5kLzQwX2N1c3Rv
bSAjIyMKIyBUaGlzIGZpbGUgcHJvdmlkZXMgYW4gZWFzeSB3YXkgdG8gYWRkIGN1c3RvbSBtZW51
IGVudHJpZXMuICBTaW1wbHkgdHlwZSB0aGUKIyBtZW51IGVudHJpZXMgeW91IHdhbnQgdG8gYWRk
IGFmdGVyIHRoaXMgY29tbWVudC4gIEJlIGNhcmVmdWwgbm90IHRvIGNoYW5nZQojIHRoZSAnZXhl
YyB0YWlsJyBsaW5lIGFib3ZlLgojIyMgRU5EIC9ldGMvZ3J1Yi5kLzQwX2N1c3RvbSAjIyMKCiMj
IyBCRUdJTiAvZXRjL2dydWIuZC80MV9jdXN0b20gIyMjCmlmIFsgLWYgICR7Y29uZmlnX2RpcmVj
dG9yeX0vY3VzdG9tLmNmZyBdOyB0aGVuCiAgc291cmNlICR7Y29uZmlnX2RpcmVjdG9yeX0vY3Vz
dG9tLmNmZwplbGlmIFsgLXogIiR7Y29uZmlnX2RpcmVjdG9yeX0iIC1hIC1mICAkcHJlZml4L2N1
c3RvbS5jZmcgXTsgdGhlbgogIHNvdXJjZSAkcHJlZml4L2N1c3RvbS5jZmc7CmZpCiMjIyBFTkQg
L2V0Yy9ncnViLmQvNDFfY3VzdG9tICMjIwo=
--089e0111bbe4a8d4dc04ead75f97--


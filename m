Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1Mbo-0005qk-Hn
	for mharc-grub-devel@gnu.org; Sat, 25 Feb 2012 13:44:40 -0500
Received: from eggs.gnu.org ([208.118.235.92]:33797)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1Mbg-0005pK-Uq
	for grub-devel@gnu.org; Sat, 25 Feb 2012 13:44:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1Mba-0006wk-G6
	for grub-devel@gnu.org; Sat, 25 Feb 2012 13:44:32 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:50819)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1Mba-0006wg-7P
	for grub-devel@gnu.org; Sat, 25 Feb 2012 13:44:26 -0500
Received: from mail-pw0-f41.google.com (mail-pw0-f41.google.com
	[209.85.160.41])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id ECD9A1B4008
	for <grub-devel@gnu.org>; Sat, 25 Feb 2012 18:44:24 +0000 (UTC)
Received: by pbcun15 with SMTP id un15so224552pbc.0
	for <grub-devel@gnu.org>; Sat, 25 Feb 2012 10:44:23 -0800 (PST)
Received-SPF: pass (google.com: domain of floppym@gentoo.org designates
	10.68.208.228 as permitted sender) client-ip=10.68.208.228; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of floppym@gentoo.org
	designates 10.68.208.228 as permitted sender)
	smtp.mail=floppym@gentoo.org
Received: from mr.google.com ([10.68.208.228])
	by 10.68.208.228 with SMTP id mh4mr22133123pbc.13.1330195463690
	(num_hops = 1); Sat, 25 Feb 2012 10:44:23 -0800 (PST)
MIME-Version: 1.0
Received: by 10.68.208.228 with SMTP id mh4mr18524656pbc.13.1330195463677;
	Sat, 25 Feb 2012 10:44:23 -0800 (PST)
Received: by 10.68.46.135 with HTTP; Sat, 25 Feb 2012 10:44:23 -0800 (PST)
In-Reply-To: <4F43ED9C.9070700@gmail.com>
References: <CAJ0EP411inWBu2Hf54O=pN81SYQW2EX09e1XgM9OjEQhyER7Jg@mail.gmail.com>
	<4F43ED9C.9070700@gmail.com>
Date: Sat, 25 Feb 2012 13:44:23 -0500
Message-ID: <CAJ0EP42eE+JqKou9ZpxoeCZERgiYobnF7aGa5oLUUHbHyVGiOg@mail.gmail.com>
Subject: Re: disable-libzfs configure flag (Re: Freeze on 27 February)
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=14dae9c09d141828a304b9ce442a
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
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
X-List-Received-Date: Sat, 25 Feb 2012 18:44:38 -0000

--14dae9c09d141828a304b9ce442a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

2012/2/21 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 21.02.2012 20:04, Mike Gilbert wrote:
>>
>> 2012/2/21 Vladimir '=CF=86-coder/phcoder' Serbinenko<phcoder@gmail.com>:
>>>
>>> Hello, it's to announce that from 27th of February the GRUB will be
>>> frozen
>>> for 2.00 release. From that date on, no new features will be committed
>>> only
>>> bugfixes.
>>> If you have a patch which you think should be included in 2.00 you can
>>> ping
>>> me about it but I might answer that it's postponed after 2.00
>>
>> It would be really great if you would reconsider the --disable-libzfs
>> flag that was proposed a few weeks ago.
>
> It was on my todo list to comment on it.
> The main problem is that it's not in line with other configure options: i=
t
> has to be enable/disable and show the result in the status message (see e=
.g.
> SDL support)
>

I have attached a new patch for review. Thanks in advance.

--14dae9c09d141828a304b9ce442a
Content-Type: text/x-patch; charset=US-ASCII; name="libzfs-configure.patch"
Content-Disposition: attachment; filename="libzfs-configure.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gz2zyvws0

IyBCYXphYXIgbWVyZ2UgZGlyZWN0aXZlIGZvcm1hdCAyIChCYXphYXIgMC45MCkKIyByZXZpc2lv
bl9pZDogZmxvcHB5bUBnZW50b28ub3JnLTIwMTIwMjI1MTgzNjUzLWh0Mmhmc3I4bHB6Y3FhMXgK
IyB0YXJnZXRfYnJhbmNoOiBmaWxlOi8vL2hvbWUvZmxvcHB5bS9zcmMvZ3J1Yi90cnVuay8KIyB0
ZXN0YW1lbnRfc2hhMTogMTA3NGRlZjM3NDM4NTZjMzgzYmJiZGMzMzM5NmI4ZjM3MDFhNTg3Ywoj
IHRpbWVzdGFtcDogMjAxMi0wMi0yNSAxMzozODo1NSAtMDUwMAojIGJhc2VfcmV2aXNpb25faWQ6
IHBoY29kZXJAZ21haWwuY29tLTIwMTIwMjI1MDAxNTI5LWh1cG8xOHNobXRhMTR2MWIKIyAKIyBC
ZWdpbiBwYXRjaAo9PT0gbW9kaWZpZWQgZmlsZSAnQ2hhbmdlTG9nJwotLS0gQ2hhbmdlTG9nCTIw
MTItMDItMjUgMDA6MTU6MjkgKzAwMDAKKysrIENoYW5nZUxvZwkyMDEyLTAyLTI1IDE4OjM2OjUz
ICswMDAwCkBAIC0xLDMgKzEsOSBAQAorMjAxMi0wMi0yNSAgTWlrZSBHaWxiZXJ0ICA8ZmxvcHB5
bUBnZW50b28ub3JnPgorCisJQWRkIGNvbmZpZ3VyZSBmbGFnIHRvIGNvbnRyb2wgbGliemZzIGlu
dGVncmF0aW9uLgorCisJKiBjb25maWd1cmUuYWM6IEFkZCBBQ19BUkdfRU5BQkxFKGxpYnpmcyAu
Li4pIGFuZCBhc3NvY2lhdGVkIGxvZ2ljLgorCiAyMDEyLTAyLTI1ICBWbGFkaW1pciBTZXJiaW5l
bmtvICA8cGhjb2RlckBnbWFpbC5jb20+CiAKIAlDb252ZXJ0IGdydWItZW11IHRvIGFyZ3AuCgo9
PT0gbW9kaWZpZWQgZmlsZSAnY29uZmlndXJlLmFjJwotLS0gY29uZmlndXJlLmFjCTIwMTItMDIt
MjQgMTE6MzA6MzIgKzAwMDAKKysrIGNvbmZpZ3VyZS5hYwkyMDEyLTAyLTI1IDE4OjM2OjUzICsw
MDAwCkBAIC0zMDIsNyArMzAyLDcgQEAKIAogIyBDaGVjayBmb3IgZnVuY3Rpb25zIGFuZCBoZWFk
ZXJzLgogQUNfQ0hFQ0tfRlVOQ1MocG9zaXhfbWVtYWxpZ24gbWVtYWxpZ24gYXNwcmludGYgdmFz
cHJpbnRmIGdldGV4dG1udGVudCkKLUFDX0NIRUNLX0hFQURFUlMobGliemZzLmggbGlibnZwYWly
Lmggc3lzL3BhcmFtLmggc3lzL21vdW50Lmggc3lzL21udHRhYi5oIHN5cy9ta2Rldi5oIGxpbWl0
cy5oKQorQUNfQ0hFQ0tfSEVBREVSUyhzeXMvcGFyYW0uaCBzeXMvbW91bnQuaCBzeXMvbW50dGFi
Lmggc3lzL21rZGV2LmggbGltaXRzLmgpCiAKIEFDX0NIRUNLX01FTUJFUlMoW3N0cnVjdCBzdGF0
ZnMuZl9mc3R5cGVuYW1lXSwsLFskYWNfaW5jbHVkZXNfZGVmYXVsdAogI2luY2x1ZGUgPHN5cy9w
YXJhbS5oPgpAQCAtMTAwNiwxNiArMTAwNiw0MSBAQAogICAgICAgICAgICAgICAgICAgICAgICAg
W0RlZmluZSB0byAxIGlmIHlvdSBoYXZlIHRoZSBMWk1BIGxpYnJhcnkuXSldLCkKIEFDX1NVQlNU
KFtMSUJMWk1BXSkKIAotQUNfQ0hFQ0tfTElCKFt6ZnNdLCBbbGliemZzX2luaXRdLAotICAgICAg
ICAgICAgIFtMSUJaRlM9Ii1semZzIgotICAgICAgICAgICAgICBBQ19ERUZJTkUoW0hBVkVfTElC
WkZTXSwgWzFdLAotICAgICAgICAgICAgICAgICAgICAgICAgW0RlZmluZSB0byAxIGlmIHlvdSBo
YXZlIHRoZSBaRlMgbGlicmFyeS5dKV0sKQorQUNfQVJHX0VOQUJMRShbbGliemZzXSwKKyAgICAg
ICAgICAgICAgW0FTX0hFTFBfU1RSSU5HKFstLWVuYWJsZS1saWJ6ZnNdLAorICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgW2VuYWJsZSBsaWJ6ZnMgaW50ZWdyYXRpb24gKGRlZmF1bHQ9Z3Vl
c3NlZCldKV0pCitpZiB0ZXN0IHgiJGVuYWJsZV9saWJ6ZnMiID0geG5vIDsgdGhlbgorICBsaWJ6
ZnNfZXhjdXNlPSJleHBsaWNpdGx5IGRpc2FibGVkIgorZmkKKworaWYgdGVzdCB4IiRsaWJ6ZnNf
ZXhjdXNlIiA9IHggOyB0aGVuCisgICMgT25seSBjaGVjayBmb3Igc3lzdGVtIGhlYWRlcnMgaWYg
bGliemZzIHN1cHBvcnQgaGFzIG5vdCBiZWVuIGRpc2FibGVkLgorICBBQ19DSEVDS19IRUFERVJT
KGxpYnpmcy5oIGxpYm52cGFpci5oKQorZmkKKworaWYgdGVzdCB4IiRsaWJ6ZnNfZXhjdXNlIiA9
IHggOyB0aGVuCisgIEFDX0NIRUNLX0xJQihbemZzXSwgW2xpYnpmc19pbml0XSwKKyAgICAgICAg
ICAgICAgIFtdLAorICAgICAgICAgICAgICAgW2xpYnpmc19leGN1c2U9Im5lZWQgemZzIGxpYnJh
cnkiXSkKK2ZpCisKK2lmIHRlc3QgeCIkbGliemZzX2V4Y3VzZSIgPSB4IDsgdGhlbgorICBBQ19D
SEVDS19MSUIoW252cGFpcl0sIFtudmxpc3RfcHJpbnRdLAorICAgICAgICAgICAgICAgW10sCisg
ICAgICAgICAgICAgICBbbGliemZzX2V4Y3VzZT0ibmVlZCBudnBhaXIgbGlicmFyeSJdKQorZmkK
KworaWYgdGVzdCB4IiRsaWJ6ZnNfZXhjdXNlIiA9IHggOyB0aGVuCisgICMgV2UgbmVlZCBib3Ro
IGxpYnpmcyBhbmQgbGlibnZwYWlyIGZvciBhIHN1Y2Nlc3NmdWwgYnVpbGQuCisgIExJQlpGUz0i
LWx6ZnMiCisgIEFDX0RFRklORShbSEFWRV9MSUJaRlNdLCBbMV0sCisgICAgICAgICAgICBbRGVm
aW5lIHRvIDEgaWYgeW91IGhhdmUgdGhlIFpGUyBsaWJyYXJ5Ll0pCisgIExJQk5WUEFJUj0iLWxu
dnBhaXIiCisgIEFDX0RFRklORShbSEFWRV9MSUJOVlBBSVJdLCBbMV0sCisgICAgICAgICAgICBb
RGVmaW5lIHRvIDEgaWYgeW91IGhhdmUgdGhlIE5WUEFJUiBsaWJyYXJ5Ll0pCitmaQorCiBBQ19T
VUJTVChbTElCWkZTXSkKLQotQUNfQ0hFQ0tfTElCKFtudnBhaXJdLCBbbnZsaXN0X3ByaW50XSwK
LSAgICAgICAgICAgICBbTElCTlZQQUlSPSItbG52cGFpciIKLSAgICAgICAgICAgICAgQUNfREVG
SU5FKFtIQVZFX0xJQk5WUEFJUl0sIFsxXSwKLSAgICAgICAgICAgICAgICAgICAgICAgIFtEZWZp
bmUgdG8gMSBpZiB5b3UgaGF2ZSB0aGUgTlZQQUlSIGxpYnJhcnkuXSldLCkKIEFDX1NVQlNUKFtM
SUJOVlBBSVJdKQogCiBMSUJTPSIiCkBAIC0xMTY5LDUgKzExOTQsMTAgQEAKIGVsc2UKIGVjaG8g
c3RhcmZpZWxkIHRoZW1lOiBObyAiKCRzdGFyZmllbGRfZXhjdXNlKSIKIGZpCitpZiBbIHgiJGxp
Ynpmc19leGN1c2UiID0geCBdOyB0aGVuCitlY2hvIFdpdGggbGliemZzIHN1cHBvcnQ6IFllcwor
ZWxzZQorZWNobyBXaXRoIGxpYnpmcyBzdXBwb3J0OiBObyAiKCRsaWJ6ZnNfZXhjdXNlKSIKK2Zp
CiBlY2hvICIqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqIgogXQoKIyBCZWdpbiBidW5kbGUKSXlCQ1lYcGhZWElnY21WMmFYTnBiMjRnWW5WdVpH
eGxJSFkwQ2lNS1FscG9PVEZCV1NaVFdTUkhCWndBQXJ0L2dBQjRBQkJjZC8vLwpmKy9kdXIvdi8z
QmdCcDhDZ0FLSkFpQUFFSklwTkorcWJLZW9QUkJtVWFhYWFOTkRKb0FhQUdnQUhHVEpvWWpFMFlC
R0FtRUFZQ2FhCk5NalFESEdUSm9ZakUwWUJHQW1FQVlDYWFOTWpRREhHVEpvWWpFMFlCR0FtRUFZ
Q2FhTk1qUURIR1RKb1lqRTBZQkdBbUVBWUNhYU4KTWpRRENTUUNBbVRRR2swQ1lwdEJUMG5zcWJS
Tm9qOU5KUFRKNmoxSkVlczJXZzVXOE9TRUdlN1EzL3VIOURiYVREZnNBK2hheGtXdgpmVm11UnFj
azIwNGhGa0hoVlgvRkxSbHpsMkZWOXc3bm00SlRkcDBJU2NJOG1TbTJ1Qm94MEdnK1ZiQ1ptYU9z
TlZzYVZqaUhvZEIyCkxPWjZ2cGd4R0VJdTJoVm9zdkY0ajBabTRjbWR6RXh6L253Q3Z5M20yd3Vi
NitianNMaCsrNEsvc1FxL284cmR4YTVONVZQOFBDRnUKQnFlYldxTnhLcDljRWZhQ2tvVVJFSm4z
aVk4anVScFI5WFRMYXJONytYcXNSSDBGdlgreFBtTDlSeFdNOUoyVkF5Q0lyaXh0MlpGMQpFWTVT
V2ZpK3lkc1JZZlU0eHdMazMrM1VianFRd0VOWWZEM0FlOFBWNkhobzNHbWxVeTNFYlNHdzQyVUxF
ZGlPanovbkRWRHI5b2kwCjZURzIwbUduWE1GbzlidVB2Q01neWFUQ1RRZURwNzRvWGU4a1JKUEhB
emc3QWhBSHRMMU1lWVdwVlNjdUxkektnWm5IMTlHSWFKeGwKQ3NneUZQVTdtcGhEU1VDVnYzWHNv
SCtBdDg3OUVBeHJDVmJ1bmJ0QXQ1ZFhLRlZsVGI3Qngxak85QWI4TG9nWlY3cVhOYnNmaUVQdwpj
aE9FdHcwa0xnRnVOYzNBbldHWVJDbzFWbzRIRTZnbVBhQjFBWFk2TExtQWtpQTF5YklsTEtGOHJq
QU5BRFJUaXpoYTh1MEVqdWplClBDcHhaWTZHUTZQRGlpSnJWcHVLb2R6QlpWV01HV0JSNEdFeGJ3
Sk5nV01GeHNJbE5rN2htWjBHcmZqVUJ6NVBaK1dnTmN0WVJWdU8KUVhiTjR4ek9MYlF4MTdPZ0xO
ZHpNNG1NQnZIRzBjOStMck5wcTFYRXlXbzA1Z1BDOE5lTDNodG5FSVREVWJJd3JvYjM0U1EyQkxT
UgpxT0JWUzFXUzJ2TThHbFc1UGc4SW9kSnBLaUpSYmFqdDRqaG1GM2V5YWNsRzBVek51RHVWTUZy
SVBnRVdrZXltbVRNR0UrRityZXlrClpqUG9ZVk16Smo1cDRWMUF3UFFZUEhGWmFmVldsYkJ0UG9P
b25Ia1dCNXFxYXdMQ2g5UWEwWDJKWHFJZXBTS016V2FIK3g2MHA4aHEKaitSMkN1a2Y4TGsxcFdR
dnJHZzBxelVjN3pTcmtYamZxeHR5a1I2bnM3a1k1ekVoNUY0N2Rzb0hyNkwzSktVSGl2b3FzV1F1
d1FTRgpzdnhPS0ovSndrY0hEazBJaHVzRGxNUmpQNkdMbm1XY1dVZktHQklZL0lsdVIvbEUwZjlm
V1dPTlN5WDZ6QWdENEZDZzBGZEU2NmZpCmZpRHYwM3UvUTIvR1p3RFJxTTZJeElkL2k4SHNrajJJ
STZXSGpyemZhT0dJbWVPSkk4R2tPbm5YOGZWZkNoNGtuWE8zbzVrWlVLcTIKY0hPQnkvTkJrWGx6
aG5NbHUyZEdySGlhYUJJUEEzRDdEd3ltaXVvMjk0UE9KOTkrYUcrVnByVzB0bGxJNEdzNmh2UDlq
V1RGQ0tHUApIYm1ZRGpoc09uaWVrc1Q2TjJzNnV3WkRZSFVjaSs3b0lUdXJIRUpHb055RmRiTTdT
UFQ0RXFxMk03UGJOK1hKeVdFb3FuTGwrclNnCklvVGhvV3F6bzAybkxuOWMxOStqTlJGQ1JIZWd3
Um9qZ2d0MjZnWVNiaUxiU2wwcGlzdVIzVktxUmJLWDRPWHlBeGhKMHh3MVRNakMKS2dRcmdIRitC
NjFtSWRSa01lWWlBeUxsM2gvR0tYZG1tRnpGd3Z6Y1lyMElrWVBnUEY3d0pnODlJTHN6Rm1saFEx
elBjaEwwajNiSworeERUcXZaREhRclV2N00wZkU3WUNvVzA3a1FLN2I0cnY2TnNxOWpEQmVqQTJJ
dnk3elo3Q2hGNW8yQTZQRTBvMTlBOUdZVm9yY0d3CmdqdEdCbHRGdEdTcmQ3ci9jS0wxek8xYk4y
Tkx5UmVJOW9INEJDV083T3FPdEZ2d0VkQ00wODQ3bG42cU1SaXUwR3JGR2JuSk1zaVMKSUpPOVpF
QjhGYzd4LzFQS3BvdUdUSVRVSEJjOVo4czlibjd2SFliY2h4YUk1QTV6b1J1K2x3T0hpMEFlNXlD
b1JBaUl1SG85Z2h5KwpBV0JCWDQzOHBxTlhTamw1WGpCM1JVM280Y0F1QmdnSTdJd0VhUVhjR3NE
V0U5cHp1Y2NxNEFNaHowUTFDNlZlazlLN3J5VXhGV0dGCjBGdVVJUEMrU2NtWXJHWVoyYW93UVlW
TndPUW5ZRko1YUVEOURNdW04NndvaHhVSGJNc0E1TFZlTWlqWDJvMGd6TDB0ak50TFdJck8Ka0I1
SEtGckVzdzRCaTk4eUtmQ3hCVGNGdFpBQ2o3THg2akVLeEZhR0UrVGtPL0toc2xxc3oxbHZDbVFV
Q2FVRUd6aUV5OVpRUTRYZQphVU1NSms5QnVjOTR0WnFXWU1HN2tFU05DTUxvQWJWcUZKbFdZTHpD
SmY4WGNrVTRVSkFrUndXYwo=
--14dae9c09d141828a304b9ce442a--


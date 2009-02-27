Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ld2Cf-00014P-Bb
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2009 07:52:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ld2Cd-00012D-As
	for grub-devel@gnu.org; Fri, 27 Feb 2009 07:52:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ld2Cb-00011f-UN
	for grub-devel@gnu.org; Fri, 27 Feb 2009 07:52:30 -0500
Received: from [199.232.76.173] (port=48428 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ld2Cb-00011O-2c
	for grub-devel@gnu.org; Fri, 27 Feb 2009 07:52:29 -0500
Received: from mail-gx0-f160.google.com ([209.85.217.160]:64181)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ld2Ca-00058s-Im
	for grub-devel@gnu.org; Fri, 27 Feb 2009 07:52:28 -0500
Received: by gxk4 with SMTP id 4so2548551gxk.18
	for <grub-devel@gnu.org>; Fri, 27 Feb 2009 04:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=OZEs0WPEMWRq2NLnBdwTRmV/Bis6aDFfmYlZvXsRC1U=;
	b=NqZkc8jIj3Nmvxw+CGv6MbLPvirM9XoSDAHS9Gw5cmygN1g0pm+yMtbLKQDD4Yn75v
	tUT6Tvas+w9OVnqF8h5kCmh4jWFAVTaIWrgznXBvGxbQDAYwOpVn0Xv69B7m4MOxrYRL
	41JXv4Pms+98dWlSQPm1I9oGLbq7QMosc0T1Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=Q+AC4d5aS8jKBKTuhrpTMFRT26syJitM2iu2F1t3LQRrfjiI0OSCyXvFbKBNPi8Rs1
	PwcouFBfFwysn9z//vHK1beO/yD3qWiTmL41Y6tP8XNsYjjroYTXmxhM/Rm7vwR9JlA1
	TuC3ZZyuqQ29JHureir+SOsCcu33vpT9zRnb4=
MIME-Version: 1.0
Received: by 10.110.43.16 with SMTP id q16mr3633029tiq.7.1235739145329; Fri, 
	27 Feb 2009 04:52:25 -0800 (PST)
Date: Fri, 27 Feb 2009 20:52:25 +0800
Message-ID: <ca0f59980902270452h5cc66b58nae0b7f26c359c1ac@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001485f07c62cadd090463e5f039
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Emulate the bios area in efi linux loader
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
X-List-Received-Date: Fri, 27 Feb 2009 12:52:31 -0000

--001485f07c62cadd090463e5f039
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

Linux needs to locate important data structure such as ACPI. In normal
EFI booting, these information can be retrieved from efi system table,
However, in case of cross booting, for example, booting 32-bit kernel
from 64-bit firmware, or vice verse, the efi information is not
usable, which leads to dead keyboard and the hda timeout problem.

Moreover, in kernel 2.6.27 and above, linux only map RAM, and efi
runtime area need to be mapped with efi_ioremap. However, efi_ioremap
only reserve MAX_EFI_IO_PAGES (100) pages for efi, which is not enough
for apple 64-bit firmware (about 17m). Until this is fixed, we need to
pass "noefi" option to avoid hanging at startup. But this would lead
to similar problem as cross booting.

This patch copy the ACPI information to conventional memory and
emulated the extended bios data area. With this, linux can find
information about ACPI even if efi information is not available, thus
resolving the above problem.

2009-02-27  Bean  <bean123ch@gmail.com>

	* include/grub/efi/api.h (GRUB_EFI_MPS_TABALE_GUID): New constant.
	(GRUB_EFI_ACPI_TABLE_GUID): Likewise.
	(GRUB_EFI_ACPI_20_TABLE_GUID): Likewise.
	(GRUB_EFI_SMBIOS_TABLE_GUID): Likewise.

	* loader/i386/efi/linux.c (acpi2_guid): New variable.
	(EBDA_SEG_ADDR): New constant.
	(LOW_MEM_ADDR): Likewise.
	(FAKE_EBDA_SEG): Likewise.
	(fake_bios_data): New function.
	(grub_linux_boot): Call fake_bios_data.

-- 
Bean

--001485f07c62cadd090463e5f039
Content-Type: application/octet-stream; name="efi_2.diff"
Content-Disposition: attachment; filename="efi_2.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_frov62yp0

ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmggYi9pbmNsdWRlL2dydWIvZWZpL2Fw
aS5oCmluZGV4IDUwNTU2YmYuLjFhNTY1NTQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkv
YXBpLmgKKysrIGIvaW5jbHVkZS9ncnViL2VmaS9hcGkuaApAQCAtODgsNiArODgsMjYgQEAKICAg
ICB7IDB4OGUsIDB4MzksIDB4MDAsIDB4YTAsIDB4YzksIDB4NjksIDB4NzIsIDB4M2IgfSBcCiAg
IH0KIAorI2RlZmluZSBHUlVCX0VGSV9NUFNfVEFCTEVfR1VJRAlcCisgIHsgMHhlYjlkMmQyZiwg
MHgyZDg4LCAweDExZDMsIFwKKyAgICB7IDB4OWEsIDB4MTYsIDB4MCwgMHg5MCwgMHgyNywgMHgz
ZiwgMHhjMSwgMHg0ZCB9IFwKKyAgfQorCisjZGVmaW5lIEdSVUJfRUZJX0FDUElfVEFCTEVfR1VJ
RAlcCisgIHsgMHhlYjlkMmQzMCwgMHgyZDg4LCAweDExZDMsIFwKKyAgICB7IDB4OWEsIDB4MTYs
IDB4MCwgMHg5MCwgMHgyNywgMHgzZiwgMHhjMSwgMHg0ZCB9IFwKKyAgfQorCisjZGVmaW5lIEdS
VUJfRUZJX0FDUElfMjBfVEFCTEVfR1VJRAlcCisgIHsgMHg4ODY4ZTg3MSwgMHhlNGYxLCAweDEx
ZDMsIFwKKyAgICB7IDB4YmMsIDB4MjIsIDB4MCwgMHg4MCwgMHhjNywgMHgzYywgMHg4OCwgMHg4
MSB9IFwKKyAgfQorCisjZGVmaW5lIEdSVUJfRUZJX1NNQklPU19UQUJMRV9HVUlECVwKKyAgeyAw
eGViOWQyZDMxLCAweDJkODgsIDB4MTFkMywgXAorICAgIHsgMHg5YSwgMHgxNiwgMHgwLCAweDkw
LCAweDI3LCAweDNmLCAweGMxLCAweDRkIH0gXAorICB9CisKIC8qIEVudW1lcmF0aW9ucy4gICov
CiBlbnVtIGdydWJfZWZpX3RpbWVyX2RlbGF5CiAgIHsKZGlmZiAtLWdpdCBhL2xvYWRlci9pMzg2
L2VmaS9saW51eC5jIGIvbG9hZGVyL2kzODYvZWZpL2xpbnV4LmMKaW5kZXggNDUyOGMyMS4uZTlh
MTQ3YyAxMDA2NDQKLS0tIGEvbG9hZGVyL2kzODYvZWZpL2xpbnV4LmMKKysrIGIvbG9hZGVyL2kz
ODYvZWZpL2xpbnV4LmMKQEAgLTI4Myw2ICsyODMsNDcgQEAgZ3J1Yl9lODIwX2FkZF9yZWdpb24g
KHN0cnVjdCBncnViX2U4MjBfbW1hcCAqZTgyMF9tYXAsIGludCAqZTgyMF9udW0sCiAgICAgfQog
fQogCitzdGF0aWMgZ3J1Yl9lZmlfZ3VpZF90IGFjcGkyX2d1aWQgPSBHUlVCX0VGSV9BQ1BJXzIw
X1RBQkxFX0dVSUQ7CisKKyNkZWZpbmUgRUJEQV9TRUdfQUREUgkweDQwZQorI2RlZmluZSBMT1df
TUVNX0FERFIJMHg0MTMKKyNkZWZpbmUgRkFLRV9FQkRBX1NFRwkweDlmYzAKKworc3RhdGljIHZv
aWQKK2Zha2VfYmlvc19kYXRhICh2b2lkKQoreworICB1bnNpZ25lZCBpOworICB2b2lkICphY3Bp
MjsKKyAgZ3J1Yl91aW50MTZfdCAqZWJkYV9zZWdfcHRyLCAqbG93X21lbV9wdHI7CisKKyAgYWNw
aTIgPSAwOworICBmb3IgKGkgPSAwOyBpIDwgZ3J1Yl9lZmlfc3lzdGVtX3RhYmxlLT5udW1fdGFi
bGVfZW50cmllczsgaSsrKQorICAgIHsKKyAgICAgIGdydWJfZWZpX2d1aWRfdCAqZ3VpZCA9CisJ
JmdydWJfZWZpX3N5c3RlbV90YWJsZS0+Y29uZmlndXJhdGlvbl90YWJsZVtpXS52ZW5kb3JfZ3Vp
ZDsKKworICAgICAgaWYgKCEgZ3J1Yl9tZW1jbXAgKGd1aWQsICZhY3BpMl9ndWlkLCBzaXplb2Yg
KGdydWJfZWZpX2d1aWRfdCkpKQorCXsKKwkgIGFjcGkyID0gZ3J1Yl9lZmlfc3lzdGVtX3RhYmxl
LT5jb25maWd1cmF0aW9uX3RhYmxlW2ldLnZlbmRvcl90YWJsZTsKKwkgIGdydWJfcHJpbnRmICgi
QUNQSTI6ICVwXG4iLCBhY3BpMik7CisJfQorICAgIH0KKworICBpZiAoYWNwaTIgPT0gMCkKKyAg
ICByZXR1cm47CisKKyAgZWJkYV9zZWdfcHRyID0gKGdydWJfdWludDE2X3QgKikgRUJEQV9TRUdf
QUREUjsKKyAgbG93X21lbV9wdHIgPSAoZ3J1Yl91aW50MTZfdCAqKSBMT1dfTUVNX0FERFI7CisK
KyAgaWYgKCgqZWJkYV9zZWdfcHRyKSB8fCAoKmxvd19tZW1fcHRyKSkKKyAgICByZXR1cm47CisK
KyAgKmViZGFfc2VnX3B0ciA9IEZBS0VfRUJEQV9TRUc7CisgICpsb3dfbWVtX3B0ciA9IEZBS0Vf
RUJEQV9TRUcgPj4gNjsKKworICBncnViX21lbWNweSAoKGNoYXIgKikgKEZBS0VfRUJEQV9TRUcg
PDwgNCksIGFjcGkyLCAyNTYpOworfQorCiAjaWZkZWYgX194ODZfNjRfXwogc3RydWN0CiB7CkBA
IC0zMDIsNiArMzQzLDggQEAgZ3J1Yl9saW51eF9ib290ICh2b2lkKQogICBncnViX2VmaV9tZW1v
cnlfZGVzY3JpcHRvcl90ICpkZXNjOwogICBpbnQgZTgyMF9udW07CiAgIAorICBmYWtlX2Jpb3Nf
ZGF0YSAoKTsKKwogICBwYXJhbXMgPSByZWFsX21vZGVfbWVtOwogCiAgIGdydWJfZHByaW50ZiAo
ImxpbnV4IiwgImNvZGUzMl9zdGFydCA9ICV4LCBpZHRfZGVzYyA9ICVseCwgZ2R0X2Rlc2MgPSAl
bHhcbiIsCg==
--001485f07c62cadd090463e5f039--



Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VjZyP-00072h-AA
	for mharc-grub-devel@gnu.org; Thu, 21 Nov 2013 14:31:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49920)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1VjZyL-00070A-0J
	for grub-devel@gnu.org; Thu, 21 Nov 2013 14:31:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1VjZyI-0006RD-SJ
	for grub-devel@gnu.org; Thu, 21 Nov 2013 14:31:28 -0500
Received: from mail-oa0-x231.google.com ([2607:f8b0:4003:c02::231]:54892)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1VjZyI-0006Qk-N4
	for grub-devel@gnu.org; Thu, 21 Nov 2013 14:31:26 -0500
Received: by mail-oa0-f49.google.com with SMTP id i4so238835oah.36
	for <grub-devel@gnu.org>; Thu, 21 Nov 2013 11:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=yCXRYFOdhsdcimPSNhmEjxilzhTCF9PcGsRuHVNYGaI=;
	b=JgcbzJ58aToPTJ3sne3/ZR7dLJ9/VLU2EDbAAKyybmw5/Xh2mc9mZceAwcqOOw++89
	6OreUNdcUQdg+dPE2/veCA2LEvc0C4dDWFcRmxU2hD0qzLugkAmUfvLmNdY/KAntJ9hU
	CwznCrCacjaHZ+eXD/p3kbIcANBIQ3diQ1gXsO1bpUptuL3BGyTzdEJ9ek4MC4z0Vz8r
	O4HIW/6PO5TOTaS5jkFWRWqb+BX+AtiCFksWjw+PbnhHKV4pGjMctDTtWQPexND+gtbs
	TPV8l1CRxf+10e0NsgWvhPLDS+Ku+8x1RnwSPq1VFB9aTipvPZzhhZ/zFe6xS/eNSIKS
	Z+lA==
X-Received: by 10.60.42.72 with SMTP id m8mr2092481oel.64.1385062285515; Thu,
	21 Nov 2013 11:31:25 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.128.74 with HTTP; Thu, 21 Nov 2013 11:31:05 -0800 (PST)
From: Keshav Padram Amburay <the.ridikulus.rat@gmail.com>
Date: Fri, 22 Nov 2013 01:01:05 +0530
Message-ID: <CAMPnHXyUZ4VX3h=7jiNVbAgTeYjFqPM4bGB0Xf9FSqMrhmaDcw@mail.gmail.com>
Subject: [PATCH] Enable grub-install --no-nvram option for EFI targets
To: grub-devel <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=089e01536b1485424c04ebb4f125
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::231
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
X-List-Received-Date: Thu, 21 Nov 2013 19:31:30 -0000

--089e01536b1485424c04ebb4f125
Content-Type: multipart/alternative; boundary=089e01536b1485424704ebb4f123

--089e01536b1485424704ebb4f123
Content-Type: text/plain; charset=UTF-8

Hi,
     The attached patch enables --no-nvram option for EFI targets in
grub-install so that it is possible to prevent grub-install from create a
boot entry using efibootmgr in non-removable EFI installs.

With Best Regards,

Keshav

--089e01536b1485424704ebb4f123
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div>=C2=A0 =C2=A0 =C2=A0The attached patch enables --n=
o-nvram option for EFI targets in grub-install so that it is possible to pr=
event grub-install from create a boot entry using efibootmgr in non-removab=
le EFI installs.</div>

<div><br clear=3D"all"><div><div dir=3D"ltr">With Best Regards,<div><br></d=
iv><div>Keshav</div></div></div>
</div></div>

--089e01536b1485424704ebb4f123--
--089e01536b1485424c04ebb4f125
Content-Type: text/x-patch; charset=US-ASCII; name="grub-add-no-nvram-to-efi-install.patch"
Content-Disposition: attachment; 
	filename="grub-add-no-nvram-to-efi-install.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_hoaeatkb0

Y29tbWl0IDMwN2M2YjQ0NDA1NjIyNDVkMmFkZmNjNTg1YjQxNzVlZjljNjEyNjAKQXV0aG9yOiBL
ZXNoYXYgUGFkcmFtIEFtYnVyYXkgPHRoZS5yaWRpa3VsdXMucmF0QGdtYWlsLmNvbT4KRGF0ZTog
ICBGcmkgTm92IDIyIDAwOjI2OjM3IDIwMTMgKzA1MzAKCiAgICAqIHV0aWwvZ3J1Yi1pbnN0YWxs
LmMgKHVwZGF0ZV9udnJhbSk6IFN1cHBvcnQgLS1uby1udnJhbSBmbGFnCiAgICBpbiBFRkkgdGFy
Z2V0cyB0byBwcmV2ZW50IGdydWItaW5zdGFsbCBmcm9tIGNyZWF0aW5nIGVudHJ5IHVzaW5nCiAg
ICBlZmlib290bWdyIGluIG5vbi1yZW1vdmFibGUgRUZJIGluc3RhbGxzCgpkaWZmIC0tZ2l0IGEv
Q2hhbmdlTG9nIGIvQ2hhbmdlTG9nCmluZGV4IDZkNGI1YjIuLmU1NDY3NGIgMTAwNjQ0Ci0tLSBh
L0NoYW5nZUxvZworKysgYi9DaGFuZ2VMb2cKQEAgLTEsMyArMSw5IEBACisyMDEzLTExLTIyICBL
ZXNoYXYgUGFkcmFtIEFtYnVyYXkgPHRoZS5yaWRpa3VsdXMucmF0QGdtYWlsLmNvbT4KKworCSog
dXRpbC9ncnViLWluc3RhbGwuYyAodXBkYXRlX252cmFtKTogU3VwcG9ydCAtLW5vLW52cmFtIGZs
YWcKKwlpbiBFRkkgdGFyZ2V0cyB0byBwcmV2ZW50IGdydWItaW5zdGFsbCBmcm9tIGNyZWF0aW5n
IGVudHJ5IHVzaW5nCisJZWZpYm9vdG1nciBpbiBub24tcmVtb3ZhYmxlIEVGSSBpbnN0YWxscwor
CiAyMDEzLTExLTIxICBDb2xpbiBXYXRzb24gIDxjandhdHNvbkB1YnVudHUuY29tPgogCiAJKiB1
dGlsL2dydWItbWtyZXNjdWUuYyAobWFpbik6IElmIGEgc291cmNlIGRpcmVjdG9yeSBpcyBub3QK
ZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMgYi91dGlsL2dydWItaW5zdGFsbC5jCmlu
ZGV4IDc4ZTlhMDQuLjcyZTg5NTcgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKKysr
IGIvdXRpbC9ncnViLWluc3RhbGwuYwpAQCAtMjMzLDcgKzIzMyw3IEBAIHN0YXRpYyBzdHJ1Y3Qg
YXJncF9vcHRpb24gb3B0aW9uc1tdID0gewogICAgICAgIlRoaXMgb3B0aW9uIGlzIG9ubHkgYXZh
aWxhYmxlIG9uIEJJT1MgdGFyZ2V0LiIpLCAyfSwKICAgeyJuby1udnJhbSIsIE9QVElPTl9OT19O
VlJBTSwgMCwgMCwKICAgIE5fKCJkb24ndCB1cGRhdGUgdGhlIGBib290LWRldmljZScgTlZSQU0g
dmFyaWFibGUuICIKLSAgICAgICJUaGlzIG9wdGlvbiBpcyBvbmx5IGF2YWlsYWJsZSBvbiBJRUVF
MTI3NSB0YXJnZXRzLiIpLCAyfSwKKyAgICAgICJUaGlzIG9wdGlvbiBpcyBvbmx5IGF2YWlsYWJs
ZSBvbiBFRkkgYW5kIElFRUUxMjc1IHRhcmdldHMuIiksIDJ9LAogICB7InNraXAtZnMtcHJvYmUi
LCdzJywwLCAgICAgIDAsCiAgICBOXygiZG8gbm90IHByb2JlIGZvciBmaWxlc3lzdGVtcyBpbiBE
RVZJQ0UiKSwgMH0sCiAgIHsibm8tYm9vdHNlY3RvciIsIE9QVElPTl9OT19CT09UU0VDVE9SLCAw
LCAwLApAQCAtMTUwOSw3ICsxNTA5LDcgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkK
IAlncnViX2luc3RhbGxfY29weV9maWxlIChpbWdmaWxlLCBkc3QsIDEpOwogCWZyZWUgKGRzdCk7
CiAgICAgICB9Ci0gICAgICBpZiAoIXJlbW92YWJsZSkKKyAgICAgIGlmICghcmVtb3ZhYmxlICYm
IHVwZGF0ZV9udnJhbSkKIAl7CiAJICBjaGFyICogZWZpZGlyX2Rpc2s7CiAJICBpbnQgZWZpZGly
X3BhcnQ7Cg==
--089e01536b1485424c04ebb4f125--


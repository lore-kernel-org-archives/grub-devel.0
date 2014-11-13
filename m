Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XopSa-0004Sc-M8
	for mharc-grub-devel@gnu.org; Thu, 13 Nov 2014 03:08:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55614)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mike@marineau.org>) id 1XooLY-0001Mu-88
	for grub-devel@gnu.org; Thu, 13 Nov 2014 01:57:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mike@marineau.org>) id 1XooLT-0002KW-2v
	for grub-devel@gnu.org; Thu, 13 Nov 2014 01:57:36 -0500
Received: from mail-wg0-f43.google.com ([74.125.82.43]:49778)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mike@marineau.org>) id 1XooLS-0002KO-QU
	for grub-devel@gnu.org; Thu, 13 Nov 2014 01:57:31 -0500
Received: by mail-wg0-f43.google.com with SMTP id y10so16259878wgg.2
	for <grub-devel@gnu.org>; Wed, 12 Nov 2014 22:57:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to:cc
	:content-type;
	bh=PKiHNwd4ygBgSeM1fmbldjMYsIQbY2DigwxD4gJ6IJ0=;
	b=SneEOUAD4XkqyzHrKRt7MdxYBuBbS3AtmrTD2r8H7DZaob0hXwCnVIDScsLedIresN
	NGDFtG9aBMekwIuasrfRHdXqqlgVcI7v/tF6caSy0ehzq1PeNVzQYEggN+cJK5DKM4df
	d+1hVugW3rzAw15FAciuIvRdFb8ZexbmvihAU435gWKg38gRYWZCAWmOn1ihUMeMYQSY
	ebgJYGLahyjEmPkgu+51YVRqM/kL7oJgLnMrB6L26DIOX5ydEOuFjBgX8XsXTb1+uxq7
	JJUwKWsEu0fDTeo1MYKeL3w/YBhajvUldR0ls3cmcStQdFtmgQq0yTVMj53/SUzNcbod
	8e0Q==
X-Gm-Message-State: ALoCoQkD0Kv33EPMjjn8AML23PfU/JUQYOJ/xN7TCW6bzwRitmwdmNLW0MDI6FuyvM2zC67KHF5a
X-Received: by 10.194.133.229 with SMTP id pf5mr790304wjb.73.1415861848885;
	Wed, 12 Nov 2014 22:57:28 -0800 (PST)
Received: from mail-wi0-f174.google.com (mail-wi0-f174.google.com.
	[209.85.212.174]) by mx.google.com with ESMTPSA id
	s10sm24450724wix.14.2014.11.12.22.57.27 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 12 Nov 2014 22:57:27 -0800 (PST)
Received: by mail-wi0-f174.google.com with SMTP id d1so7228838wiv.13
	for <grub-devel@gnu.org>; Wed, 12 Nov 2014 22:57:27 -0800 (PST)
MIME-Version: 1.0
X-Received: by 10.180.103.226 with SMTP id fz2mr982752wib.4.1415861847502;
	Wed, 12 Nov 2014 22:57:27 -0800 (PST)
Received: by 10.180.87.4 with HTTP; Wed, 12 Nov 2014 22:57:27 -0800 (PST)
Date: Wed, 12 Nov 2014 22:57:27 -0800
Message-ID: <CAHW-aUfsUKTjM8cKMDscRk8RoSnuxqUMvSTYNWDJKYpaGG4u7w@mail.gmail.com>
Subject: Re: [PATCH] Add apple_set_os command
From: Michael Marineau <mike@marineau.org>
To: andreas@heider.io
Content-Type: multipart/mixed; boundary=f46d04428e7878d29c0507b80624
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.43
X-Mailman-Approved-At: Thu, 13 Nov 2014 03:08:54 -0500
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Thu, 13 Nov 2014 06:57:41 -0000

--f46d04428e7878d29c0507b80624
Content-Type: text/plain; charset=UTF-8

This is a long belated reply to an old thread:
https://lists.gnu.org/archive/html/grub-devel/2014-01/msg00017.html

I just wanted to note that I made a quick implementation of this a
while back for Linux's EFI-stub which may be useful to folks
interested in this issue. Revisiting it now since the current 3.18-rc
development tree has enough other fixes that using this trick with my
particular laptop (MacBookPro11,3) is nearly practical. My current
patch is certainly not suitable for upstream but my hunch is that
handling quirks like this makes a lot more sense in Linux than GRUB.
That would require GRUB to adopt launching Linux via the 'chainloader'
command (admittedly I haven't tried this) or the currently unmerged
'linuxefi'  command from Fedora:
http://lists.gnu.org/archive/html/grub-devel/2014-01/msg00120.html

The attached patch for Linux is against 3.18-rc4+

-- 
Michael Marineau

--f46d04428e7878d29c0507b80624
Content-Type: text/x-patch; charset=US-ASCII; 
	name="0001-efi-Identify-as-OS-X-to-EFI-drivers-before-booting.patch"
Content-Disposition: attachment; 
	filename="0001-efi-Identify-as-OS-X-to-EFI-drivers-before-booting.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_i2frhsor0

RnJvbSAxZjJmY2JiY2ExODE3NmUyZTZjODYyNzc0NDI4ZGFkODc4YmJhYzUxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBNaWNoYWVsIE1hcmluZWF1IDxtaWtlQG1hcmluZWF1Lm9yZz4K
RGF0ZTogU3VuLCAzMCBNYXIgMjAxNCAxMzowMTozNSAtMDcwMApTdWJqZWN0OiBbUEFUQ0hdIGVm
aTogSWRlbnRpZnkgYXMgT1MgWCB0byBFRkkgZHJpdmVycyBiZWZvcmUgYm9vdGluZy4KClRoaXMg
cHJldmVudHMgdGhlIGZpcm13YXJlIGZyb20gcG93ZXJpbmcgZG93biB0aGUgaW50ZWdyYXRlZCBn
cmFwaGljcwpjYXJkIG9uIHNvbWUgcmVjZW50IDIwMTMgTWFjYm9vayBQcm8gbGFwdG9wcy4gVGhl
IHRyaWNrIHdhcyBvcmlnaW5hbGx5CnBvc3RlZCBhcyBhIGNvbW1hbmQgZm9yIEdSVUIyIGJ5IEFu
ZHJlYXMgSGVpZGVyLgoKaHR0cDovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2
ZWwvMjAxMy0xMi9tc2cwMDQ0Mi5odG1sCi0tLQogYXJjaC94ODYvYm9vdC9jb21wcmVzc2VkL2Vi
b290LmMgfCA2MiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAxIGZp
bGUgY2hhbmdlZCwgNjIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2FyY2gveDg2L2Jvb3Qv
Y29tcHJlc3NlZC9lYm9vdC5jIGIvYXJjaC94ODYvYm9vdC9jb21wcmVzc2VkL2Vib290LmMKaW5k
ZXggMWFjZjYwNS4uNDE5YjM2OCAxMDA2NDQKLS0tIGEvYXJjaC94ODYvYm9vdC9jb21wcmVzc2Vk
L2Vib290LmMKKysrIGIvYXJjaC94ODYvYm9vdC9jb21wcmVzc2VkL2Vib290LmMKQEAgLTEzNzQs
NiArMTM3NCw2NiBAQCBmcmVlX21lbV9tYXA6CiAJcmV0dXJuIHN0YXR1czsKIH0KIAorI2RlZmlu
ZSBBUFBMRV9TRVRfT1NfUFJPVE9DT0xfR1VJRCBcCisJRUZJX0dVSUQoMHhjNWM1ZGE5NSwgMHg3
ZDVjLCAweDQ1ZTYsIDB4YjIsIDB4ZjEsIDB4M2YsIDB4ZDUsIDB4MmIsIDB4YjEsIDB4MDAsIDB4
NzcpCisKK3R5cGVkZWYgc3RydWN0IHsKKwl1NjQgdmVyc2lvbjsKKwl2b2lkICgqc2V0X29zX3Zl
cnNpb24pIChjb25zdCBjaGFyICpvc192ZXJzaW9uKTsKKwl2b2lkICgqc2V0X29zX3ZlbmRvcikg
KGNvbnN0IGNoYXIgKm9zX3ZlbmRvcik7Cit9IGFwcGxlX3NldF9vc19pbnRlcmZhY2VfdDsKKwor
c3RhdGljIGVmaV9zdGF0dXNfdCBhcHBsZV9zZXRfb3MoKQoreworCWFwcGxlX3NldF9vc19pbnRl
cmZhY2VfdCAqc2V0X29zOworCWVmaV9ndWlkX3Qgc2V0X29zX2d1aWQgPSBBUFBMRV9TRVRfT1Nf
UFJPVE9DT0xfR1VJRDsKKwllZmlfc3RhdHVzX3Qgc3RhdHVzOworCXZvaWQgKipoYW5kbGVzOwor
CXVuc2lnbmVkIGxvbmcgaSwgbnJfaGFuZGxlcywgc2l6ZSA9IDA7CisKKwlzdGF0dXMgPSBlZmlf
Y2FsbF9lYXJseShsb2NhdGVfaGFuZGxlLCBFRklfTE9DQVRFX0JZX1BST1RPQ09MLAorCQkJCSZz
ZXRfb3NfZ3VpZCwgTlVMTCwgJnNpemUsIGhhbmRsZXMpOworCisJaWYgKHN0YXR1cyA9PSBFRklf
QlVGRkVSX1RPT19TTUFMTCkgeworCQlzdGF0dXMgPSBlZmlfY2FsbF9lYXJseShhbGxvY2F0ZV9w
b29sLCBFRklfTE9BREVSX0RBVEEsCisJCQkJCXNpemUsICZoYW5kbGVzKTsKKworCQlpZiAoc3Rh
dHVzICE9IEVGSV9TVUNDRVNTKQorCQkJcmV0dXJuIHN0YXR1czsKKworCQlzdGF0dXMgPSBlZmlf
Y2FsbF9lYXJseShsb2NhdGVfaGFuZGxlLCBFRklfTE9DQVRFX0JZX1BST1RPQ09MLAorCQkJCQkm
c2V0X29zX2d1aWQsIE5VTEwsICZzaXplLCBoYW5kbGVzKTsKKwl9CisKKwlpZiAoc3RhdHVzICE9
IEVGSV9TVUNDRVNTKQorCQlnb3RvIGZyZWVfaGFuZGxlOworCisJbnJfaGFuZGxlcyA9IHNpemUg
LyBzaXplb2Yodm9pZCAqKTsKKwlmb3IgKGkgPSAwOyBpIDwgbnJfaGFuZGxlczsgaSsrKSB7CisJ
CXZvaWQgKmggPSBoYW5kbGVzW2ldOworCisJCXN0YXR1cyA9IGVmaV9jYWxsX2Vhcmx5KGhhbmRs
ZV9wcm90b2NvbCwgaCwKKwkJCQkJJnNldF9vc19ndWlkLCAmc2V0X29zKTsKKworCQlpZiAoc3Rh
dHVzICE9IEVGSV9TVUNDRVNTIHx8ICFzZXRfb3MpCisJCQljb250aW51ZTsKKworCQlpZiAoc2V0
X29zLT52ZXJzaW9uID4gMCkgeworCQkJZWZpX2Vhcmx5LT5jYWxsKCh1bnNpZ25lZCBsb25nKXNl
dF9vcy0+c2V0X29zX3ZlcnNpb24sCisJCQkJCSJNYWMgT1MgWCAxMC45Iik7CisJCX0KKworCQlp
ZiAoc2V0X29zLT52ZXJzaW9uID49IDIpIHsKKwkJCWVmaV9lYXJseS0+Y2FsbCgodW5zaWduZWQg
bG9uZylzZXRfb3MtPnNldF9vc192ZW5kb3IsCisJCQkJCSJBcHBsZSBJbmMuIik7CisJCX0KKwl9
CisKK2ZyZWVfaGFuZGxlOgorCWVmaV9jYWxsX2Vhcmx5KGZyZWVfcG9vbCwgaGFuZGxlcyk7CisJ
cmV0dXJuIHN0YXR1czsKK30KKwogLyoKICAqIE9uIHN1Y2Nlc3Mgd2UgcmV0dXJuIGEgcG9pbnRl
ciB0byBhIGJvb3RfcGFyYW1zIHN0cnVjdHVyZSwgYW5kIE5VTEwKICAqIG9uIGZhaWx1cmUuCkBA
IC0xNDQ1LDYgKzE1MDUsOCBAQCBzdHJ1Y3QgYm9vdF9wYXJhbXMgKmVmaV9tYWluKHN0cnVjdCBl
ZmlfY29uZmlnICpjLAogCQloZHItPmNvZGUzMl9zdGFydCA9IGJ6aW1hZ2VfYWRkcjsKIAl9CiAK
KwlhcHBsZV9zZXRfb3MoKTsKKwogCXN0YXR1cyA9IGV4aXRfYm9vdChib290X3BhcmFtcywgaGFu
ZGxlLCBpczY0KTsKIAlpZiAoc3RhdHVzICE9IEVGSV9TVUNDRVNTKSB7CiAJCWVmaV9wcmludGso
c3lzX3RhYmxlLCAiZXhpdF9ib290KCkgZmFpbGVkIVxuIik7Ci0tIAoyLjAuNAoK
--f46d04428e7878d29c0507b80624--


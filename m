Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbzAd-0004c5-Qx
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2009 11:58:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbzAc-0004bG-Kq
	for grub-devel@gnu.org; Fri, 14 Aug 2009 11:58:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbzAc-0004af-4s
	for grub-devel@gnu.org; Fri, 14 Aug 2009 11:58:22 -0400
Received: from [199.232.76.173] (port=53768 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbzAb-0004aV-Ug
	for grub-devel@gnu.org; Fri, 14 Aug 2009 11:58:21 -0400
Received: from ey-out-1920.google.com ([74.125.78.147]:40289)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MbzAb-00022G-F2
	for grub-devel@gnu.org; Fri, 14 Aug 2009 11:58:21 -0400
Received: by ey-out-1920.google.com with SMTP id 5so472706eyb.24
	for <grub-devel@gnu.org>; Fri, 14 Aug 2009 08:58:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=cEZEJb18yFnjsP7m6Uyahb9lXK1HjWWX4l9+IVRS2LQ=;
	b=RVfkHu/J9YHI/MM0HjQW/DBPLsWkcY8ZU7TUbpcAs0sr1ncPiAEymbBYS+8As2zRaz
	MTkNqe4Oc8Z6EzUOsq/1EIltZoGqLnKKN0Pct2Y3mDyx1EIwBky37eGhpAdaZ3ApqrDf
	49bM7kVoXDEekdcgn3ee3RoUbPoRbJ5JVkirQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=bCRB3ZrqdGqavsIH4NkKEI+DTNJ+mgPNttkTxzVdhy7AvBZ4C8GaMDPnarU4orCt0x
	5DjRHwNkRDLmJTXTvoeP5cCfm9d6FGTCrZGvhkKnRptgyaIk4pqD2XjL/Zf/Kik3Wj/X
	2v/rhm9x/KT8vkplwX8P+1HKDQ5Fb13FESe+U=
MIME-Version: 1.0
Received: by 10.211.202.16 with SMTP id e16mr2439857ebq.64.1250265500595; Fri, 
	14 Aug 2009 08:58:20 -0700 (PDT)
Date: Fri, 14 Aug 2009 17:58:20 +0200
Message-ID: <d7ead6de0908140858j4e2268f4q991bc8599a92d415@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=000e0cd1e5da09b5a104711c1f4d
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] make search faster by first trying without module
	autoloading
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
X-List-Received-Date: Fri, 14 Aug 2009 15:58:22 -0000

--000e0cd1e5da09b5a104711c1f4d
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. When search encounters an unknown filesystem or filesystem
without partition it triggers fs module autoload which takes
noticeable time. To improve the situation I propose (after discussing
with Robert Millan) to first search without autoloading modules if we
need to find only one device (with --set ) and retry with autoloading
if without autoloading the search failed. Additionally I modify
grub-mkconfig to load correct module manually before issuing search to
decrease booting time if filesystem is different that our boot one.

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--000e0cd1e5da09b5a104711c1f4d
Content-Type: text/plain; charset=US-ASCII; name="newsearch.diff"
Content-Disposition: attachment; filename="newsearch.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fyd3si960

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA4Yjc2YjU4Li4zMWYzM2Y3
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTEgQEAK
IDIwMDktMDgtMTQgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CSogY29tbWFuZHMvc2VhcmNoLmMgKHNlYXJjaF9mcyk6IFRyeSBzZWFyY2hpbmcgd2l0aG91dCBh
dXRvbG9hZCBmaXJzdC4KKwkqIHV0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4gKHByZXBhcmVfZ3J1
Yl90b19hY2Nlc3NfZGV2aWNlKTogTG9hZAorCWZpbGVzeXN0ZW0gbW9kdWxlIGV4cGxpY2l0bHkg
Zm9yIGZhc3RlciBib290aW5nLgorCisyMDA5LTA4LTE0ICBWbGFkaW1pciBTZXJiaW5lbmtvICA8
cGhjb2RlckBnbWFpbC5jb20+CisKIAkqIGxvYWRlci9pMzg2L211bHRpYm9vdC5jIChncnViX211
bHRpYm9vdF91bmxvYWQpOiBEb24ndCBmcmVlIG1iaSBhbmQKIAltYmktPmNtZGxpbmUgYnV0IGZy
ZWUgcGxheWdyb3VuZC4KIApkaWZmIC0tZ2l0IGEvY29tbWFuZHMvc2VhcmNoLmMgYi9jb21tYW5k
cy9zZWFyY2guYwppbmRleCBkMTBiNTFhLi4wY2ZkMGViIDEwMDY0NAotLS0gYS9jb21tYW5kcy9z
ZWFyY2guYworKysgYi9jb21tYW5kcy9zZWFyY2guYwpAQCAtNTEsNiArNTEsNyBAQCBzZWFyY2hf
ZnMgKGNvbnN0IGNoYXIgKmtleSwgY29uc3QgY2hhciAqdmFyLCBpbnQgbm9fZmxvcHB5LCBlbnVt
IG9wdGlvbnMgdHlwZSkKIHsKICAgaW50IGNvdW50ID0gMDsKICAgY2hhciAqYnVmID0gTlVMTDsK
KyAgZ3J1Yl9mc19hdXRvbG9hZF9ob29rX3Qgc2F2ZWRfYXV0b2xvYWQ7CiAKICAgYXV0byBpbnQg
aXRlcmF0ZV9kZXZpY2UgKGNvbnN0IGNoYXIgKm5hbWUpOwogICBpbnQgaXRlcmF0ZV9kZXZpY2Ug
KGNvbnN0IGNoYXIgKm5hbWUpCkBAIC0xMzEsNyArMTMyLDIyIEBAIHNlYXJjaF9mcyAoY29uc3Qg
Y2hhciAqa2V5LCBjb25zdCBjaGFyICp2YXIsIGludCBub19mbG9wcHksIGVudW0gb3B0aW9ucyB0
eXBlKQogICAgIHJldHVybiAoZm91bmQgJiYgdmFyKTsKICAgfQogCi0gIGdydWJfZGV2aWNlX2l0
ZXJhdGUgKGl0ZXJhdGVfZGV2aWNlKTsKKyAgLyogRmlyc3QgdHJ5IHdpdGhvdXQgYXV0b2xvYWRp
bmcgaWYgd2UncmUgc2V0dGluZyB2YXJpYWJsZS4gKi8KKyAgaWYgKHZhcikKKyAgICB7CisgICAg
ICBzYXZlZF9hdXRvbG9hZCA9IGdydWJfZnNfYXV0b2xvYWRfaG9vazsKKyAgICAgIGdydWJfZnNf
YXV0b2xvYWRfaG9vayA9IDA7CisgICAgICBncnViX2RldmljZV9pdGVyYXRlIChpdGVyYXRlX2Rl
dmljZSk7CisKKyAgICAgIC8qIFJlc3RvcmUgYXV0b2xvYWQgaG9vay4gICovCisgICAgICBncnVi
X2ZzX2F1dG9sb2FkX2hvb2sgPSBzYXZlZF9hdXRvbG9hZDsKKworICAgICAgLyogUmV0cnkgd2l0
aCBhdXRvbG9hZCBpZiBub3RoaW5nIGZvdW5kLiAgKi8KKyAgICAgIGlmIChncnViX2Vycm5vID09
IEdSVUJfRVJSX05PTkUgJiYgY291bnQgPT0gMCkKKwlncnViX2RldmljZV9pdGVyYXRlIChpdGVy
YXRlX2RldmljZSk7CisgICAgfQorICBlbHNlCisgICAgZ3J1Yl9kZXZpY2VfaXRlcmF0ZSAoaXRl
cmF0ZV9kZXZpY2UpOwogCiAgIGdydWJfZnJlZSAoYnVmKTsKIApkaWZmIC0tZ2l0IGEvdXRpbC9n
cnViLW1rY29uZmlnX2xpYi5pbiBiL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4KaW5kZXggMzU4
NWE2OC4uMjM4NWIwOCAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbgorKysg
Yi91dGlsL2dydWItbWtjb25maWdfbGliLmluCkBAIC0xNDAsNiArMTQwLDExIEBAIHByZXBhcmVf
Z3J1Yl90b19hY2Nlc3NfZGV2aWNlICgpCiAgICAgZWNobyAiaW5zbW9kICR7bW9kdWxlfSIKICAg
ZG9uZQogCisgIGZzPSJgJHtncnViX3Byb2JlfSAtLWRldmljZSAke2RldmljZX0gLS10YXJnZXQ9
ZnNgIgorICBmb3IgbW9kdWxlIGluICR7ZnN9IDsgZG8KKyAgICBlY2hvICJpbnNtb2QgJHttb2R1
bGV9IgorICBkb25lCisKICAgIyBJZiB0aGVyZSdzIGEgZmlsZXN5c3RlbSBVVUlEIHRoYXQgR1JV
QiBpcyBjYXBhYmxlIG9mIGlkZW50aWZ5aW5nLCB1c2UgaXQ7CiAgICMgb3RoZXJ3aXNlIHNldCBy
b290IGFzIHBlciB2YWx1ZSBpbiBkZXZpY2UubWFwLgogICBlY2hvICJzZXQgcm9vdD1gJHtncnVi
X3Byb2JlfSAtLWRldmljZSAke2RldmljZX0gLS10YXJnZXQ9ZHJpdmVgIgo=
--000e0cd1e5da09b5a104711c1f4d--



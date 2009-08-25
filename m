Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg4vB-0006bc-1Q
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 18:55:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg4v8-0006aU-ES
	for grub-devel@gnu.org; Tue, 25 Aug 2009 18:55:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg4v3-0006XA-Uv
	for grub-devel@gnu.org; Tue, 25 Aug 2009 18:55:18 -0400
Received: from [199.232.76.173] (port=37503 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg4v3-0006Wu-Gs
	for grub-devel@gnu.org; Tue, 25 Aug 2009 18:55:13 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:50320)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mg4v2-0000lO-Mn
	for grub-devel@gnu.org; Tue, 25 Aug 2009 18:55:13 -0400
Received: by bwz22 with SMTP id 22so2871786bwz.42
	for <grub-devel@gnu.org>; Tue, 25 Aug 2009 15:55:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=rxJ/OBAMHpl1utre1bjechWYpX+Y4nawpWlVnNOforw=;
	b=EnAD22PMTSe88d7Xw9uE4yFBZMZd9CdXhVSmxFzMy+tbjcKI/TOxvYt+AjM1Da9NPL
	b6SWxM5LJMCCXv2668dVU3eyAppoCLDkyamvTRVttQwvhjKG3vAcU6R0ubWLWnP0sC9h
	HXNSnp7OVyxLScGCCoSj+QaU1NpfFEjFbMIIQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=a2P+XqWXNmOELguRbfjSBvAMjToZZ9L5JqdEsc5xkgJbhxsxU2+ByOtySVJOd8EefK
	ybBY3sGkf8wpG70YGiGThTNVz6ZDkQNqlkZp6crYLNrKMSO5BKqUJeawGRxNe0TsG1rc
	WzkROaS/KBHv22y9hcKiGmNpB3g0Tb0l3K9Y0=
MIME-Version: 1.0
Received: by 10.204.13.201 with SMTP id d9mr3022342bka.12.1251240911726; Tue, 
	25 Aug 2009 15:55:11 -0700 (PDT)
Date: Wed, 26 Aug 2009 00:55:11 +0200
Message-ID: <d7ead6de0908251555o46128a9cp10f72a1abcbb0811@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00032555aa0e1269280471ff3a36
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Enable bsd.mod on coreboot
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
X-List-Received-Date: Tue, 25 Aug 2009 22:55:19 -0000

--00032555aa0e1269280471ff3a36
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Tested with grub-qemu. Testers on real hw are welcome. FreeBSD64,
NetBSD64, OpenBSD64 and OpenBSD32 work (with 2 previous patches).
FreeBSD32 and NetBSD32 try to do BIOS calls and crash.

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--00032555aa0e1269280471ff3a36
Content-Type: text/plain; charset=US-ASCII; name="corebsd.diff"
Content-Disposition: attachment; filename="corebsd.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fyt8h0970

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCAxZGU2OGFkLi5lNWQ3YmEw
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDUgKzEsMTcgQEAK
IDIwMDktMDgtMjUgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAor
CUVuYWJsZSBic2QubW9kIG9uIGNvcmVib290LgorCisJKiBjb25mL2kzODYtY29yZWJvb3Qucm1r
IChwa2dsaWJfTU9EVUxFUyk6IEFkZCBic2QubW9kLgorCShic2RfbW9kX1NPVVJDRVMpOiBOZXcg
dmFyaWFibGUuCisJKGJzZF9tb2RfQ0ZMQUdTKTogTGlrZXdpc2UuCisJKGJzZF9tb2RfTERGTEFH
Uyk6IExpa2V3aXNlLgorCShic2RfbW9kX0FTRkxBR1MpOiBMaWtld2lzZS4KKwkqIGxvYWRlci9p
Mzg2L2JzZC5jIFshR1JVQl9NQUNISU5FX1BDQklPU106IEZpeCBpbmNsdWRlcy4KKwkoZ3J1Yl9i
c2RfZ2V0X2RldmljZSkgWyFHUlVCX01BQ0hJTkVfUENCSU9TXTogU2V0ICpiaW9zZGV2IHRvIDB4
ZmYuCisKKzIwMDktMDgtMjUgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNv
bT4KKwogCUNsZWFudXAgTmV0QlNEIHJvb3Qgc3VwcG9ydC4KIAogCSogbG9hZGVyL2kzODYvYnNk
LmMgKGdydWJfbmV0YnNkX2Jvb3QpOiBSZW1vdmUgY2FsbCB0bwpkaWZmIC0tZ2l0IGEvY29uZi9p
Mzg2LWNvcmVib290LnJtayBiL2NvbmYvaTM4Ni1jb3JlYm9vdC5ybWsKaW5kZXggN2U5Zjg1My4u
MTk2YWJlNiAxMDA2NDQKLS0tIGEvY29uZi9pMzg2LWNvcmVib290LnJtaworKysgYi9jb25mL2kz
ODYtY29yZWJvb3Qucm1rCkBAIC0yMDQsNiArMjA0LDEzIEBAIGFvdXRfbW9kX1NPVVJDRVMgPSBs
b2FkZXIvYW91dC5jCiBhb3V0X21vZF9DRkxBR1MgPSAkKENPTU1PTl9DRkxBR1MpCiBhb3V0X21v
ZF9MREZMQUdTID0gJChDT01NT05fTERGTEFHUykKIAorIyBGb3IgYnNkLm1vZAorcGtnbGliX01P
RFVMRVMgKz0gYnNkLm1vZAorYnNkX21vZF9TT1VSQ0VTID0gbG9hZGVyL2kzODYvYnNkLmMgbG9h
ZGVyL2kzODYvYnNkMzIuYyBsb2FkZXIvaTM4Ni9ic2Q2NC5jIGxvYWRlci9pMzg2L2JzZF9oZWxw
ZXIuUyBsb2FkZXIvaTM4Ni9ic2RfdHJhbXBvbGluZS5TCitic2RfbW9kX0NGTEFHUyA9ICQoQ09N
TU9OX0NGTEFHUykKK2JzZF9tb2RfTERGTEFHUyA9ICQoQ09NTU9OX0xERkxBR1MpCitic2RfbW9k
X0FTRkxBR1MgPSAkKENPTU1PTl9BU0ZMQUdTKQorCiAjIEZvciBwbGF5Lm1vZC4KIHBsYXlfbW9k
X1NPVVJDRVMgPSBjb21tYW5kcy9pMzg2L3BjL3BsYXkuYwogcGxheV9tb2RfQ0ZMQUdTID0gJChD
T01NT05fQ0ZMQUdTKQpkaWZmIC0tZ2l0IGEvbG9hZGVyL2kzODYvYnNkLmMgYi9sb2FkZXIvaTM4
Ni9ic2QuYwppbmRleCAwYjlhMmI0Li4wY2IzYzc1IDEwMDY0NAotLS0gYS9sb2FkZXIvaTM4Ni9i
c2QuYworKysgYi9sb2FkZXIvaTM4Ni9ic2QuYwpAQCAtMzcsMTAgKzM3LDEwIEBACiAKICNpZmRl
ZiBHUlVCX01BQ0hJTkVfUENCSU9TCiAjaW5jbHVkZSA8Z3J1Yi9tYWNoaW5lL2Jpb3NudW0uaD4K
KyNlbmRpZgogI2luY2x1ZGUgPGdydWIvZGlzay5oPgogI2luY2x1ZGUgPGdydWIvZGV2aWNlLmg+
CiAjaW5jbHVkZSA8Z3J1Yi9wYXJ0aXRpb24uaD4KLSNlbmRpZgogCiAjZGVmaW5lIEFMSUdOX0RX
T1JEKGEpCUFMSUdOX1VQIChhLCA0KQogI2RlZmluZSBBTElHTl9RV09SRChhKQlBTElHTl9VUCAo
YSwgOCkKQEAgLTEzOCw3ICsxMzgsMTEgQEAgZ3J1Yl9ic2RfZ2V0X2RldmljZSAoZ3J1Yl91aW50
MzJfdCAqIGJpb3NkZXYsCiAgIGNoYXIgKnA7CiAgIGdydWJfZGV2aWNlX3QgZGV2OyAKIAorI2lm
ZGVmIEdSVUJfTUFDSElORV9QQ0JJT1MKICAgKmJpb3NkZXYgPSBncnViX2dldF9yb290X2Jpb3Nu
dW1iZXIgKCkgJiAweGZmOworI2Vsc2UKKyAgKmJpb3NkZXYgPSAweGZmOworI2VuZGlmCiAgICp1
bml0ID0gKCpiaW9zZGV2ICYgMHg3Zik7CiAgICpzbGljZSA9IDB4ZmY7CiAgICpwYXJ0ID0gMHhm
ZjsK
--00032555aa0e1269280471ff3a36--



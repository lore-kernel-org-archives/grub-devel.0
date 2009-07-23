Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTucF-00041O-L4
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 05:29:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTucC-000418-FU
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:29:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTuc7-00040F-Hj
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:29:27 -0400
Received: from [199.232.76.173] (port=50631 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTuc7-00040A-4W
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:29:23 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:58620)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTuc6-0006rb-JC
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:29:22 -0400
Received: by bwz5 with SMTP id 5so309293bwz.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 02:29:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=VNaS+yHMbAGHgBxovMVsYs+bwA2YoNpVg+yXuPGAuLk=;
	b=mhagh9QIAsK++9KJKLwBulN0l0bwuPAaFTyQ88ObM1I+oJJCGmNncJ9tOjU2zz8UHS
	h6jnkWHFSMCpZ36Q9F7gtQZQ1N+DFdR/mbrw61nhhirzljiYMtlQyG6MZas17VrrRBN6
	rRAFskxB7sZxBQG3ELgjbPSej1iZh79gvXU+0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=O0srd8Jhh22cYd1Osgq7bj9iXv4R5a4IPDmOeabrnlYmSnwMRBPZEEgVvN6Yo18CAt
	0L6iTWlTaECgH8su8w0/kJjqJaljU/7u8/MrpgCnGwpxlXx0iRRYHbLYTnUDcqjzutzW
	yG5X3XxZmAOwBI4KtdyM3hyCmbj/llkCyfbNw=
MIME-Version: 1.0
Received: by 10.204.116.208 with SMTP id n16mr1838323bkq.96.1248341361322; 
	Thu, 23 Jul 2009 02:29:21 -0700 (PDT)
Date: Thu, 23 Jul 2009 11:29:21 +0200
Message-ID: <d7ead6de0907230229pe827aafu6ff7a954699645f1@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e6d588d2666afd046f5c1f01
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [BUGFIX] Don't use DT_DIR: It doesn't work on non-ext* filesystems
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
X-List-Received-Date: Thu, 23 Jul 2009 09:29:29 -0000

--0016e6d588d2666afd046f5c1f01
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0016e6d588d2666afd046f5c1f01
Content-Type: text/plain; charset=US-ASCII; name="dir.diff"
Content-Disposition: attachment; filename="dir.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxha7my80

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBhMDc4MGFiLi4xNmFhYjky
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsOCBAQAor
MjAwOS0wNy0yMyAgVmxhZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCisJ
KiB1dGlsL2hvc3Rmcy5jIChncnViX2hvc3Rmc19kaXIpOiBEb24ndCB1c2UgRFRfRElSOiBJdCBk
b2Vzbid0IHdvcmsKKwlvbiBYRlMgb3IgUmVpc2VyRlMuCisKIDIwMDktMDctMjEgIFZsYWRpbWly
IFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAogCVVVSUQgc3VwcG9ydCBmb3IgVUZT
CmRpZmYgLS1naXQgYS91dGlsL2hvc3Rmcy5jIGIvdXRpbC9ob3N0ZnMuYwppbmRleCAxYjk2M2Ji
Li44M2RiMmYxIDEwMDY0NAotLS0gYS91dGlsL2hvc3Rmcy5jCisrKyBiL3V0aWwvaG9zdGZzLmMK
QEAgLTI4LDcgKzI4LDYgQEAKICNpbmNsdWRlIDxzdGRpby5oPgogCiAKLSNpZm5kZWYgRFRfRElS
CiAvKiBkaXJlbnQuZF90eXBlIGlzIGEgQlNEIGV4dGVuc2lvbiwgbm90IHBhcnQgb2YgUE9TSVgg
Ki8KICNpbmNsdWRlIDxzeXMvc3RhdC5oPgogI2luY2x1ZGUgPHN0cmluZy5oPgpAQCAtNTMsNyAr
NTIsNiBAQCBpc19kaXIgKGNvbnN0IGNoYXIgKnBhdGgsIGNvbnN0IGNoYXIgKm5hbWUpCiAgICAg
cmV0dXJuIDA7CiAgIHJldHVybiBTX0lTRElSIChzdC5zdF9tb2RlKTsKIH0KLSNlbmRpZgogCiBz
dGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9ob3N0ZnNfZGlyIChncnViX2RldmljZV90IGRldmljZSwg
Y29uc3QgY2hhciAqcGF0aCwKQEAgLTgxLDExICs3OSw3IEBAIGdydWJfaG9zdGZzX2RpciAoZ3J1
Yl9kZXZpY2VfdCBkZXZpY2UsIGNvbnN0IGNoYXIgKnBhdGgsCiAgICAgICBpZiAoISBkZSkKIAli
cmVhazsKIAotI2lmZGVmIERUX0RJUgotICAgICAgaW5mby5kaXIgPSAoZGUtPmRfdHlwZSA9PSBE
VF9ESVIpOwotI2Vsc2UKICAgICAgIGluZm8uZGlyID0gISEgaXNfZGlyIChwYXRoLCBkZS0+ZF9u
YW1lKTsKLSNlbmRpZgogICAgICAgaG9vayAoZGUtPmRfbmFtZSwgJmluZm8pOwogCiAgICAgfQo=
--0016e6d588d2666afd046f5c1f01--



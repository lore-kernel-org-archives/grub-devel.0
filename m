Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KD980-0001sP-V3
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 22:28:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KD97z-0001sK-B5
	for grub-devel@gnu.org; Sun, 29 Jun 2008 22:28:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KD97x-0001s8-T5
	for grub-devel@gnu.org; Sun, 29 Jun 2008 22:28:26 -0400
Received: from [199.232.76.173] (port=41294 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KD97x-0001s5-P3
	for grub-devel@gnu.org; Sun, 29 Jun 2008 22:28:25 -0400
Received: from an-out-0708.google.com ([209.85.132.242]:55220)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lgadani@gmail.com>) id 1KD97x-0005A5-J7
	for grub-devel@gnu.org; Sun, 29 Jun 2008 22:28:25 -0400
Received: by an-out-0708.google.com with SMTP id c38so205870ana.84
	for <grub-devel@gnu.org>; Sun, 29 Jun 2008 19:28:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=IpVNjH0UnbBnkOnOI8wJcmxOruhcfALu0XWqG54IjU8=;
	b=VAp7wK1iBlcaPAfJaER4kg5ruaH88ViQUwK4ri9kwiHCK0TN36CIDvLAWu88v/4Z1k
	bUS2U97b/9rwgH0iusK2dLAYYwbjrRiIWYq9UAXaCAfmHhC8+GSBRKH15c8vgzohjSPL
	dKYhLWTfSRTjH6mCf50eigI8uzWOX1YRkPBtU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=QOmU9ljRYAhfqZE6Paap0fl/WVOOqysUAptfpDg705VcBuSF9dgv2Ov3AGTqKD8zN3
	BqNmuVw7gK+SSAzuOXA0M2u/6YxiwqYXvht2tzW06Y2PFGy0jUjfO2v4rX/0rRlIuH4j
	aakbCq9CWSYWZNwoG/MDdUVKYksIjjg0oYpMA=
Received: by 10.100.31.3 with SMTP id e3mr3374138ane.64.1214792904329;
	Sun, 29 Jun 2008 19:28:24 -0700 (PDT)
Received: by 10.100.251.17 with HTTP; Sun, 29 Jun 2008 19:28:24 -0700 (PDT)
Message-ID: <891e76af0806291928r242db017wd0891a67f2301e68@mail.gmail.com>
Date: Mon, 30 Jun 2008 02:28:24 +0000
From: "Lucas Gadani" <lgadani@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_9386_27426026.1214792904320"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] Fix chainloding + Chainloading into logical partitions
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
X-List-Received-Date: Mon, 30 Jun 2008 02:28:28 -0000

------=_Part_9386_27426026.1214792904320
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello,

This is my first patch for GRUB, and I haven't found any coding
styles/formatting, nor developer documentation, so, if there's
something wrong, please, forgive me and point me to the right
direction.

Current implementation of the chainloading code does not work, cause
it reads the partition table from the first sector of the root device,
and the root device does not contain partition information. I've
changed the way partition table are loaded, keeping a copy of the
partition entry in grub_partition_t structs data field, and just
loading this information in the correct address when chainloading.
I've also changed the logical partitions start address to point to the
actual disk sector, instead of pointing to the sector relative to the
beginning of the extended partition, so we can now boot into logical
partitions (for example, syslinux doesn't boot if the partition table
doesn't map to the correct disk sector).

Any comments are appreciated.

-- 
Lucas

------=_Part_9386_27426026.1214792904320
Content-Type: text/x-diff; name=chainloader.patch
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fi2faa1y0
Content-Disposition: attachment; filename=chainloader.patch

ZGlmZiAtcnUgZ3J1YjIub3JnL2luY2x1ZGUvZ3J1Yi9wY19wYXJ0aXRpb24uaCBncnViMi9pbmNs
dWRlL2dydWIvcGNfcGFydGl0aW9uLmgKLS0tIGdydWIyLm9yZy9pbmNsdWRlL2dydWIvcGNfcGFy
dGl0aW9uLmgJMjAwNy0wNy0yMSAyMDozMjoyMi4wMDAwMDAwMDAgLTAzMDAKKysrIGdydWIyL2lu
Y2x1ZGUvZ3J1Yi9wY19wYXJ0aXRpb24uaAkyMDA4LTA2LTI5IDIyOjEzOjM4LjAwMDAwMDAwMCAt
MDMwMApAQCAtMTgyLDYgKzE4Miw5IEBACiAKICAgLyogVGhlIG9mZnNldCBvZiB0aGUgZXh0ZW5k
ZWQgcGFydGl0aW9uLiAgKi8KICAgdW5zaWduZWQgbG9uZyBleHRfb2Zmc2V0OworCisgIC8qIFBh
cnRpdGlvbiBlbnRyeS4gKi8KKyAgc3RydWN0IGdydWJfcGNfcGFydGl0aW9uX2VudHJ5IGU7CiB9
OwogCiBzdGF0aWMgaW5saW5lIGludApkaWZmIC1ydSBncnViMi5vcmcvbG9hZGVyL2kzODYvcGMv
Y2hhaW5sb2FkZXIuYyBncnViMi9sb2FkZXIvaTM4Ni9wYy9jaGFpbmxvYWRlci5jCi0tLSBncnVi
Mi5vcmcvbG9hZGVyL2kzODYvcGMvY2hhaW5sb2FkZXIuYwkyMDA3LTA5LTAzIDE3OjEwOjE5LjAw
MDAwMDAwMCAtMDMwMAorKysgZ3J1YjIvbG9hZGVyL2kzODYvcGMvY2hhaW5sb2FkZXIuYwkyMDA4
LTA2LTI5IDIyOjUwOjUwLjAwMDAwMDAwMCAtMDMwMApAQCAtMzEsNiArMzEsNyBAQAogI2luY2x1
ZGUgPGdydWIvbWFjaGluZS9tZW1vcnkuaD4KICNpbmNsdWRlIDxncnViL3Jlc2N1ZS5oPgogI2lu
Y2x1ZGUgPGdydWIvZGwuaD4KKyNpbmNsdWRlIDxncnViL3BjX3BhcnRpdGlvbi5oPgogCiBzdGF0
aWMgZ3J1Yl9kbF90IG15X21vZDsKIHN0YXRpYyBpbnQgYm9vdF9kcml2ZTsKQEAgLTEwMywxMCAr
MTA0LDExIEBACiAKIAkgIGlmIChwKQogCSAgICB7Ci0JICAgICAgZ3J1Yl9kaXNrX3JlYWQgKGRp
c2ssIHAtPm9mZnNldCwgNDQ2LCA2NCwKLQkJCSAgICAgIChjaGFyICopIEdSVUJfTUVNT1JZX01B
Q0hJTkVfUEFSVF9UQUJMRV9BRERSKTsKLQkgICAgICBwYXJ0X2FkZHIgPSAodm9pZCAqKSAoR1JV
Ql9NRU1PUllfTUFDSElORV9QQVJUX1RBQkxFX0FERFIKLQkJCQkgICAgKyAocC0+aW5kZXggPDwg
NCkpOworCSAgICAgIHN0cnVjdCBncnViX3BjX3BhcnRpdGlvbiAqcGNkYXRhID0gcC0+ZGF0YTsK
KwkgICAgICBncnViX21lbWNweSgodm9pZCAqKSBHUlVCX01FTU9SWV9NQUNISU5FX1BBUlRfVEFC
TEVfQUREUiwKKwkJCSAgKHZvaWQgKikgJnBjZGF0YS0+ZSwKKwkJCSAgc2l6ZW9mKHN0cnVjdCBn
cnViX3BjX3BhcnRpdGlvbl9lbnRyeSkpOworCSAgICAgIHBhcnRfYWRkciA9ICh2b2lkICopIChH
UlVCX01FTU9SWV9NQUNISU5FX1BBUlRfVEFCTEVfQUREUik7CiAJICAgIH0KIAl9CiAKZGlmZiAt
cnUgZ3J1YjIub3JnL3BhcnRtYXAvcGMuYyBncnViMi9wYXJ0bWFwL3BjLmMKLS0tIGdydWIyLm9y
Zy9wYXJ0bWFwL3BjLmMJMjAwNy0wNy0yMSAyMDozMjozMC4wMDAwMDAwMDAgLTAzMDAKKysrIGdy
dWIyL3BhcnRtYXAvcGMuYwkyMDA4LTA2LTI5IDIyOjU1OjUwLjAwMDAwMDAwMCAtMDMwMApAQCAt
MTM1LDYgKzEzNSw4IEBACiAJICBwY2RhdGEuYnNkX3BhcnQgPSAtMTsKIAkgIHBjZGF0YS5kb3Nf
dHlwZSA9IGUtPnR5cGU7CiAJICBwY2RhdGEuYnNkX3R5cGUgPSAtMTsKKwkgIGdydWJfbWVtY3B5
KCZwY2RhdGEuZSwgZSwgc2l6ZW9mKHN0cnVjdCBncnViX3BjX3BhcnRpdGlvbl9lbnRyeSkpOwor
CSAgcGNkYXRhLmUuc3RhcnQgPSBncnViX2NwdV90b19sZTMyKHAub2Zmc2V0ICsgZ3J1Yl9sZV90
b19jcHUzMiAoZS0+c3RhcnQpKTsKIAogCSAgZ3J1Yl9kcHJpbnRmICgicGFydGl0aW9uIiwKIAkJ
CSJwYXJ0aXRpb24gJWQ6IGZsYWcgMHgleCwgdHlwZSAweCV4LCBzdGFydCAweCVsbHgsIGxlbiAw
eCVsbHhcbiIsCg==
------=_Part_9386_27426026.1214792904320--



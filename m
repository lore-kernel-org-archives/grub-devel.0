Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAPz3-0002Dm-P4
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 10:56:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAPz1-00027h-8O
	for grub-devel@gnu.org; Sat, 30 May 2009 10:56:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAPyw-0001xb-EK
	for grub-devel@gnu.org; Sat, 30 May 2009 10:56:26 -0400
Received: from [199.232.76.173] (port=35152 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAPyw-0001xN-89
	for grub-devel@gnu.org; Sat, 30 May 2009 10:56:22 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:46711)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAPyv-0000UI-ML
	for grub-devel@gnu.org; Sat, 30 May 2009 10:56:21 -0400
Received: by fxm17 with SMTP id 17so7414239fxm.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 07:56:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=05Sg/6qA28Oi/vT1AkGayevJ1QqkjpdTI3diLH4QFQQ=;
	b=hYDlavKasQIWbvlQRXFwGFvt+WRJP9CD4r3u+7u6USaFY1165ZHzHK0tYsRlxfO4+8
	Z3g4S58fM2fKxzxUE+nuIM+vdx1U6bPnENsCtWdEU0+MSqJZYLYt2AIQaWNDoYTeHPq7
	lxCd36j5BA140dayEmRHjUUOJF5XOLIFMNiOY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=G/qxTkMhh5z5p7JiPKDHA0EyPuxogWOGIOwplGNWqwRd9HeCpm34FJcVU82S++XR2Q
	nj3a3GAbWprlBsU7YrlE65LDb2fMYN6PVVc6nTMDhMRijj7D5c/GJ4BoMaKjvNceiEQf
	eW54pvroD924+oZFyGCrtfciII9Oetkx5nWNI=
MIME-Version: 1.0
Received: by 10.204.76.129 with SMTP id c1mr3592933bkk.9.1243695380652; Sat, 
	30 May 2009 07:56:20 -0700 (PDT)
Date: Sat, 30 May 2009 16:56:20 +0200
Message-ID: <d7ead6de0905300756v49801aecle5153c051332f952@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636458d305f6501046b226567
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 10/18] sections names in Mach-O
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
X-List-Received-Date: Sat, 30 May 2009 14:56:27 -0000

--001636458d305f6501046b226567
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Section names in Mach-O are of form "SEGMENT, SECTION".

-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636458d305f6501046b226567
Content-Type: text/x-patch; charset=US-ASCII; name="10_section.diff"
Content-Disposition: attachment; filename="10_section.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcg47x90

ZGlmZiAtLWdpdCBhL2VmaWVtdS9ydW50aW1lL2VmaWVtdS5jIGIvZWZpZW11L3J1bnRpbWUvZWZp
ZW11LmMKaW5kZXggNzExODgxMy4uMTg5ZjUwMiAxMDA2NDQKLS0tIGEvZWZpZW11L3J1bnRpbWUv
ZWZpZW11LmMKKysrIGIvZWZpZW11L3J1bnRpbWUvZWZpZW11LmMKQEAgLTQwLDE4ICs0MCwyMyBA
QCBncnViX2VmaV9zdGF0dXNfdAogZWZpZW11X3NldF93YWtldXBfdGltZSAoZ3J1Yl9lZmlfYm9v
bGVhbl90IGVuYWJsZWQsCiAJCQlncnViX2VmaV90aW1lX3QgKnRpbWUpOwogCisjaWZkZWYgQVBQ
TEVfQ0MKKyNkZWZpbmUgUEhZU0lDQUxfQVRUUklCVVRFIF9fYXR0cmlidXRlX18gKChzZWN0aW9u
KCJfdGV4dC1waHlzaWNhbCwgX3RleHQtcGh5c2ljYWwiKSkpOworI2Vsc2UKKyNkZWZpbmUgUEhZ
U0lDQUxfQVRUUklCVVRFIF9fYXR0cmlidXRlX18gKChzZWN0aW9uKCIudGV4dC1waHlzaWNhbCIp
KSk7CisjZW5kaWYKIAogZ3J1Yl9lZmlfc3RhdHVzX3QKIGVmaWVtdV9zZXRfdmlydHVhbF9hZGRy
ZXNzX21hcCAoZ3J1Yl9lZmlfdWludG5fdCBtZW1vcnlfbWFwX3NpemUsCiAJCQkJZ3J1Yl9lZmlf
dWludG5fdCBkZXNjcmlwdG9yX3NpemUsCiAJCQkJZ3J1Yl9lZmlfdWludDMyX3QgZGVzY3JpcHRv
cl92ZXJzaW9uLAogCQkJCWdydWJfZWZpX21lbW9yeV9kZXNjcmlwdG9yX3QgKnZpcnR1YWxfbWFw
KQotICBfX2F0dHJpYnV0ZV9fICgoc2VjdGlvbigiLnRleHQtcGh5c2ljYWwiKSkpOworICBQSFlT
SUNBTF9BVFRSSUJVVEU7CiAKIGdydWJfZWZpX3N0YXR1c190CiBlZmllbXVfY29udmVydF9wb2lu
dGVyIChncnViX2VmaV91aW50bl90IGRlYnVnX2Rpc3Bvc2l0aW9uLCAKIAkJCXZvaWQgKiphZGRy
ZXNzKQotICBfX2F0dHJpYnV0ZV9fICgoc2VjdGlvbigiLnRleHQtcGh5c2ljYWwiKSkpOworICBQ
SFlTSUNBTF9BVFRSSUJVVEU7CiAKIGdydWJfZWZpX3N0YXR1c190CiBlZmllbXVfZ2V0X3Zhcmlh
YmxlIChncnViX2VmaV9jaGFyMTZfdCAqdmFyaWFibGVfbmFtZSwKQEAgLTg0LDE3ICs4OSwxNyBA
QCBFRklfRlVOQyAoZWZpZW11X3NldF92aXJ0dWFsX2FkZHJlc3NfbWFwKSAoZ3J1Yl9lZmlfdWlu
dG5fdCwKIAkJCQkJICAgICAgZ3J1Yl9lZmlfdWludG5fdCwKIAkJCQkJICAgICAgZ3J1Yl9lZmlf
dWludDMyX3QsCiAJCQkJCSAgICAgIGdydWJfZWZpX21lbW9yeV9kZXNjcmlwdG9yX3QgKikKLSAg
X19hdHRyaWJ1dGVfXyAoKHNlY3Rpb24oIi50ZXh0LXBoeXNpY2FsIikpKTsKKyAgICAgUEhZU0lD
QUxfQVRUUklCVVRFOwogZ3J1Yl9lZmlfc3RhdHVzX3QKIEVGSV9GVU5DIChlZmllbXVfY29udmVy
dF9wb2ludGVyKSAoZ3J1Yl9lZmlfdWludG5fdCBkZWJ1Z19kaXNwb3NpdGlvbiwgCiAJCQkJICAg
ICAgdm9pZCAqKmFkZHJlc3MpCi0gIF9fYXR0cmlidXRlX18gKChzZWN0aW9uKCIudGV4dC1waHlz
aWNhbCIpKSk7CisgICAgIFBIWVNJQ0FMX0FUVFJJQlVURTsKIHN0YXRpYyBncnViX3VpbnQzMl90
CiBlZmllbXVfZ2V0Y3JjMzIgKGdydWJfdWludDMyX3QgY3JjLCB2b2lkICpidWYsIGludCBzaXpl
KQotICAgICBfX2F0dHJpYnV0ZV9fICgoc2VjdGlvbigiLnRleHQtcGh5c2ljYWwiKSkpOworICAg
ICBQSFlTSUNBTF9BVFRSSUJVVEU7CiBzdGF0aWMgdm9pZAogaW5pdF9jcmMzMl90YWJsZSAodm9p
ZCkKLSAgX19hdHRyaWJ1dGVfXyAoKHNlY3Rpb24oIi50ZXh0LXBoeXNpY2FsIikpKTsKKyAgICAg
UEhZU0lDQUxfQVRUUklCVVRFOwogCQkJICAgICAKIC8qCiAgIFRoZSBsb2cuIEl0J3MgdXNlZCB3
aGVuIGV4YW1pbmluZyBtZW1vcnkgZHVtcApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2RsLmgg
Yi9pbmNsdWRlL2dydWIvZGwuaAppbmRleCA1NWY1ZDRlLi44OTRkYTFkIDEwMDY0NAotLS0gYS9p
bmNsdWRlL2dydWIvZGwuaAorKysgYi9pbmNsdWRlL2dydWIvZGwuaApAQCAtNDAsMTEgKzQwLDE5
IEBAIGdydWJfIyNuYW1lIyNfZmluaSAodm9pZCkgeyBncnViX21vZF9maW5pICgpOyB9IFwKIHN0
YXRpYyB2b2lkIFwKIGdydWJfbW9kX2ZpbmkgKHZvaWQpCiAKKyNpZmRlZiBBUFBMRV9DQworI2Rl
ZmluZSBHUlVCX01PRF9OQU1FKG5hbWUpCVwKK3N0YXRpYyBjaGFyIGdydWJfbW9kbmFtZVtdIF9f
YXR0cmlidXRlX18gKChzZWN0aW9uICgiX21vZG5hbWUsIF9tb2RuYW1lIiksIHVzZWQpKSA9ICNu
YW1lOworCisjZGVmaW5lIEdSVUJfTU9EX0RFUChuYW1lKQlcCitfX2FzbV9fICgiLnNlY3Rpb24g
X21vZGRlcHMsIF9tb2RkZXBzXG4uYXNjaXogXCIiICNuYW1lICJcIlxuIikKKyNlbHNlCiAjZGVm
aW5lIEdSVUJfTU9EX05BTUUobmFtZSkJXAogX19hc21fXyAoIi5zZWN0aW9uIC5tb2RuYW1lXG4u
YXNjaXogXCIiICNuYW1lICJcIlxuIikKIAogI2RlZmluZSBHUlVCX01PRF9ERVAobmFtZSkJXAog
X19hc21fXyAoIi5zZWN0aW9uIC5tb2RkZXBzXG4uYXNjaXogXCIiICNuYW1lICJcIlxuIikKKyNl
bmRpZgogCiBzdHJ1Y3QgZ3J1Yl9kbF9zZWdtZW50CiB7Cg==
--001636458d305f6501046b226567--



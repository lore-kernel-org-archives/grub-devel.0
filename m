Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MewUu-0001kj-VR
	for mharc-grub-devel@gnu.org; Sat, 22 Aug 2009 15:43:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MewUt-0001jL-3P
	for grub-devel@gnu.org; Sat, 22 Aug 2009 15:43:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MewUo-0001gW-6n
	for grub-devel@gnu.org; Sat, 22 Aug 2009 15:43:30 -0400
Received: from [199.232.76.173] (port=37724 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MewUo-0001gS-0G
	for grub-devel@gnu.org; Sat, 22 Aug 2009 15:43:26 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:54071)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MewUn-0007Lg-E5
	for grub-devel@gnu.org; Sat, 22 Aug 2009 15:43:25 -0400
Received: by ewy7 with SMTP id 7so1454773ewy.31
	for <grub-devel@gnu.org>; Sat, 22 Aug 2009 12:43:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=l936VzplWfMtkpSLABDtGVMw/NP9ajZosrnaB8lPomI=;
	b=u7+6Bhobn+w/y+eEN6X+QUDdEcOKfdHVQ+VpGNb8jaGyP2wxb2YB4+aWFab5503a5Y
	bK8+3ts7ceuk13aRyXJ/WtaXu5gL2rG1WvEgCRumrK08lDszLWWIvSjqpB5dH1gDqxqG
	RGyjXWy6rSCPwUVLAkD4WHB/ckqP9tDXfhOMI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=bUzjbmeyoJZzPKfiXEzIGWI0fvc4ACMPp+gn/+iPG7MfDBD4pHQM/0i/yNtSwOSmTM
	VHC2pz+dDPb0RDqtch3GkAM5o0J3JXzH3O6sFGXarRBZLNZEAvS0YHaTe710x1OeFrps
	3kb0y4Y431N19k0+IzEEzlZEezgY3dZPJ71yw=
MIME-Version: 1.0
Received: by 10.210.27.8 with SMTP id a8mr2704330eba.90.1250970204373; Sat, 22 
	Aug 2009 12:43:24 -0700 (PDT)
Date: Sat, 22 Aug 2009 21:43:24 +0200
Message-ID: <d7ead6de0908221243k61235abbw46ee870aae6b019@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174bde2ca805b10471c032c3
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Fix hfsplus.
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
X-List-Received-Date: Sat, 22 Aug 2009 19:43:31 -0000

--0015174bde2ca805b10471c032c3
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. In multiple places hfsplus aborts if read_file returns 0. But
in this case grub_error isn't set so the errors aren't propagated.
Here is fix.

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0015174bde2ca805b10471c032c3
Content-Type: text/plain; charset=US-ASCII; name="hfsplus.diff"
Content-Disposition: attachment; filename="hfsplus.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fyorcbj50

ZGlmZiAtLWdpdCBhL2ZzL2hmc3BsdXMuYyBiL2ZzL2hmc3BsdXMuYwppbmRleCAzMWJiNTQwLi41
ZTBhYjA5IDEwMDY0NAotLS0gYS9mcy9oZnNwbHVzLmMKKysrIGIvZnMvaGZzcGx1cy5jCkBAIC00
NjksOSArNDY5LDkgQEAgZ3J1Yl9oZnNwbHVzX21vdW50IChncnViX2Rpc2tfdCBkaXNrKQogICAg
IGdydWJfYmVfdG9fY3B1NjQgKGRhdGEtPnZvbGhlYWRlci5leHRlbnRzX2ZpbGUuc2l6ZSk7CiAK
ICAgLyogUmVhZCB0aGUgZXNzZW50aWFsIGluZm9ybWF0aW9uIGFib3V0IHRoZSB0cmVlcy4gICov
Ci0gIGlmICghIGdydWJfaGZzcGx1c19yZWFkX2ZpbGUgKCZkYXRhLT5jYXRhbG9nX3RyZWUuZmls
ZSwgMCwKLQkJCQlzaXplb2YgKHN0cnVjdCBncnViX2hmc3BsdXNfYnRub2RlKSwKLQkJCQlzaXpl
b2YgKGhlYWRlciksIChjaGFyICopICZoZWFkZXIpKQorICBpZiAoZ3J1Yl9oZnNwbHVzX3JlYWRf
ZmlsZSAoJmRhdGEtPmNhdGFsb2dfdHJlZS5maWxlLCAwLAorCQkJICAgICAgc2l6ZW9mIChzdHJ1
Y3QgZ3J1Yl9oZnNwbHVzX2J0bm9kZSksCisJCQkgICAgICBzaXplb2YgKGhlYWRlciksIChjaGFy
ICopICZoZWFkZXIpIDw9IDApCiAgICAgZ290byBmYWlsOwogCiAgIGRhdGEtPmNhdGFsb2dfdHJl
ZS5yb290ID0gZ3J1Yl9iZV90b19jcHUzMiAoaGVhZGVyLnJvb3QpOwpAQCAtNDc5LDE1ICs0Nzks
MTUgQEAgZ3J1Yl9oZnNwbHVzX21vdW50IChncnViX2Rpc2tfdCBkaXNrKQogICBkYXRhLT5jYXNl
X3NlbnNpdGl2ZSA9ICgobWFnaWMgPT0gR1JVQl9IRlNQTFVTWF9NQUdJQykgJiYKIAkJCSAgKGhl
YWRlci5rZXlfY29tcGFyZSA9PSBHUlVCX0hGU1BMVVNYX0JJTkFSWUNPTVBBUkUpKTsKIAotICBp
ZiAoISBncnViX2hmc3BsdXNfcmVhZF9maWxlICgmZGF0YS0+ZXh0b3ZlcmZsb3dfdHJlZS5maWxl
LCAwLAotCQkJCXNpemVvZiAoc3RydWN0IGdydWJfaGZzcGx1c19idG5vZGUpLAotCQkJCXNpemVv
ZiAoaGVhZGVyKSwgKGNoYXIgKikgJmhlYWRlcikpCisgIGlmIChncnViX2hmc3BsdXNfcmVhZF9m
aWxlICgmZGF0YS0+ZXh0b3ZlcmZsb3dfdHJlZS5maWxlLCAwLAorCQkJICAgICAgc2l6ZW9mIChz
dHJ1Y3QgZ3J1Yl9oZnNwbHVzX2J0bm9kZSksCisJCQkgICAgICBzaXplb2YgKGhlYWRlciksIChj
aGFyICopICZoZWFkZXIpIDw9IDApCiAgICAgZ290byBmYWlsOwogCiAgIGRhdGEtPmV4dG92ZXJm
bG93X3RyZWUucm9vdCA9IGdydWJfYmVfdG9fY3B1MzIgKGhlYWRlci5yb290KTsKIAotICBpZiAo
ISBncnViX2hmc3BsdXNfcmVhZF9maWxlICgmZGF0YS0+ZXh0b3ZlcmZsb3dfdHJlZS5maWxlLCAw
LCAwLAotCQkJCXNpemVvZiAobm9kZSksIChjaGFyICopICZub2RlKSkKKyAgaWYgKGdydWJfaGZz
cGx1c19yZWFkX2ZpbGUgKCZkYXRhLT5leHRvdmVyZmxvd190cmVlLmZpbGUsIDAsIDAsCisJCQkg
ICAgICBzaXplb2YgKG5vZGUpLCAoY2hhciAqKSAmbm9kZSkgPD0gMCkKICAgICBnb3RvIGZhaWw7
CiAKICAgZGF0YS0+ZXh0b3ZlcmZsb3dfdHJlZS5yb290ID0gZ3J1Yl9iZV90b19jcHUzMiAoaGVh
ZGVyLnJvb3QpOwpAQCAtNjA4LDEwICs2MDgsMTAgQEAgZ3J1Yl9oZnNwbHVzX2J0cmVlX2l0ZXJh
dGVfbm9kZSAoc3RydWN0IGdydWJfaGZzcGx1c19idHJlZSAqYnRyZWUsCiAgICAgICBpZiAoISBm
aXJzdF9ub2RlLT5uZXh0KQogCWJyZWFrOwogCi0gICAgICBpZiAoISBncnViX2hmc3BsdXNfcmVh
ZF9maWxlICgmYnRyZWUtPmZpbGUsIDAsCi0JCQkJICAgIChncnViX2JlX3RvX2NwdTMyIChmaXJz
dF9ub2RlLT5uZXh0KQotCQkJCSAgICAgKiBidHJlZS0+bm9kZXNpemUpLAotCQkJCSAgICBidHJl
ZS0+bm9kZXNpemUsIGNub2RlKSkKKyAgICAgIGlmIChncnViX2hmc3BsdXNfcmVhZF9maWxlICgm
YnRyZWUtPmZpbGUsIDAsCisJCQkJICAoZ3J1Yl9iZV90b19jcHUzMiAoZmlyc3Rfbm9kZS0+bmV4
dCkKKwkJCQkgICAqIGJ0cmVlLT5ub2Rlc2l6ZSksCisJCQkJICBidHJlZS0+bm9kZXNpemUsIGNu
b2RlKSA8PSAwKQogCXJldHVybiAxOwogCiAgICAgICAvKiBEb24ndCBza2lwIGFueSByZWNvcmQg
aW4gdGhlIG5leHQgaXRlcmF0aW9uLiAgKi8KQEAgLTY0NywxMiArNjQ3LDEyIEBAIGdydWJfaGZz
cGx1c19idHJlZV9zZWFyY2ggKHN0cnVjdCBncnViX2hmc3BsdXNfYnRyZWUgKmJ0cmVlLAogICAg
ICAgaW50IG1hdGNoID0gMDsKIAogICAgICAgLyogUmVhZCBhIG5vZGUuICAqLwotICAgICAgaWYg
KCEgZ3J1Yl9oZnNwbHVzX3JlYWRfZmlsZSAoJmJ0cmVlLT5maWxlLCAwLAotCQkJCSAgICAobG9u
ZyljdXJybm9kZSAqIChsb25nKWJ0cmVlLT5ub2Rlc2l6ZSwKLQkJCQkgICAgYnRyZWUtPm5vZGVz
aXplLCAoY2hhciAqKSBub2RlKSkKKyAgICAgIGlmIChncnViX2hmc3BsdXNfcmVhZF9maWxlICgm
YnRyZWUtPmZpbGUsIDAsCisJCQkJICAobG9uZyljdXJybm9kZSAqIChsb25nKWJ0cmVlLT5ub2Rl
c2l6ZSwKKwkJCQkgIGJ0cmVlLT5ub2Rlc2l6ZSwgKGNoYXIgKikgbm9kZSkgPD0gMCkKIAl7CiAJ
ICBncnViX2ZyZWUgKG5vZGUpOwotCSAgcmV0dXJuIGdydWJfZXJybm87CisJICByZXR1cm4gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCAiQ291bGRuJ3QgcmVhZCBpLW5vZGUuIik7CiAJfQog
CiAgICAgICBub2RlZGVzYyA9IChzdHJ1Y3QgZ3J1Yl9oZnNwbHVzX2J0bm9kZSAqKSBub2RlOwo=
--0015174bde2ca805b10471c032c3--



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MELQH-0007uZ-KN
	for mharc-grub-devel@gnu.org; Wed, 10 Jun 2009 06:52:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MELQE-0007rA-SI
	for grub-devel@gnu.org; Wed, 10 Jun 2009 06:52:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MELQ9-0007lx-OC
	for grub-devel@gnu.org; Wed, 10 Jun 2009 06:52:45 -0400
Received: from [199.232.76.173] (port=35623 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MELQ9-0007lk-56
	for grub-devel@gnu.org; Wed, 10 Jun 2009 06:52:41 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:62162)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MELQ8-00024H-En
	for grub-devel@gnu.org; Wed, 10 Jun 2009 06:52:40 -0400
Received: by fxm17 with SMTP id 17so809468fxm.42
	for <grub-devel@gnu.org>; Wed, 10 Jun 2009 03:52:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=FAE/8QrwAHLphpv5SPIp9pwePc3Ro1jA2PofT3YFcPw=;
	b=BDkakh3hyAa0T95r7PgskFy9KnxLI0+c46zv/hgOgGAtlxK1dkimSe9YvNbyGt2fsm
	B5OmBFCK7T6bhbt18Tlla8PiyprV7G/FI/QsFlLJc/xkTifRL0TJ3wtjfbTbv8prOjCV
	c9c/jBQ0svGKDp1HWz/Wlyi1CXoKed8Qa+sxA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=N53wzbL3wBgbtDGvDSICA2llyWMoUr1aywlmGFcheKk2lyibALMtDjCMIFo8E9bk1b
	eY13/bAl7bX+lSUttXFdTlYHpBuvq36L7WjDVQEBowBq01fBpXedx3d7CbpxOOrAPUS6
	W4++J4OjauyhDl+fufoaUwdNgM0EeksktjuUo=
MIME-Version: 1.0
Received: by 10.204.103.209 with SMTP id l17mr1163070bko.152.1244631159395; 
	Wed, 10 Jun 2009 03:52:39 -0700 (PDT)
Date: Wed, 10 Jun 2009 12:52:39 +0200
Message-ID: <d7ead6de0906100352v2d2a43e1y5e4fb4671b72cf51@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e6d9a0f521d752046bfc46d1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] more scripting fixes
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
X-List-Received-Date: Wed, 10 Jun 2009 10:52:47 -0000

--0016e6d9a0f521d752046bfc46d1
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. I discovered that the lines like
echo \"hello\"
and
echo "a
b"
weren't parsed correctly.
Here is a fix. I have tested it throughly yet

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0016e6d9a0f521d752046bfc46d1
Content-Type: text/x-patch; charset=US-ASCII; name="script.diff"
Content-Disposition: attachment; filename="script.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvrx8fmk0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCAzZWI0YmZkLi40YjNiZjc1
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsMTEgQEAK
KzIwMDktMDYtMTAgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KKwor
CUZpeCBoYW5kbGluZyBvZiBzdHJpbmcgbGlrZSBcImhlbGxvXCIgYW5kICJhCisJYiIKKworCSog
c2NyaXB0L3NoL2xleGVyLmMgKGNoZWNrX3RleHRzdGF0ZSk6IGFjY2VwdCBHUlVCX1BBUlNFUl9T
VEFURV9FU0MKKwkoZ3J1Yl9zY3JpcHRfeXlsZXgpOiBmaXggcGFyc2luZyBvZiBxdW90aW5nLCBl
c2NhcGluZyBhbmQgbmV3bGluZQorCiAyMDA5LTA2LTA5ICBNaWNoZWwgSGVybWllciAgPG1pY2hl
bC5oZXJtaWVyQGdtYWlsLmNvbT4KIAogCSogZnMvaTM4Ni9wYy9weGUuYyAoZ3J1Yl9weGVmc19y
ZWFkKTogRml4IHJldHVybmVkIHZhbHVlcy4KZGlmZiAtLWdpdCBhL3NjcmlwdC9zaC9sZXhlci5j
IGIvc2NyaXB0L3NoL2xleGVyLmMKaW5kZXggM2VjNzgyNy4uNzg0YmI3OSAxMDA2NDQKLS0tIGEv
c2NyaXB0L3NoL2xleGVyLmMKKysrIGIvc2NyaXB0L3NoL2xleGVyLmMKQEAgLTM5LDYgKzM5LDcg
QEAgc3RhdGljIGludAogY2hlY2tfdGV4dHN0YXRlIChncnViX3BhcnNlcl9zdGF0ZV90IHN0YXRl
KQogewogICByZXR1cm4gKHN0YXRlID09IEdSVUJfUEFSU0VSX1NUQVRFX1RFWFQKKwkgIHx8IHN0
YXRlID09IEdSVUJfUEFSU0VSX1NUQVRFX0VTQwogCSAgfHwgc3RhdGUgPT0gR1JVQl9QQVJTRVJf
U1RBVEVfUVVPVEUKIAkgIHx8IHN0YXRlID09IEdSVUJfUEFSU0VSX1NUQVRFX0RRVU9URSk7CiB9
CkBAIC0xNTUsMTggKzE1NiwyMCBAQCBncnViX3NjcmlwdF95eWxleCAodW5pb24gWVlTVFlQRSAq
eXlsdmFsLCBzdHJ1Y3QgZ3J1Yl9wYXJzZXJfcGFyYW0gKnBhcnNlc3RhdGUpCiAgICAgICByZXR1
cm4gdG9rZW47CiAgICAgfQogCi0gIGZvciAoOyEgc3RhdGUtPmRvbmUgJiYgKCpzdGF0ZS0+c2Ny
aXB0IHx8IGZpcnN0cnVuKTsgZmlyc3RydW4gPSAwKQorICBmb3IgKDshIHN0YXRlLT5kb25lOyBm
aXJzdHJ1biA9IDApCiAgICAgewogICAgICAgCiAgICAgICBpZiAoISAqc3RhdGUtPnNjcmlwdCkK
IAl7CiAJICAvKiBDaGVjayBpZiBtb3JlIHRva2VucyBhcmUgcmVxdWVzdGVkIGJ5IHRoZSBwYXJz
ZXIuICAqLwogCSAgaWYgKCgoc3RhdGUtPnJlZnMgJiYgISBwYXJzZXN0YXRlLT5lcnIpCi0JICAg
ICAgIHx8IHN0YXRlLT5zdGF0ZSA9PSBHUlVCX1BBUlNFUl9TVEFURV9FU0MpCisJICAgICAgIHx8
IHN0YXRlLT5zdGF0ZSA9PSBHUlVCX1BBUlNFUl9TVEFURV9FU0MKKwkgICAgICAgfHwgc3RhdGUt
PnN0YXRlID09IEdSVUJfUEFSU0VSX1NUQVRFX1FVT1RFCisJICAgICAgIHx8IHN0YXRlLT5zdGF0
ZSA9PSBHUlVCX1BBUlNFUl9TVEFURV9EUVVPVEUpCiAJICAgICAgJiYgc3RhdGUtPmdldGxpbmUp
CiAJICAgIHsKIAkgICAgICBpbnQgZG9leGl0ID0gMDsKLQkgICAgICB3aGlsZSAoIXN0YXRlLT5z
Y3JpcHQgfHwgISBncnViX3N0cmxlbiAoc3RhdGUtPnNjcmlwdCkpCisJICAgICAgd2hpbGUgKCEg
c3RhdGUtPnNjcmlwdCB8fCAhICpzdGF0ZS0+c2NyaXB0KQogCQl7CiAJCSAgZ3J1Yl9mcmVlIChz
dGF0ZS0+bmV3c2NyaXB0KTsKIAkJICBzdGF0ZS0+bmV3c2NyaXB0ID0gMDsKQEAgLTE4MiwxMSAr
MTg1LDE4IEBAIGdydWJfc2NyaXB0X3l5bGV4ICh1bmlvbiBZWVNUWVBFICp5eWx2YWwsIHN0cnVj
dCBncnViX3BhcnNlcl9wYXJhbSAqcGFyc2VzdGF0ZSkKIAkJYnJlYWs7CiAJICAgICAgZ3J1Yl9k
cHJpbnRmICgic2NyaXB0aW5nIiwgInRva2VuPWBcXG4nXG4iKTsKIAkgICAgICByZWNvcmRjaGFy
IChzdGF0ZSwgJ1xuJyk7Ci0JICAgICAgaWYgKHN0YXRlLT5zdGF0ZSAhPSBHUlVCX1BBUlNFUl9T
VEFURV9FU0MpCisJICAgICAgaWYgKHN0YXRlLT5zdGF0ZSAhPSBHUlVCX1BBUlNFUl9TVEFURV9F
U0MKKwkJICAmJiBzdGF0ZS0+c3RhdGUgIT0gR1JVQl9QQVJTRVJfU1RBVEVfRFFVT1RFCisJCSAg
JiYgc3RhdGUtPnN0YXRlICE9IEdSVUJfUEFSU0VSX1NUQVRFX1FVT1RFKQogCQl7CiAJCSAgc3Rh
dGUtPnRva2Vub25ob2xkID0gJ1xuJzsKIAkJICBicmVhazsKIAkJfQorCSAgICAgIGlmIChzdGF0
ZS0+c3RhdGUgPT0gR1JVQl9QQVJTRVJfU1RBVEVfRFFVT1RFCisJCSAgfHwgc3RhdGUtPnN0YXRl
ID09IEdSVUJfUEFSU0VSX1NUQVRFX1FVT1RFKQorCQl5eWx2YWwtPmFyZyA9IGdydWJfc2NyaXB0
X2FyZ19hZGQgKHBhcnNlc3RhdGUsIHl5bHZhbC0+YXJnLAorCQkJCQkJICAgR1JVQl9TQ1JJUFRf
QVJHX1RZUEVfU1RSLAorCQkJCQkJICAgIlxuIik7CiAJICAgIH0KIAkgIGVsc2UKIAkgICAgewpA
QCAtMTk5LDggKzIwOSw5IEBAIGdydWJfc2NyaXB0X3l5bGV4ICh1bmlvbiBZWVNUWVBFICp5eWx2
YWwsIHN0cnVjdCBncnViX3BhcnNlcl9wYXJhbSAqcGFyc2VzdGF0ZSkKIAkgICAgfQogCX0KIAot
ICAgICAgbmV3c3RhdGUgPSBncnViX3BhcnNlcl9jbWRsaW5lX3N0YXRlIChzdGF0ZS0+c3RhdGUs
ICpzdGF0ZS0+c2NyaXB0LCAmdXNlKTsKLSAgICAgIAorICAgICAgbmV3c3RhdGUgPSBncnViX3Bh
cnNlcl9jbWRsaW5lX3N0YXRlIChzdGF0ZS0+c3RhdGUsICpzdGF0ZS0+c2NyaXB0LCAKKwkJCQkJ
ICAgICZ1c2UpOworCiAgICAgICAvKiBDaGVjayBpZiBpdCBpcyBhIHRleHQuICAqLwogICAgICAg
aWYgKGNoZWNrX3RleHRzdGF0ZSAobmV3c3RhdGUpKQogCXsKQEAgLTI3MCw3ICsyODEsOSBAQCBn
cnViX3NjcmlwdF95eWxleCAodW5pb24gWVlTVFlQRSAqeXlsdmFsLCBzdHJ1Y3QgZ3J1Yl9wYXJz
ZXJfcGFyYW0gKnBhcnNlc3RhdGUpCiAJCSB3aGVuIGEgc3BlY2lhbCB0b2tlbiB3YXMgZm91bmQu
ICBJdCB3aWxsIGJlIHJlY29nbml6ZWQKIAkJIG5leHQgdGltZSB3aGVuIHRoaXMgZnVuY3Rpb24g
aXMgY2FsbGVkLiAgKi8KIAkgICAgICBpZiAobmV3c3RhdGUgPT0gR1JVQl9QQVJTRVJfU1RBVEVf
VEVYVAotCQkgICYmIHN0YXRlLT5zdGF0ZSAhPSBHUlVCX1BBUlNFUl9TVEFURV9FU0MpCisJCSAg
JiYgc3RhdGUtPnN0YXRlICE9IEdSVUJfUEFSU0VSX1NUQVRFX0VTQworCQkgICYmIHN0YXRlLT5z
dGF0ZSAhPSBHUlVCX1BBUlNFUl9TVEFURV9RVU9URQorCQkgICYmIHN0YXRlLT5zdGF0ZSAhPSBH
UlVCX1BBUlNFUl9TVEFURV9EUVVPVEUpCiAJCXsKIAkJICBpbnQgYnJlYWtvdXQgPSAwOwogCQkg
IAo=
--0016e6d9a0f521d752046bfc46d1--



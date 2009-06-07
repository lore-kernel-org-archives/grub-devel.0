Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDNCN-0002DU-2U
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 14:34:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDNCL-0002DP-QO
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:34:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDNCH-0002Bv-Dh
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:34:25 -0400
Received: from [199.232.76.173] (port=51970 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDNCH-0002Bs-Be
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:34:21 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:50766)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oliver.henshaw@gmail.com>) id 1MDNCG-000585-Ck
	for grub-devel@gnu.org; Sun, 07 Jun 2009 14:34:21 -0400
Received: by ewy6 with SMTP id 6so5561433ewy.42
	for <grub-devel@gnu.org>; Sun, 07 Jun 2009 11:34:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=exHiPy614yzNonPZx9fNLdE3+GI+GmXrWno1W8ZH35c=;
	b=UOmnw9F3J0B4jUGUp7G6jhkkzwzW0hMsEW1ZYRmBayK0p1AfPiuWSA7QtTt7+SZd5Q
	fZa5xVbQT7IbMorUiccPRzQIk9CVUfnMPAqV8ALh9+JDWJoC/KXQw4ByqUT5FkFBTvdO
	++AZpWC6jgJjmRtjdimdK1/sOLDt2z60i2nGw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=Xd0KVDvq+aNZ0gVs8yTxMiB03K5xfjx2EoSPCsnbaMvdPrc4fxrNET+zE2x1Mw6wX5
	BFdNclvjgrtm26ityU6oDX4mxb4wbq6we1MUqm/LoPb6saJazm7kOoR5UpiQFvJMN++1
	WZpodepY+u1pYFRfWY5k7T56IsP8t3FX1fiL8=
MIME-Version: 1.0
Received: by 10.216.29.66 with SMTP id h44mr1997898wea.136.1244399655571; Sun, 
	07 Jun 2009 11:34:15 -0700 (PDT)
Date: Sun, 7 Jun 2009 19:34:15 +0100
Message-ID: <6d6c12960906071134g672e57bdl1daa3116b5ab22b5@mail.gmail.com>
From: Oliver Henshaw <oliver.henshaw@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=0016e6de01196dd072046bc65f48
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 3/4] Check usb programming interface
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
X-List-Received-Date: Sun, 07 Jun 2009 18:34:25 -0000

--0016e6de01196dd072046bc65f48
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit



--0016e6de01196dd072046bc65f48
Content-Type: application/octet-stream; name=usb-check-interface
Content-Disposition: attachment; filename=usb-check-interface
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvo3ezgy0

Q2hhbmdlbG9nOgoJKiBidXMvdXNiL29oY2kuYzogQ2hlY2sgcHJvZ3JhbW1pbmcgaW50ZXJmYWNl
IGlzIG9oY2kuIEFkZCBncnViX2RwcmludGYgZm9yIHN5bW1ldHJ5IAoJCQkgIHdpdGggYnVzL3Vz
Yi91aGNpLmMuCgkqIGJ1cy91c2IvdWhjaS5jOiBDaGVjayBwcm9ncmFtbWluZyBpbnRlcmZhY2Ug
aXMgdWhjaS4gQWRkIGludGVyZiB2YXJpYWJsZSBmb3IgCgkJCSAgUHJvZ3JhbW1pbmcgSW50ZXJm
YWNlLiBQcmludCBpbnRlcmZhY2Ugd2l0aCBjbGFzcy9zdWJjbGFzcy4KLS0tCiBidXMvdXNiL29o
Y2kuYyB8ICAgIDUgKysrKy0KIGJ1cy91c2IvdWhjaS5jIHwgICAgOCArKysrKy0tLQogMiBmaWxl
cyBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpJbmRleDogZ3J1YjIv
YnVzL3VzYi9vaGNpLmMKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PQotLS0gZ3J1YjIub3JpZy9idXMvdXNiL29oY2kuYwor
KysgZ3J1YjIvYnVzL3VzYi9vaGNpLmMKQEAgLTEzMyw3ICsxMzMsNyBAQCBncnViX29oY2lfcGNp
X2l0ZXIgKGludCBidXMsIGludCBkZXZpY2UsCiAgIGNsYXNzID4+PSAyNDsKIAogICAvKiBJZiB0
aGlzIGlzIG5vdCBhbiBPSENJIGNvbnRyb2xsZXIsIGp1c3QgcmV0dXJuLiAgKi8KLSAgaWYgKGNs
YXNzICE9IDB4MGMgfHwgc3ViY2xhc3MgIT0gMHgwMykKKyAgaWYgKGNsYXNzICE9IDB4MGMgfHwg
c3ViY2xhc3MgIT0gMHgwMyB8fCBpbnRlcmYgIT0gMHgxMCkKICAgICByZXR1cm4gMDsKIAogICAv
KiBEZXRlcm1pbmUgSU8gYmFzZSBhZGRyZXNzLiAgKi8KQEAgLTE1OSw2ICsxNTksOSBAQCBncnVi
X29oY2lfcGNpX2l0ZXIgKGludCBidXMsIGludCBkZXZpY2UsCiAgIC8qIFJlc2VydmUgbWVtb3J5
IGZvciB0aGUgSENDQS4gICovCiAgIG8tPmhjY2EgPSAoc3RydWN0IGdydWJfb2hjaV9oY2NhICop
IGdydWJfbWVtYWxpZ24gKDI1NiwgMjU2KTsKIAorICBncnViX2RwcmludGYgKCJvaGNpIiwgImNs
YXNzPTB4JTAyeCAweCUwMnggaW50ZXJmYWNlIDB4JTAyeCBiYXNlPTB4JXhcbiIsCisgCQljbGFz
cywgc3ViY2xhc3MsIGludGVyZiwgby0+aW9iYXNlKTsKKwogICAvKiBDaGVjayBpZiB0aGUgT0hD
SSByZXZpc2lvbiBpcyBhY3R1YWxseSAxLjAgYXMgc3VwcG9ydGVkLiAgKi8KICAgcmV2aXNpb24g
PSBncnViX29oY2lfcmVhZHJlZzMyIChvLCBHUlVCX09IQ0lfUkVHX1JFVklTSU9OKTsKICAgZ3J1
Yl9kcHJpbnRmICgib2hjaSIsICJPSENJIHJldmlzaW9uPTB4JTAyeFxuIiwgcmV2aXNpb24gJiAw
eEZGKTsKSW5kZXg6IGdydWIyL2J1cy91c2IvdWhjaS5jCj09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KLS0tIGdydWIyLm9y
aWcvYnVzL3VzYi91aGNpLmMKKysrIGdydWIyL2J1cy91c2IvdWhjaS5jCkBAIC0xNDMsNiArMTQz
LDcgQEAgZ3J1Yl91aGNpX3BjaV9pdGVyIChpbnQgYnVzLCBpbnQgZGV2aWNlLAogewogICBncnVi
X3VpbnQzMl90IGNsYXNzOwogICBncnViX3VpbnQzMl90IHN1YmNsYXNzOworICBncnViX3VpbnQz
Ml90IGludGVyZjsKICAgZ3J1Yl91aW50MzJfdCBiYXNlOwogICBncnViX3VpbnQzMl90IGZwOwog
ICBncnViX3BjaV9hZGRyZXNzX3QgYWRkcjsKQEAgLTE1MiwxMSArMTUzLDEyIEBAIGdydWJfdWhj
aV9wY2lfaXRlciAoaW50IGJ1cywgaW50IGRldmljZSwKICAgYWRkciA9IGdydWJfcGNpX21ha2Vf
YWRkcmVzcyAoYnVzLCBkZXZpY2UsIGZ1bmMsIDIpOwogICBjbGFzcyA9IGdydWJfcGNpX3JlYWQg
KGFkZHIpOwogCisgIGludGVyZiA9IChjbGFzcyA+PiA4KSAmIDB4RkY7CiAgIHN1YmNsYXNzID0g
KGNsYXNzID4+IDE2KSAmIDB4RkY7CiAgIGNsYXNzID4+PSAyNDsKIAogICAvKiBJZiB0aGlzIGlz
IG5vdCBhbiBVSENJIGNvbnRyb2xsZXIsIGp1c3QgcmV0dXJuLiAgKi8KLSAgaWYgKGNsYXNzICE9
IDB4MGMgfHwgc3ViY2xhc3MgIT0gMHgwMykKKyAgaWYgKGNsYXNzICE9IDB4MGMgfHwgc3ViY2xh
c3MgIT0gMHgwMyB8fCBpbnRlcmYgIT0gMHgwMCkKICAgICByZXR1cm4gMDsKIAogICAvKiBEZXRl
cm1pbmUgSU8gYmFzZSBhZGRyZXNzLiAgKi8KQEAgLTE3Nyw4ICsxNzksOCBAQCBncnViX3VoY2lf
cGNpX2l0ZXIgKGludCBidXMsIGludCBkZXZpY2UsCiAgIHUtPmZyYW1lbGlzdCA9IDA7CiAgIHUt
PnFoID0gMDsKICAgdS0+dGQgPSAwOwotICBncnViX2RwcmludGYgKCJ1aGNpIiwgImNsYXNzPTB4
JTAyeCAweCUwMnggYmFzZT0weCV4XG4iLAotCQljbGFzcywgc3ViY2xhc3MsIHUtPmlvYmFzZSk7
CisgIGdydWJfZHByaW50ZiAoInVoY2kiLCAiY2xhc3M9MHglMDJ4IDB4JTAyeCBpbnRlcmZhY2Ug
MHglMDJ4IGJhc2U9MHgleFxuIiwKKwkJY2xhc3MsIHN1YmNsYXNzLCBpbnRlcmYsIHUtPmlvYmFz
ZSk7CiAKICAgLyogUmVzZXJ2ZSBhIHBhZ2UgZm9yIHRoZSBmcmFtZSBsaXN0LiAgKi8KICAgdS0+
ZnJhbWVsaXN0ID0gZ3J1Yl9tZW1hbGlnbiAoNDA5NiwgNDA5Nik7Cg==
--0016e6de01196dd072046bc65f48--



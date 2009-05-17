Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5gW2-00018i-SC
	for mharc-grub-devel@gnu.org; Sun, 17 May 2009 09:34:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5gW0-00015x-LM
	for grub-devel@gnu.org; Sun, 17 May 2009 09:34:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5gVv-0000xd-La
	for grub-devel@gnu.org; Sun, 17 May 2009 09:34:55 -0400
Received: from [199.232.76.173] (port=37830 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5gVv-0000xL-Gn
	for grub-devel@gnu.org; Sun, 17 May 2009 09:34:51 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:53267)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M5gVv-0007CJ-0I
	for grub-devel@gnu.org; Sun, 17 May 2009 09:34:51 -0400
Received: by ewy6 with SMTP id 6so3588133ewy.42
	for <grub-devel@gnu.org>; Sun, 17 May 2009 06:34:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=uX3FSHIJI7kHu70asxG6pYLJFruTU4R9eI05U/hVJJY=;
	b=JW1zgak0bT2CSZAt8olyhkgk+MPcaDYAQ21vpfeNN18FDsya7gJ4WjrdI5tYEWvhvw
	OE6vJhUsMx2PdaiAIpBGa8ntxuyuWS2YIrnCU3+UUcslf4Fi6+GIpoLmulj6twq7AmUn
	FQiRLJRn0NU9QWQR41ODId1M7sThwpy+l8JtY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=qINpnR5fmDdpS9kt4+Wt2rdbEPPfKpmt2ak55moVxrBLcs+y7A4lHySSdn8ms0HiSV
	Yl5r1DEmXUFgfJLDUCVYXDVIM0ZgP7VNnJCPni+Da/QZRHbYn+Nj2YRVMpTAySg9jbQk
	9ov17Nes7brkqQ1dhvDeqShNXrVUlmqr6BxWY=
MIME-Version: 1.0
Received: by 10.210.135.20 with SMTP id i20mr3242435ebd.17.1242567290265; Sun, 
	17 May 2009 06:34:50 -0700 (PDT)
Date: Sun, 17 May 2009 15:34:50 +0200
Message-ID: <d7ead6de0905170634r4ed906a8lfbeb7e427d5da401@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174bef6af22045046a1bbdab
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] gracefully ignore inability to retrieve C/H/S on LBA disks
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
X-List-Received-Date: Sun, 17 May 2009 13:34:57 -0000

--0015174bef6af22045046a1bbdab
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. Here is a workaround for buggy BIOSes not supplying C/H/S geometry

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174bef6af22045046a1bbdab
Content-Type: text/x-diff; charset=US-ASCII; name="biosdisk.diff"
Content-Disposition: attachment; filename="biosdisk.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_futsh60y1

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBmNWJjMjhiLi44Y2U4NDk2
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDEyICsxLDUgQEAK
IDIwMDktMDUtMTcgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KIAot
CU5vdCBmYWlsIGlmIHVuYWJsZSB0byByZXRyaWV2ZSBDL0gvUyBvbiBMQkEgZGlza3MKLQotCSog
ZGlzay9pMzg2L3BjL2Jpb3NkaXNrLmMgKGdydWJfYmlvc2Rpc2tfb3Blbik6IGJlaGF2ZSBncmFj
ZWZ1bGx5IAotCWlmIHVuYWJsZSB0byByZXRyaWV2ZSBDL0gvUyBvbiBMQkEgZGlza3MKLQkKLTIw
MDktMDUtMTcgIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KLQogCVJl
bW92ZSAtV2Vycm9yIHdoaWNoIGNhdXNlcyBidWlsZCB0byBmYWlsIG9uIHNvbWUgc3lzdGVtcwog
CiAJKiBjb25mL2kzODYtcGMucm1rICh4bnVfbW9kX0NGTEFHUyk6IFJlbW92ZSAtV2Vycm9yIC1X
YWxsCmRpZmYgLS1naXQgYS9kaXNrL2kzODYvcGMvYmlvc2Rpc2suYyBiL2Rpc2svaTM4Ni9wYy9i
aW9zZGlzay5jCmluZGV4IGY5NjYzMzAuLmJhMWViNzcgMTAwNjQ0Ci0tLSBhL2Rpc2svaTM4Ni9w
Yy9iaW9zZGlzay5jCisrKyBiL2Rpc2svaTM4Ni9wYy9iaW9zZGlzay5jCkBAIC0xNTgsMjAgKzE1
OCw4IEBAIGdydWJfYmlvc2Rpc2tfb3BlbiAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9kaXNrX3Qg
ZGlzaykKIAkJCQkJICAgICAgICZkYXRhLT5oZWFkcywKIAkJCQkJICAgICAgICZkYXRhLT5zZWN0
b3JzKSAhPSAwKQogICAgICAgICB7Ci0JICBpZiAodG90YWxfc2VjdG9ycyAmJiAoZGF0YS0+Zmxh
Z3MgJiBHUlVCX0JJT1NESVNLX0ZMQUdfTEJBKSkKLQkgICAgewotCSAgICAgIGRhdGEtPnNlY3Rv
cnMgPSA2MzsKLQkgICAgICBkYXRhLT5oZWFkcyA9IDI1NTsKLQkgICAgICBkYXRhLT5jeWxpbmRl
cnMgCi0JCT0gZ3J1Yl9kaXZtb2Q2NCAodG90YWxfc2VjdG9ycyAKLQkJCQkgKyBkYXRhLT5oZWFk
cyAqIGRhdGEtPnNlY3RvcnMgLSAxLCAKLQkJCQkgZGF0YS0+aGVhZHMgKiBkYXRhLT5zZWN0b3Jz
LCAwKTsKLQkgICAgfQotCSAgZWxzZQotCSAgICB7Ci0JICAgICAgZ3J1Yl9mcmVlIChkYXRhKTsK
LQkgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwgImNhbm5vdCBn
ZXQgQy9IL1MgdmFsdWVzIik7Ci0JICAgIH0KKyAgICAgICAgICBncnViX2ZyZWUgKGRhdGEpOwor
ICAgICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfREVWSUNFLCAiY2Fubm90
IGdldCBDL0gvUyB2YWx1ZXMiKTsKICAgICAgICAgfQogCiAgICAgICBpZiAoISB0b3RhbF9zZWN0
b3JzKQo=
--0015174bef6af22045046a1bbdab--



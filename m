Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOLZm-0000p0-3q
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 00:17:34 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36353)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOLZk-0000os-1L
	for grub-devel@gnu.org; Sun, 29 Apr 2012 00:17:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOLZi-0003BP-Dd
	for grub-devel@gnu.org; Sun, 29 Apr 2012 00:17:31 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:62238)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOLZi-0003BK-79
	for grub-devel@gnu.org; Sun, 29 Apr 2012 00:17:30 -0400
Received: by qcsd16 with SMTP id d16so1142528qcs.0
	for <grub-devel@gnu.org>; Sat, 28 Apr 2012 21:17:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=3bffO1G99dhzE/NV7BuXhHf0Z9CTJkAai3MjnvO5mXc=;
	b=G2rvZ/Ev/Fo0qacq3AKyqsG8jNz6p5qKYAStnKxXQ39DGfo09FdrrXB3Y0lssJAU0J
	sO4q43Z84xyQ/TaK4SH3jMXMCPyW9Eqaf5Rt5sCqZQrPRsKz7CJue6H1MUj4BscN+xPQ
	zilTYXkUGBo5enQ7/GryfhYM/Oc+EkDnZxZG2KdU5cA9cW3gboySYYditGl2DhJ9nKdB
	jAYJg0jdG5MoTPBwR3lME9pV+WkVx/Ke7H0xYyAjXwDrPxwsBgEBeGrnXe9fOCjGWCu1
	jtg+i5oM9KUs/8b5XQFms/D2MVKWu7q1gZ9Pr2tZu5sOh/lSwGp2fEdchUNh/rm/Dwl1
	8gnQ==
MIME-Version: 1.0
Received: by 10.229.135.138 with SMTP id n10mr4149624qct.110.1335673048617;
	Sat, 28 Apr 2012 21:17:28 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Sat, 28 Apr 2012 21:17:28 -0700 (PDT)
Date: Sun, 29 Apr 2012 12:17:28 +0800
Message-ID: <CAF-6-Q1eTKB3+fVS2aLeCqTozmzib0m1siHqDzr_NBV7hy8Ssg@mail.gmail.com>
Subject: [PATCH] bug fix for bootp
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00248c70fcad99546e04bec99d04
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Sun, 29 Apr 2012 04:17:33 -0000

--00248c70fcad99546e04bec99d04
Content-Type: text/plain; charset=ISO-8859-1

Hi,

DHCP offer can use multicast address, so instead of comparing the
target address, we should compare the mac field in the dhcp packet.

-- 
Best wishes
Bean

--00248c70fcad99546e04bec99d04
Content-Type: text/plain; charset=US-ASCII; name="bootp.txt"
Content-Disposition: attachment; filename="bootp.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_h1ll893v0

PT09IG1vZGlmaWVkIGZpbGUgJ2dydWItY29yZS9uZXQvaXAuYycKLS0tIGdydWItY29yZS9uZXQv
aXAuYwkyMDEyLTAyLTA5IDIyOjQzOjQzICswMDAwCisrKyBncnViLWNvcmUvbmV0L2lwLmMJMjAx
Mi0wNC0yOSAwNDoxMzozMiArMDAwMApAQCAtMjQwLDcgKzI0MCw3IEBACiAJRk9SX05FVF9ORVRX
T1JLX0xFVkVMX0lOVEVSRkFDRVMgKGluZikKIAkgIGlmIChpbmYtPmNhcmQgPT0gY2FyZAogCSAg
ICAgICYmIGluZi0+YWRkcmVzcy50eXBlID09IEdSVUJfTkVUX05FVFdPUktfTEVWRUxfUFJPVE9D
T0xfREhDUF9SRUNWCi0JICAgICAgJiYgZ3J1Yl9uZXRfaHdhZGRyX2NtcCAoJmluZi0+aHdhZGRy
ZXNzLCBod2FkZHJlc3MpID09IDApCisJICAgICAgJiYgaW5mLT5od2FkZHJlc3MudHlwZSA9PSBH
UlVCX05FVF9MSU5LX0xFVkVMX1BST1RPQ09MX0VUSEVSTkVUKQogCSAgICB7CiAJICAgICAgaWYg
KHVkcGgtPmNoa3N1bSkKIAkJewpAQCAtMjY2LDcgKzI2NiwxMSBAQAogCSAgICAgIGVyciA9IGdy
dWJfbmV0YnVmZl9wdWxsIChuYiwgc2l6ZW9mICgqdWRwaCkpOwogCSAgICAgIGlmIChlcnIpCiAJ
CXJldHVybiBlcnI7Ci0JICAgICAgZ3J1Yl9uZXRfcHJvY2Vzc19kaGNwIChuYiwgaW5mLT5jYXJk
KTsKKwkgICAgICBzdHJ1Y3QgZ3J1Yl9uZXRfYm9vdHBfcGFja2V0ICpkaGNwID0KKwkJKHN0cnVj
dCBncnViX25ldF9ib290cF9wYWNrZXQgKikgbmItPmRhdGE7CisJICAgICAgaWYgKGdydWJfbWVt
Y21wKGluZi0+aHdhZGRyZXNzLm1hYywgJmRoY3AtPm1hY19hZGRyLAorCQkJICAgICAgc2l6ZW9m
KGluZi0+aHdhZGRyZXNzLm1hYykpID09IDApCisJCWdydWJfbmV0X3Byb2Nlc3NfZGhjcCAobmIs
IGluZi0+Y2FyZCk7CiAJICAgICAgZ3J1Yl9uZXRidWZmX2ZyZWUgKG5iKTsKIAkgICAgICByZXR1
cm4gR1JVQl9FUlJfTk9ORTsKIAkgICAgfQoK
--00248c70fcad99546e04bec99d04--


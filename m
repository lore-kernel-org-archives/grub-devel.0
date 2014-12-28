Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Y5Bxh-0002Sc-P3
	for mharc-grub-devel@gnu.org; Sun, 28 Dec 2014 06:24:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45113)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1Y5Bxf-0002SS-Gn
	for grub-devel@gnu.org; Sun, 28 Dec 2014 06:24:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1Y5Bxe-0001Fe-9r
	for grub-devel@gnu.org; Sun, 28 Dec 2014 06:24:39 -0500
Received: from mail-ob0-x22a.google.com ([2607:f8b0:4003:c01::22a]:43802)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1Y5Bxe-0001FY-58
	for grub-devel@gnu.org; Sun, 28 Dec 2014 06:24:38 -0500
Received: by mail-ob0-f170.google.com with SMTP id wp18so38432896obc.1
	for <grub-devel@gnu.org>; Sun, 28 Dec 2014 03:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=PjcJTzEN5QbAE3Qet15LrRJGNjqq4Jx03m6PeTsFDuo=;
	b=cHJwrGpRcECzE/As9v5IFPN2+D2tniYENqkbNIF9wwp8Q5EdMfLmojrvD6A/NQc91l
	NqsKPEIfduCclf8lBZXl9h258z5v5i3fPbnn3g1sQxEsuJ5YZmn+RB4wC2z7olTutulX
	z9qZjfuBxXe/lZdp7upCuZNHz4VAP/SZeMOY/m9I92LAyFPGrr+UagvTMyXS1bhkF2F6
	gbVWot3BYPtZnADdYMz1au6okPGja1UeSrAnbS7IYdM+sRKJSG7bbVcWx6MGFjEvY1n4
	k2+lS85Qiha+3ZzZPRSDvE+nrMHhwsJkEA4ikkf5g1Vf4VGxe1ub+twum08axkcj2jpC
	hE4w==
MIME-Version: 1.0
X-Received: by 10.182.200.135 with SMTP id js7mr29664557obc.71.1419765877647; 
	Sun, 28 Dec 2014 03:24:37 -0800 (PST)
Received: by 10.202.231.19 with HTTP; Sun, 28 Dec 2014 03:24:37 -0800 (PST)
Date: Sun, 28 Dec 2014 11:24:37 +0000
Message-ID: <CAAXZBWL+MekO+4VoFHiDDseKGxefpwdPd=Wdyn=Ath6peNbBsg@mail.gmail.com>
Subject: Deterministic grub-mkimage
From: Andrew Clausen <andrew.p.clausen@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22a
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
X-List-Received-Date: Sun, 28 Dec 2014 11:24:40 -0000

Hi all,

Deterministic software builds are helpful for spotting and preventing
malicious modifications such as inserting back-doors.

At the moment, grub builds are mostly deterministic.  However,
grub-mkimage does not deterministically build EFI binaries.  This is
because the PE/COFF headers include timestamps.  This is a widespread
problem in the Windows world -- see for example a discussion of
deterministically building TrueCrypt. [1]

One solution would be to:
 * build deterministically by default by using a constant timestamp, and
 * add a --with-timestamps option (disabled by default), which would
enable honest timestamps.

What do you think?  Are you accepting patches?

Cheers,
Andrew

[1] https://madiba.encs.concordia.ca/~x_decarn/truecrypt-binaries-analysis/


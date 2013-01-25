Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tynrw-0006XT-5c
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2013 13:19:16 -0500
Received: from eggs.gnu.org ([208.118.235.92]:57601)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Tynrq-0006VG-0t
	for grub-devel@gnu.org; Fri, 25 Jan 2013 13:19:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Tynrh-0007HK-Td
	for grub-devel@gnu.org; Fri, 25 Jan 2013 13:19:09 -0500
Received: from qmta13.emeryville.ca.mail.comcast.net ([76.96.27.243]:49521)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Tynrh-0007Fy-Jn
	for grub-devel@gnu.org; Fri, 25 Jan 2013 13:19:01 -0500
Received: from omta09.emeryville.ca.mail.comcast.net ([76.96.30.20])
	by qmta13.emeryville.ca.mail.comcast.net with comcast
	id sF221k0020S2fkCADJJypW; Fri, 25 Jan 2013 18:18:58 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta09.emeryville.ca.mail.comcast.net with comcast
	id sJJx1k0020vQSkg8VJJxj4; Fri, 25 Jan 2013 18:18:58 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: Mac OS X entries don't work (fail or crash), part 2
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <1E199CE6-0901-4AE0-8C7C-0CE3148AA50A@colorremedies.com>
Date: Fri, 25 Jan 2013 11:18:59 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <87C02B6F-9E2D-4B05-9EA5-B76197BBF56D@colorremedies.com>
References: <E490D26A-0847-4079-95B9-F50E455D0CC7@colorremedies.com>
	<510244F1.4080500@gmail.com>
	<1E199CE6-0901-4AE0-8C7C-0CE3148AA50A@colorremedies.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1359137938;
	bh=LF9eIPKyJPKlHe48IUSnSnK8PCmSpc8JDjbWAbmsgjs=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=VPl8z73sJMqlsPjBLd3hgN5el3Y0bmgof0pr0GM2tzlTPKGCstjh4aisEHgFHGGyn
	24GwLXOWkM6SRcStywR8xerw094dm6j3rbZMRjVHqyY1D1iwqhbQwXdCu4Yjn3J8ed
	y4SEgoU68bUFLTwNCXxGuPNC3QpRKtpwaLhWBVSJgiNEoxhUqz1UTcdblCx38P6OWG
	LkiUyxYBWTjvIgK3sItGnHyT8ybKvnPi1ByFoTuYVjp2wNdjqSrlFktwgoPP82b+5Z
	nIVEnrKwAxpOFL9BYERM10I3CYci+V/im8tK8pSO8NzXI66KmfQwfEWw6pPiyTreY9
	ukK3uvpc/oLww==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 76.96.27.243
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
X-List-Received-Date: Fri, 25 Jan 2013 18:19:14 -0000

OK so now for the kernel panic problem. I've fixed the modules not found =
problem by eliminating the JHFS+ ESP, and using the correct FAT32 ESP. =
After mounting that, grub-install creates a new grubx64.efi which points =
to a location that contains all GRUB modules. I've also used =
grub-mkconfig to produce a grub.cfg.

When I choose either the OS X 32-bit or 64-bit options, I get a pause =
for 10 seconds with a black screen, and then a kernel panic.

The grub.cfg is here:

https://dl.dropbox.com/u/3253801/grub.cfg

The kernel panic photo is here:

https://dl.dropbox.com/u/3253801/IMG_2220.jpg

Chris Murphy=


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TqrPT-0005PL-0f
	for mharc-grub-devel@gnu.org; Thu, 03 Jan 2013 15:29:03 -0500
Received: from eggs.gnu.org ([208.118.235.92]:57446)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TqrPP-0005O8-OZ
	for grub-devel@gnu.org; Thu, 03 Jan 2013 15:29:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TqrPO-000177-Om
	for grub-devel@gnu.org; Thu, 03 Jan 2013 15:28:59 -0500
Received: from qmta09.emeryville.ca.mail.comcast.net ([76.96.30.96]:44877)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TqrPO-00016u-Dx
	for grub-devel@gnu.org; Thu, 03 Jan 2013 15:28:58 -0500
Received: from omta18.emeryville.ca.mail.comcast.net ([76.96.30.74])
	by qmta09.emeryville.ca.mail.comcast.net with comcast
	id jYQP1k0011bwxycA9YUunS; Thu, 03 Jan 2013 20:28:54 +0000
Received: from [192.168.1.145] ([24.9.205.42])
	by omta18.emeryville.ca.mail.comcast.net with comcast
	id jYUs1k00t0vQSkg8eYUttG; Thu, 03 Jan 2013 20:28:54 +0000
From: Chris Murphy <lists@colorremedies.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Subject: bootable RAID, number of member disks limitation
Message-Id: <23B0E78D-7EF4-46B4-85EA-5986CCD4E157@colorremedies.com>
Date: Thu, 3 Jan 2013 13:28:52 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1357244934;
	bh=joFuOk1mGWMJ4VsOcyrisSEHW6TDO5qcpJBAZZe3gCo=;
	h=Received:Received:From:Content-Type:Subject:Message-Id:Date:To:
	Mime-Version;
	b=TUkqbqW6QMsUHPj88Fjojh4qtlBonZ+erDKEuH6M1sSM0ufsFo7KBCZHGiSKmObDi
	QQJQMa4XGUHIzsZ9CtyVPA2g3E3JhF30bsN5vYaWcNGim+HQ/SDiEooiC2WRadTDdP
	W9nmuFa3lc/sqoxJmeMG1hFCVqWPkiO2Pp7BmRLuPmCtgi4wIyd5zCZEoZ92DDzYDv
	mRKPl9gLZYIBFed6PshyQ4/TaLIQ0PBa38VxozMw0EqQwqtpAXcgilhoE9KsudwwK6
	cFfUoV0rKioiyT5glE/+mnmYnYpK14YoEephIzHtk0UpXhP3y5t4MYaIrKm7T5d01C
	RrEATXSeB1hqA==
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.96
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
X-List-Received-Date: Thu, 03 Jan 2013 20:29:02 -0000

I'm finding GRUB2 will boot from md RAID 0, 1, 4, 5, 6, with /boot in =
the array, up to six member devices. At device 7, GRUB2 fails to boot =
the array, drops to a grub rescue prompt saying the mduuid couldn't be =
found.

With Btrfs single and RAID 0 profiles, /boot on Btrfs is bootable for up =
to 4 devices. At the 5th device in a volume, it's no longer bootable by =
GRUB2, I get a grub rescue prompt. I get variable results with RAID 10 =
for some reason where often it works with 5 and 6 disks.

The question is if this is expected, as-designed, and if it's stable? I =
feel like some subjective (certainly objective limits are OK) limit for =
number of member devices is acceptable, but needs to be known, so that =
installers can inhibit or warn users from creating unbootable arrays. =
And then how to communicate this downstream?


Chris Murphy=


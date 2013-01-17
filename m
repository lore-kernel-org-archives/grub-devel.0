Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TvkCc-0002B2-0g
	for mharc-grub-devel@gnu.org; Thu, 17 Jan 2013 02:47:58 -0500
Received: from eggs.gnu.org ([208.118.235.92]:38751)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <randydecker@earthlink.net>) id 1TvfHF-0004dK-Ek
	for grub-devel@gnu.org; Wed, 16 Jan 2013 21:32:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <randydecker@earthlink.net>) id 1Tvf4s-0002ry-T3
	for grub-devel@gnu.org; Wed, 16 Jan 2013 21:19:59 -0500
Received: from elasmtp-junco.atl.sa.earthlink.net ([209.86.89.63]:46333)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <randydecker@earthlink.net>)
	id 1Tvf4s-0002rf-NN; Wed, 16 Jan 2013 21:19:38 -0500
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=dk20050327; d=earthlink.net;
	b=nSzHH2MgvEOXi2cqUuf/WRRj6x5mCuFmoC4UQdXs7bH0eGEjQ+gUt5l9g1BmeOht;
	h=Message-ID:Date:From:Reply-To:To:Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:X-ELNK-Trace:X-Originating-IP;
Received: from [209.86.224.47] (helo=elwamui-rubis.atl.sa.earthlink.net)
	by elasmtp-junco.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <randydecker@earthlink.net>)
	id 1Tvf4s-0003jt-7Z; Wed, 16 Jan 2013 21:19:38 -0500
Received: from 67.235.168.112 by webmail.earthlink.net with HTTP;
	Wed, 16 Jan 2013 21:19:37 -0500
Message-ID: <20832576.1358389177985.JavaMail.root@elwamui-rubis.atl.sa.earthlink.net>
Date: Wed, 16 Jan 2013 20:19:37 -0600 (GMT-06:00)
From: Randy Decker <randydecker@earthlink.net>
To: grub-devel@gnu.org, help-grub@gnu.org
Subject: Multi-boot multiple Windows O/Ses and Linux
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: EarthLink Zoo Mail 1.0
X-ELNK-Trace: f60401d2840109845356d8586c7240949ef193a6bfc3dd487703af52b61ecea5af6d19e1be2c8d453122699149cfe979350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 209.86.224.47
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 209.86.89.63
X-Mailman-Approved-At: Thu, 17 Jan 2013 02:47:57 -0500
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
X-List-Received-Date: Thu, 17 Jan 2013 02:32:26 -0000

With MS support for XP ending 8Apr2014 I am considering upgrading my software configuration.  I 
currently multiboot Windows XP and Ubuntu 12.04.1 LTS (GNU/Linux 3.2.0-35-generic i686) with GRUB 
1.99-21 ubuntu 3.7 updated automatically by ubuntu's update manager.  At one point my hardware 
passed MS's test for windows 7 so I believe that is an option.  

I want to retain XP so I don't need to repurchase all the old software that currently works fine 
and because I have hardware that requires the game port interface that MS chose not to support in 
newer software.  

I am very happy with Ubuntu and find myself using it by preference when I can.  I'm not sure 
where I placed my XP install disk after I mis-applied GRUB and overwrote the MBR (back when I 
think Ubuntu 9.04 was current). I would like to avoid that problem in the future.  Perhaps I 
could dd the 440 or 512 bytes of the MBR for insurance just in case.  

My hardware is a generic PC with an AMD Duron and 2 GB of RAM. XP is on a master IDE drive. A 
SATA drive has three primary (MSDOS) partitions containing another XP "drive", Ubuntu, and 
linux-swap.  Until recently these 3 partitions resided on the slave IDE interface but gparted was 
kind enough to move them all to a bigger newer SATA drive.  The old drive is now retired.

I know grub is great at multiple O/Ses but windows is anti-social toward other O/Ses.  My 
questions are:
1 Can grub2 handle both XP and 7 in one configuration along with Linux?
2 If so, can it still be compatible with Ubuntu's update manager?
3 How would one approach the reconfiguration?
4 Will 4 partitions be sufficient? 
5 Will GRUB want a partition?
6 What would I need to be careful to avoid?

I would expect to buy 7 to install on the SATA drive.  I'm not sure how to install 7 without 
corrupting the MBR for XP.  I didn't put the linux and linux-swap partitions in an extended 
partition on the SATA drive as they were on the IDE drive. I hadn't figured out yet how to create the extended partition in gparted and I still had a spare.  I expect if I needed more than 4 partitions I 
could copy the two linux partitions to a USB drive and back to an extended partition.

I have enjoyed reading your advice.  Thanks for any illumination you can provide.  I copied the To: line,  I hope I have it right.  I ensured this is plain Text.

Randy


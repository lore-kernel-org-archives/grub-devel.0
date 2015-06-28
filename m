Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z98hh-0001Wa-BU
	for mharc-grub-devel@gnu.org; Sun, 28 Jun 2015 05:16:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <danjde@msw.it>) id 1Z98hf-0001W3-C8
	for grub-devel@gnu.org; Sun, 28 Jun 2015 05:16:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <danjde@msw.it>) id 1Z98hc-0008K9-7L
	for grub-devel@gnu.org; Sun, 28 Jun 2015 05:16:43 -0400
Received: from posta.msw.it ([88.33.124.107]:43910)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <danjde@msw.it>) id 1Z98hb-0008I5-Vv
	for grub-devel@gnu.org; Sun, 28 Jun 2015 05:16:40 -0400
Received: from localhost (localhost [127.0.0.1])
	by posta.msw.it (Postfix) with ESMTP id A3084780AE6
	for <grub-devel@gnu.org>; Sun, 28 Jun 2015 11:16:35 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at posta.msw.it
Received: from posta.msw.it ([127.0.0.1])
	by localhost (posta.msw.it [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id M8xR3iVvkdFI for <grub-devel@gnu.org>;
	Sun, 28 Jun 2015 11:16:29 +0200 (CEST)
Received: by posta.msw.it (Postfix, from userid 33)
	id DDFE4780AC9; Sun, 28 Jun 2015 11:16:29 +0200 (CEST)
To: <grub-devel@gnu.org>
Subject: Booting from rEFIT Grub2 show as default "submenu mode"
X-PHP-Originating-Script: 0:main.inc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Sun, 28 Jun 2015 11:16:29 +0200
From: danjde@msw.it
Message-ID: <b1ef1e0830fe28a138a67d80f34b0ce9@msw.it>
X-Sender: danjde@msw.it
User-Agent: Roundcube Webmail/0.7.2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 88.33.124.107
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
X-List-Received-Date: Sun, 28 Jun 2015 09:16:44 -0000

Hi friends,

I've just installed successifully Ubuntu 14.04 on iMac 9.1 (Darwin).

The partitions are so suddivided:


|-EFI-FAT32-|---MAC-HFS+---|--/BOOT-EXT4--|----/ROOT-EXT4----|----/HOME-REISERFS-----|---SWAP---|


using rEFIT on sda and grub2 on sda3,
the default grub2 display mode is "submenu". Every entry are shown and 
not only the first kernel.
Could be possible for a matter of boot time?

Infact rEFIt take 5secs for boot its entry (mac and linux), and then 
other 5/6 secs for make visible the grub2 menu (submenu).

How could be possible to hide submenu if not necessary?


many many thanks!


davide






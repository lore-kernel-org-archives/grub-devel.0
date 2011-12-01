Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RW2Zx-0005Cz-B1
	for mharc-grub-devel@gnu.org; Thu, 01 Dec 2011 04:05:17 -0500
Received: from eggs.gnu.org ([140.186.70.92]:48873)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1RW2Zq-00058N-5X
	for grub-devel@gnu.org; Thu, 01 Dec 2011 04:05:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1RW2Zp-0005tA-57
	for grub-devel@gnu.org; Thu, 01 Dec 2011 04:05:10 -0500
Received: from lo.gmane.org ([80.91.229.12]:36718)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1RW2Zo-0005r4-WF
	for grub-devel@gnu.org; Thu, 01 Dec 2011 04:05:09 -0500
Received: from list by lo.gmane.org with local (Exim 4.69)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1RW2Zm-0001mT-Qr
	for grub-devel@gnu.org; Thu, 01 Dec 2011 10:05:07 +0100
Received: from host18-56-static.77-62-b.business.telecomitalia.it
	([62.77.56.18]) by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 01 Dec 2011 10:05:06 +0100
Received: from dafrasaga by host18-56-static.77-62-b.business.telecomitalia.it
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 01 Dec 2011 10:05:06 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: gabriele <dafrasaga@gmail.com>
Subject: black box after booting
Date: Thu, 1 Dec 2011 08:56:23 +0000 (UTC)
Message-ID: <loom.20111201T094818-782@post.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@dough.gmane.org
X-Gmane-NNTP-Posting-Host: sea.gmane.org
User-Agent: Loom/3.14 (http://gmane.org/)
X-Loom-IP: 62.77.56.18 (Mozilla/5.0 (Windows NT 5.1;
	rv:8.0) Gecko/20100101 Firefox/8.0)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 80.91.229.12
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
X-List-Received-Date: Thu, 01 Dec 2011 09:05:15 -0000

Hi all,
I compiled last version of grub2 and set background-image in menu_boot component
property and a resolution of 1280x800 in, but after selected the menu entry I
have the same background with a black box inside  with the message "Loading
linux kernel...".
I wish background disappears and comes the linux boot messages only.

Someone can help me??

Thanks




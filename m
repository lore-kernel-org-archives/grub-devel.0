Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NaLEt-0005dw-NF
	for mharc-grub-devel@gnu.org; Wed, 27 Jan 2010 22:40:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NaLEr-0005dh-Fd
	for grub-devel@gnu.org; Wed, 27 Jan 2010 22:40:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NaLEm-0005dJ-Tn
	for grub-devel@gnu.org; Wed, 27 Jan 2010 22:40:13 -0500
Received: from [199.232.76.173] (port=38469 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NaLEm-0005dG-MV
	for grub-devel@gnu.org; Wed, 27 Jan 2010 22:40:08 -0500
Received: from lo.gmane.org ([80.91.229.12]:53648)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1NaLEm-0003W0-9Y
	for grub-devel@gnu.org; Wed, 27 Jan 2010 22:40:08 -0500
Received: from list by lo.gmane.org with local (Exim 4.69)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1NaLEj-0006Md-Iz
	for grub-devel@gnu.org; Thu, 28 Jan 2010 04:40:05 +0100
Received: from cpe-74-68-136-131.nyc.res.rr.com ([74.68.136.131])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 28 Jan 2010 04:40:05 +0100
Received: from wsmithgnu by cpe-74-68-136-131.nyc.res.rr.com with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 28 Jan 2010 04:40:05 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Wesley Smith <wsmithgnu@gmail.com>
Date: Thu, 28 Jan 2010 03:37:44 +0000 (UTC)
Message-ID: <loom.20100128T041511-405@post.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: sea.gmane.org
User-Agent: Loom/3.14 (http://gmane.org/)
X-Loom-IP: 74.68.136.131 (Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.7) Gecko/20100106 Ubuntu/9.10 (karmic) Firefox/3.5.7)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Is it possible to have grub2's boot.img as my MBR,
	but have it look in a separate partition for core.img?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Jan 2010 03:40:13 -0000

I am sorry to bother you, but reading the docs has not helped, and Googling has
turned up only other people suffering from the same problem, but not the
solution to it.

I have a multiboot system that I would like to use Grub to manage. The version
of Grub shipping with my Linux distro is Grub2, and it installs its equivalent
of core.img into the remaining sectors on the first track after the MBR but
before the first partition. Unfortunately, those sectors are needed by another
program.

I have a separate primary /boot partition, with the rest of my Linux distro
stored in an LVM. If I could only keep boot.img as my MBR but have it look in
the /boot partition for core.img rather than having it read an embedded one from
the sectors immediately following the MBR, everything would work fine. Is this
possible with Grub2?





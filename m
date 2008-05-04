Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jse59-000807-Ec
	for mharc-grub-devel@gnu.org; Sun, 04 May 2008 09:16:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jse57-0007zm-FK
	for grub-devel@gnu.org; Sun, 04 May 2008 09:16:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jse54-0007z6-Sj
	for grub-devel@gnu.org; Sun, 04 May 2008 09:16:45 -0400
Received: from [199.232.76.173] (port=41546 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jse54-0007yz-MC
	for grub-devel@gnu.org; Sun, 04 May 2008 09:16:42 -0400
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1Jse54-0003yl-5e
	for grub-devel@gnu.org; Sun, 04 May 2008 09:16:42 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1Jse51-0005gz-M8
	for grub-devel@gnu.org; Sun, 04 May 2008 13:16:39 +0000
Received: from adsl-69-234-189-63.dsl.irvnca.pacbell.net ([69.234.189.63])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 04 May 2008 13:16:39 +0000
Received: from wa1ter by adsl-69-234-189-63.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 04 May 2008 13:16:39 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Sun, 4 May 2008 07:16:29 -0700
Organization: gmane
Message-ID: <alpine.LNX.1.00.0805040700050.2453@x9.ybpnyarg>
Mime-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-189-63.dsl.irvnca.pacbell.net
User-Agent: Alpine 1.00 (LNX 882 2007-12-20)
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Booting a floppy disk image?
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
X-List-Received-Date: Sun, 04 May 2008 13:16:45 -0000

I'm now using grub4dos to boot a floppy DOS image like this:

map --mem (hd0,0)/floppy.img (fd0)
map --hook
chainloader (fd0)+1
rootnoverify (fd0)

I'd like to switch to grub2 but so far I can't get it to
boot the same image.  I've tried two methods:

loopback fd1 (hd0,1)/floppy.img
set root=fd1
chainloader (fd1)+1

or:

chainloader (hd0,1)/floppy.img

Both methods give the same result:  a typical DOS
"missing system, hit any key to reboot" error, but
hitting any key does nothing and I have to do a hard
reset to reboot.  (BTW, I see the floppy disk drive
light come on during the boot.  Should this happen
when trying to boot a floppy image?)

What am I doing wrong?

Thanks!





Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1STy9s-0004LB-Ds
	for mharc-grub-devel@gnu.org; Mon, 14 May 2012 12:30:04 -0400
Received: from eggs.gnu.org ([208.118.235.92]:57447)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1STy9W-0004IS-6O
	for grub-devel@gnu.org; Mon, 14 May 2012 12:30:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1STy9N-0001Ve-7o
	for grub-devel@gnu.org; Mon, 14 May 2012 12:29:41 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:54505)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1STy9N-0001UY-3m
	for grub-devel@gnu.org; Mon, 14 May 2012 12:29:33 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 70EBE10A6A; Mon, 14 May 2012 12:29:30 -0400 (EDT)
Date: Mon, 14 May 2012 12:29:30 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: xhci support?
Message-ID: <20120514162930.GB479@caffeine.csclub.uwaterloo.ca>
References: <jon3te$a0h$1@dough.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <jon3te$a0h$1@dough.gmane.org>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Mon, 14 May 2012 16:30:03 -0000

On Sat, May 12, 2012 at 06:48:29PM -0700, walt wrote:
> Hi!  I have an amd64 machine with an add-on usb3 adapter which
> works well with the linux xhci driver, but the machine's BIOS
> doesn't see any disks in the usb3 docking station I use.

It is very unlikely for the BIOS to have xhci support, and quite likely
doesn't even support USB add in cards, so getting USB boot from add in
cards is highly unlikely as far as I am aware.

> My (elderly) grub-1.99-rc1 also doesn't see the outboard usb3
> drives, so grub is depending on the BIOS for disk detection(?)

Don't know.

> Am I mis-configuring grub, maybe?  I see that grub sources, even
> the latest 1.99, include ohci.c and uhci.c, but not xhci.c, so maybe
> it's not supported yet?

I have never even looked at usb in grub, although I probably should at
some point.  Could be handy for bootable usb keys I suppose.

-- 
Len Sorensen


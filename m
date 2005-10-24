Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETqQF-0005yH-0q
	for mharc-grub-devel@gnu.org; Sun, 23 Oct 2005 20:42:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETqQE-0005y3-Cx
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:42:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETqQC-0005xT-Lp
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:42:42 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETqQC-0005xI-Gx
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:42:40 -0400
Received: from [209.86.89.66] (helo=smtpauth06.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ETqQC-000711-Lp
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:42:40 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth06.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1ETqQB-0004iZ-LU
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:42:39 -0400
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <20051024001926.GD16993@panix.com>
References: <6c133058b121311fc4d5992867264a45@penguinppc.org>
	<20051024001926.GD16993@panix.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <3d2f53bc6daac407c746c5984d7424b5@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 23 Oct 2005 19:42:38 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec792100ce051c2ac88bcd6e0fe8ed22e7b5350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [PPC] quick test please? device tree path translation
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
X-List-Received-Date: Mon, 24 Oct 2005 00:42:42 -0000

On Oct 23, 2005, at 7:19 PM, Mike Small wrote:
>
> Seems to work for me.  It gives the same answers as ofpath (packaged
> with yaboot 1.0.8), except for a usb floppy drive, which your script
> can handle but ofpath cannot.  The machine is a 466Mhz G4 Powermac
> (Digital Audio) with an IDE harddrive and cdrom drive, and a usb
> floppy drive...
>
>
> $ ./ofpathname /dev/hda
> /pci@f2000000/mac-io@17/ata-4@1f000/disk@0
> $ ./ofpathname /dev/hdc
> /pci@f2000000/mac-io@17/ata-3@20000/disk@0
> $ ./ofpathname /dev/sda
> /pci@f2000000/usb@19/scsi@0/sd@0,0
>
> (for comparison)
> # ofpath /dev/hda
> /pci@f2000000/mac-io@17/ata-4@1f000/disk@0:
> # ofpath /dev/hdc
> /pci@f2000000/mac-io@17/ata-3@20000/disk@0:
> # ofpath /dev/sdc
> ofpath: /proc/device-tree is broken.  Do not use BootX to boot, use 
> yaboot.
> ofpath: The yaboot HOWTO can be found here: 
> http://www.alaska.net/~erbenson/doc
>
> So your script seems better.

Excellent!

To clarify, though, it's not my script: it's from the ppc64-utils 
package (which I'm thinking needs to be renamed)... I just added a 
small patch I needed for my G3 before sending it to the list.

-Hollis




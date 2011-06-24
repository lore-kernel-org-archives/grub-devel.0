Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qa8al-0008Jw-4j
	for mharc-grub-devel@gnu.org; Fri, 24 Jun 2011 11:46:47 -0400
Received: from eggs.gnu.org ([140.186.70.92]:43830)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Qa8ah-0008IB-MD
	for grub-devel@gnu.org; Fri, 24 Jun 2011 11:46:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Qa8ag-0002sT-1C
	for grub-devel@gnu.org; Fri, 24 Jun 2011 11:46:43 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:58603)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Qa8af-0002rj-8s
	for grub-devel@gnu.org; Fri, 24 Jun 2011 11:46:41 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 8DC102822; Fri, 24 Jun 2011 11:46:39 -0400 (EDT)
Date: Fri, 24 Jun 2011 11:46:39 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Mounting a virtual hard-disk and booting from it
Message-ID: <20110624154639.GC7143@caffeine.csclub.uwaterloo.ca>
References: <BANLkTi=Pz2DNDYPze_Zgjwz3bqNNzGi=_g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <BANLkTi=Pz2DNDYPze_Zgjwz3bqNNzGi=_g@mail.gmail.com>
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
X-List-Received-Date: Fri, 24 Jun 2011 15:46:45 -0000

On Tue, Jun 21, 2011 at 03:02:14PM -0400, Swapnesh Chaubal wrote:
> I use a script from VMWare to read a virtual hard-disk and then mount it to
> a drive in Linux. How can I boot from this mounted drive using grub (I need
> to mount the drive before booting to any OS). I could have all the mounting
> stuff written in a python/bash script. However, is there a way to run that
> script from GRUB or a GRUB module?

If you expect to do it from an unmodified virtual harddisk, then you
can't.  The software in it almost certainly will expect a real disk
connected to some controller, which the virtual machine software provides.

So you have to at least modify the image to work with a virtual drive
directly.  This means that it must have an initrd that can mount the
real system's drive, find the virtual drive, loop mount that and make
it root and continue booting.

If you have such an initrd and kernel in the virtual drive, then grub
(on the main drive of course, not inside the virtual drive since the host
machine can't read that to boot) can loopback access the image and read
the kernel and initrd and boot those, after which it is entirely up to
the kernel and initrd to actually mount the virtual drive and use it.

The image most likely must be a raw disk image (not .vdi, or .vmk or
any of the other special virtual drive types that are not a stright
collection of disk blocks in a file).

Remember that once grub jumps to the kernel, nothing grub did exists
anymore, so there is no concept of mounting a drive in grub and even if
it could it wouldn't be mounted anymore as soon as you jump to the kernel.
The kernel/initrd must do the mounting.

-- 
Len Sorensen


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T7ERi-0000sH-4i
	for mharc-grub-devel@gnu.org; Thu, 30 Aug 2012 19:46:46 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33553)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phil@pricom.com.au>) id 1T7ERf-0000sA-S3
	for grub-devel@gnu.org; Thu, 30 Aug 2012 19:46:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phil@pricom.com.au>) id 1T7ERe-000129-Ge
	for grub-devel@gnu.org; Thu, 30 Aug 2012 19:46:43 -0400
Received: from 203-206-181-78.perm.iinet.net.au ([203.206.181.78]:49969
	helo=prix.pricom.com.au) by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <phil@pricom.com.au>) id 1T7ERd-0000uH-S3
	for grub-devel@gnu.org; Thu, 30 Aug 2012 19:46:42 -0400
Received: (qmail 11228 invoked from network); 30 Aug 2012 23:19:43 -0000
Received: from unknown (HELO pricom.com.au) (127.0.0.1)
	by prix.pricom.com.au with SMTP; 30 Aug 2012 23:19:43 -0000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit
Date: Fri, 31 Aug 2012 09:19:43 +1000
From: Philip Rhoades <phil@pricom.com.au>
To: <grub-devel@gnu.org>
Subject: Re: chained grub2 derivative bootauto system
Mail-Reply-To: <phil@pricom.com.au>
In-Reply-To: <CAPr7RtUCLRh3BNzu7kC=0wOivUVgDYee6AttYVic-PKq3eh-wg@mail.gmail.com>
References: <CAPr7RtUCLRh3BNzu7kC=0wOivUVgDYee6AttYVic-PKq3eh-wg@mail.gmail.com>
Message-ID: <24a099d672245db068e12c502da3a3a0@pricom.com.au>
X-Sender: phil@pricom.com.au
User-Agent: Roundcube Webmail/0.8-rc
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 203.206.181.78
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
X-List-Received-Date: Thu, 30 Aug 2012 23:46:45 -0000

Ivo,

Interesting idea - I particularly like the idea of booting from 
arbitrary isos.

Regards,

Phil.


On 2012-08-31 07:20, ivo welch wrote:
> dear grub2 developers:
>
> I have wrestled often with the problems of setting up grub2 on new
> systems.   I know booting is a low-level science in itself, so I dont
> dare to pretend that I know anything.  but I wanted to put up a small
> starting bounty of $500 for a grub2 derivative  type of boot loader,
> to be made available GPL, of course, in the main linux distributions
> (such as ubuntu) if one knowledgeable developer finds this
> interesting.
>
> from the user perspective, this booting system should work as 
> follows:
>
> if the user holds any key during the boot process, the new "B" loader
> (call it bootauto.bin) would scan all available partitions for
> bootable systems (such as Windows, linux, freebsd, etc.) and all root
> partitions for *.iso files, and present the user with a list of what
> it found where, and put the default selection line on the OS that was
> most recently booted.  the user should be able to select one of 
> these,
> and then proceed booting from them.  the user presumably could also
> enter command line options at this stage, choose a common option 
> (such
> as "rescue", "single user", or "single user read-only"), or possibly
> see all kernels, including older ones.  bootauto.bin obviously needs 
> a
> whole lot more intelligence at boot time than what grub2 has.
>
> if the user does not hold down a key, then bootauto.bin would boot
> whatever it booted last, without delay.
>
> the setup is similar to an OSX boot, where holding down an "ALT" key
> presents all bootable OSs that are found.
>
> there would be no more grub configuration files, grub-install
> commands, etc.  bootauto.bin would do it all.  bootauto.bin would
> presumably always reside in a fixed spot, such as /bootauto.bin, and
> all that the boot sector would have to do would be to find it and 
> pass
> control to it.
>
> from a user perspective, creating live USB flash sticks with multiple
> OSs, or booting from another hard disk now becomes much simpler.  end
> users only need to connect the bootable device or connect USB stick
> with a couple of ISOs on them, and it just works.
>
> the system-wide first-time installation of the bootloader would
> consist of one command that copies the bootauto.bin file to a
> designated partition and writes the bootsector.  "bootauto-install
> /dev/sda /mnt/sda1" would install the boot sector on /dev/sda that
> chain loads the B loader bootauto.bin on mnt/sda1/bootauto.bin
> (whatever file system /mnt/sda1/ uses; could be ntfs, ext4, etc). 
>  the
> only error should be that /mnt/sda1 cannot be written.  no mysterious
> chroots, no --binds, no uuids, no grub configuration file
> consultation.  no problems if disks get rearranged on the next boot.
> simple.
>
> it doesnt have to work on legacy systems more than 5 years old,
> either.  this is to move forward. /bootauto.bin can be big.
>
> if interested, send me a personal email, please.  I will pay upon
> completion (or put it into an escrow account at the FSF or another
> reasonable place).  maybe some others will supplement the funding---I
> know that $500 wont pay for it all.  I just wanted to start the ball
> rolling, and put my money where my mouth is.
>
> sincerely,
>
> /iaw----
> Ivo Welch (ivo.welch@gmail.com)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

-- 
Philip Rhoades

GPO Box 3411
Sydney NSW	2001
Australia
E-mail:  phil@pricom.com.au


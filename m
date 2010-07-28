Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oe80J-0003xC-3N
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 10:53:07 -0400
Received: from [140.186.70.92] (port=58070 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oe80G-0003wz-0k
	for grub-devel@gnu.org; Wed, 28 Jul 2010 10:53:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Oe80A-0002AS-10
	for grub-devel@gnu.org; Wed, 28 Jul 2010 10:53:03 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:48642)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Oe809-0002AL-RX
	for grub-devel@gnu.org; Wed, 28 Jul 2010 10:52:57 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 15B80D3C5;
	Wed, 28 Jul 2010 10:52:56 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 7D534D41C; Wed, 28 Jul 2010 10:52:53 -0400 (EDT)
Date: Wed, 28 Jul 2010 10:52:52 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100728145252.GB2632@caffeine.csclub.uwaterloo.ca>
References: <4C4E2FC5.10607@gmail.com>
	<20100727152625.GX2632@caffeine.csclub.uwaterloo.ca>
	<4C4F7289.2090106@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C4F7289.2090106@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: Big Endian fix patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Jul 2010 14:53:05 -0000

On Tue, Jul 27, 2010 at 07:58:01PM -0400, Doug Nazar wrote:
> It is an ISO image. That's what has me steamed. I'm not sure how I'm  
> still getting errors. First I was doing a Gentoo install but there were  
> a few too many decisions I wasn't sure about for PPC and I was having  
> problems cross-compiling some packages. So I grabbed an Ubuntu image and  
> it would randomly error out on different packages. I'm not too familiar  
> with Ubuntu but finally figured out how to nfs mount the image over the  
> cdrom mount point. Then found that adding extra drives caused the  
> openbios aliases to change and the boot command wouldn't work with the  
> full paths. After checking the openbios source found it ignores  
> boot-device, boot-file etc. so I ended up open-coding the boot-command  
> as a load & go to get grub to boot.

I have booted Debian powerpc on qemu before without any issues.
It just worked.  Well initially the install couldn't boot because it
was using quik at the time (oldworld mac emulation), and the ramdisk
image was too large for quik.  I fixed quik to support larger ramdisks
(and ext3 and such just by using a new libe2fs which also broke it).

> Yes, I definitely need some new toys....<sigh>

Well we needed a faster build server for powerpc and the MPC8315 350MHz
with 128MB ram really wasn't doing it.  A dual core 4.2Ghz Power6+
with 4GB ram will be a lot better.

>> So with my patch I am booting of the md raid1 very successfully (other
>> than manually having to fix grub-mkimage run since grub-install doesn't
>> understand the machine yet.  I am working on fixing that now.)
> I didn't have a big problem with grub-mkimage. Used the command
> ./grub-mkimage -O powerpc-ieee1275 -d . -o grubof.modules -p  
> "(/pci/ata-io/ata-3/disk@0,4)/" *.mod

Without a devalias, grub can't find ANY disks on the IBM firmware.
With a devalias created, it works fine.  I suppose this qualifies as a
bug in grub.

> My biggest issue was cross-compiling grub. A couple commands are host  
> run so I had to borrow a copy from my x86 tree. Would there be any  
> interest in extending grub to do this automatically?

Well I haven't had to do that.

> (Although re-reading your sentence I think you meant "having to run  
> grub-mkimage manually"....)

Yes, since grub-install sure didn't do it right.  It has no clue how an
IBM powerpc works.

> Yeah, I'd noticed that some of the original code didn't do this, but I  
> didn't want to make changes to it until I had a test environment.
>
> I just finished building my test arrays. It consists of 13 partitions  
> used to build 4 arrays with a combination of metadata types, raid types,  
> & spares. Then building an lvm on top of that. I'll start running some  
> tests and randomly failing some members.
>
> Does grub display correctly on the p520? I'm having display issues  
> (looks like the lines are too long) and I'm not sure yet if it's grub or  
> openbios. Also, a current version of openbios doesn't just drop in to 
> QEMU.

It is not too bad.  I haven't noticed anything too awful in the display.
It messes up a lot when it starts scrolling the screen though, so I have
to 'clear' and then continue to keep it legible.  The menu looks fine.

> But first some breakfast......;-)

-- 
Len Sorensen


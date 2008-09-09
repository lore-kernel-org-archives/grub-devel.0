Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kcush-0001hu-1r
	for mharc-grub-devel@gnu.org; Tue, 09 Sep 2008 00:31:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kcuse-0001gZ-Rh
	for grub-devel@gnu.org; Tue, 09 Sep 2008 00:31:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kcusd-0001fs-8R
	for grub-devel@gnu.org; Tue, 09 Sep 2008 00:31:08 -0400
Received: from [199.232.76.173] (port=52547 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kcusc-0001fl-RX
	for grub-devel@gnu.org; Tue, 09 Sep 2008 00:31:06 -0400
Received: from lethe.ofobscurity.com ([64.85.165.57]:33861)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Chris.Knadle@coredump.us>)
	id 1Kcusc-0001zv-De
	for grub-devel@gnu.org; Tue, 09 Sep 2008 00:31:06 -0400
Received: from [96.56.121.228] (helo=trelane.local)
	by lethe.ofobscurity.com with esmtpsa
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <Chris.Knadle@coredump.us>) id 1KcusX-0003Yt-6z
	for grub-devel@gnu.org; Tue, 09 Sep 2008 00:31:01 -0400
From: Chris Knadle <Chris.Knadle@coredump.us>
Organization: Coredump
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 9 Sep 2008 00:31:00 -0400
User-Agent: KMail/1.9.9
References: <BAY118-W185261A2D7559216397150DB540@phx.gbl>
In-Reply-To: <BAY118-W185261A2D7559216397150DB540@phx.gbl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="windows-1252"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200809090031.00315.Chris.Knadle@coredump.us>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub and root=label=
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
X-List-Received-Date: Tue, 09 Sep 2008 04:31:09 -0000

On Monday 08 September 2008 9:26:54 pm Greg White wrote:
> >As far as I know, the "root=" line is passed as one of the parameters to
> >the booting kernel, so it shouldn't matter what version of Grub you're
> >using.  For instance, if you're running Linux, look at the Linux kernel
> >documentation for the kernel in /Documentation/kernel-paraemeters.txt --
> >you'll see that one of the parameters the kernel takes is the "root="
> >parameter -- and that support is there regardless of you use an initrd
> >image or not.
> >
> >The label that you need to enter in "root=LABEL=" is the label on the
> >desired PARTITION, not the drive's VOLUME label.  'cfdisk' can list the
> >partition labels along with the device names on the disk.  For doing a
> >double-check, have a look at the 'findfs' command.
>
> kernel-parameters.txt:
> root=		[KNL] Root filesystem
>
> I know I need the root= parameter.  I need a way to point to a label
> instead of hard coding a dev entry and no initrd.

   Are you compiling your own kernel?  i.e. what are you doing to get rid of 
the initrd image requirement?  I ask because all the popular distributions 
that I know of ship kernels that come with (and require) an initrd image by 
default.

   I recently gave a presentation on the subject of compiling the Linux 2.6 
kernel a couple of months ago, and I went into the details of how to build 
the Linux kernel without an initrd image because that's how I like to build 
my own.  The video and other talk materials are available.

     ftp://ftp.coredump.us/kernel-talk_05-13-2008/

> I tried root=LABEL=WD320G in menu.lst and it didn't work.

   What error do you get?  Was it a kernel panic due to not being able to find 
the root filesystem, i.e. "cannot find init"?

> I used e2label to label the hard drive.

   Okay.

> Here is the output from cfdisk:
>                                   cfdisk 2.12r
>
>                               Disk Drive: /dev/sdc
>                        Size: 250059350016 bytes, 250.0 GB
>              Heads: 255   Sectors per Track: 63   Cylinders: 30401
>
>     Name        Flags      Part Type  FS Type          [Label]        Size
> (MB)
> ---------------------------------------------------------------------------
>--- sdc1        Boot        Primary   Linux ext3       [WD320G]    249637.25
> sdc2                       Primary   Linux swap                   419.49
>
> findfs LABEL=WD320G
> /dev/sdc1

   Good, thanks for including that info -- that looks like it checks out.

> My /etc/fstab looks like this and works:
> LABEL=WD320G / auto defaults 1 1

   Good.

> What did I do wrong?

   As far as I can tell the problem is that the kernel you're trying to boot 
doesn't contain the necessary support to find the hard disk.  Running 'lsmod' 
on a kernel that does boot properly (assuming said kernel uses an intrd image 
and thus loads drivers as modules) will give you some clues as to what device 
drivers you'll need to build-in to the kernel if you want to boot up without 
an initrd image.  Running '/sbin/modinfo <module_name>' should give you an 
idea of whether a device driver module is disk related and thus required to 
build-in.

> Thanks,
>
> PS I know the drive is 250GB but labeled 320G.

   Is it?  I didn't notice....

> And sorry for the other post with the wrong subject.

   Thanks for reposting with the right subject.

   -- Chris

-- 

Chris Knadle
Chris.Knadle@coredump.us



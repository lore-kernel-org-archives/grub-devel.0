Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Li8Lc-0008P6-PX
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2009 10:26:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Li8Lb-0008Ox-H9
	for grub-devel@gnu.org; Fri, 13 Mar 2009 10:26:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Li8LX-0008OH-VW
	for grub-devel@gnu.org; Fri, 13 Mar 2009 10:26:51 -0400
Received: from [199.232.76.173] (port=45914 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Li8LX-0008OE-OY
	for grub-devel@gnu.org; Fri, 13 Mar 2009 10:26:47 -0400
Received: from main.gmane.org ([80.91.229.2]:39925 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1Li8LX-00036e-82
	for grub-devel@gnu.org; Fri, 13 Mar 2009 10:26:47 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1Li8LW-00072X-Ht
	for grub-devel@gnu.org; Fri, 13 Mar 2009 14:26:46 +0000
Received: from 65.111.170.175 ([65.111.170.175])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 13 Mar 2009 14:26:46 +0000
Received: from grante by 65.111.170.175 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 13 Mar 2009 14:26:46 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Grant Edwards <grante@visi.com>
Date: Fri, 13 Mar 2009 14:26:28 +0000 (UTC)
Message-ID: <gpdqek$qbs$1@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org> <gp6u7p$sc8$1@ger.gmane.org>
	<48f46e890903101858k73ca6673qc56dac25fad8d0d0@mail.gmail.com>
	<gp8k24$d44$1@ger.gmane.org> <gp9d0l$ad1$1@ger.gmane.org>
	<gp9emh$f30$1@ger.gmane.org> <49B83E6B.1040300@gmail.com>
	<gp9f95$f30$3@ger.gmane.org>
	<48f46e890903111917o204a235s7dd808c79f3c184f@mail.gmail.com>
	<gpb6mm$579$1@ger.gmane.org>
	<48f46e890903130359r2a8eda3enff50f2db108c7174@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: 65.111.170.175
User-Agent: slrn/pre0.9.9-102 (Linux)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Boot delay when using grub.efi on Mac Mini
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
X-List-Received-Date: Fri, 13 Mar 2009 14:26:51 -0000

On 2009-03-13, Peter Cros <pxwpxw8@gmail.com> wrote:

> A brief read of the mininmyth docs suggests it can also run on
> a fat partition on the gpt hard disk.

No, the minimyth kernel doesn't support EFT/GPT partitioned
disks.  It also doesn't support SATA hard drives.  Currently,
it doesn't even know the hard-drive is there. If it did, it
wouldn't know what to do with it.

> You can put an hfs+ partition on a msdos disk, or a fat32
> partition on a gpt disk and grub.efi can handle both. plus
> linux ext2/3.

Right, but the MiniMyth kenel can only handle msdos parition
tables, and Macs will only boot from GPT partioned disks.

> Have you installed the rEFIt boot manager
> http://refit.sourceforge.net/ It simplifies testing and the
> web site has good information on Apple efi booting and some
> history.

Thanks.

> You need to read the Mac OSX bless manual closely to compare
> the options, and experiment.

I've read that man page dozens of times.  It's pretty vague. One
thing that's confusing it talks a lot about "the volume" --
always in the singular.  I can't figure out to what "volume"
refers such that there is never more than one in a system.

> Seems to me the key issue is getting your kernel and system
> running, identity any grub development issues, the other stuff
> can be optimised later.

At this point, there aren't any grub development issues.  Grub
works fine.  The current issues are caused by:

  1) Mac firmware not being able to boot from anything other
     than an HFS+ partion on a GPT partioned drive.

  2) MiniMyth kernel lacks support for EFI/GPT parition tables
     and SATA hard drives.

I'm going to try rebuilding MiniMyth with GPT support so that I
can GPT partition a USB flash drive in hopes of getting the Mac
to boot from it.  I'm also going to try adding AHCI SATA
controller support to MiniMyth so that I can spin down the
hard-drive.
  
> My experience has been with other users of Apple Intel Macs
> bootng Debian/Ubuntu linux and Mac OSX, using grub-pc and
> grub-efi. It helps to have a linux installation on the hard
> drive.

That's sort of heading the wrong direction.  My goal is not to
have to touch the Mac hard-drive at all.  So far, that's not
been possible, but I'm getting closer.

-- 
Grant Edwards                   grante             Yow! We just joined the
                                  at               civil hair patrol!
                               visi.com            




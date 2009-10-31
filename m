Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4NiL-0005LN-Iu
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 19:50:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4NiJ-0005KH-M9
	for grub-devel@gnu.org; Sat, 31 Oct 2009 19:50:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4NiE-0005Jk-Jt
	for grub-devel@gnu.org; Sat, 31 Oct 2009 19:50:30 -0400
Received: from [199.232.76.173] (port=49305 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4NiE-0005Jh-DU
	for grub-devel@gnu.org; Sat, 31 Oct 2009 19:50:26 -0400
Received: from mail-bw0-f215.google.com ([209.85.218.215]:48961)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <theoneandonlyron@gmail.com>) id 1N4NiD-00028V-UL
	for grub-devel@gnu.org; Sat, 31 Oct 2009 19:50:26 -0400
Received: by bwz7 with SMTP id 7so5026954bwz.26
	for <grub-devel@gnu.org>; Sat, 31 Oct 2009 16:50:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer
	:content-transfer-encoding;
	bh=yBSCorS3/enzCKpW7h2IHHZt9697/vyVjIe2cqXMS9U=;
	b=WL4CeH9x7SDP4BQgvs1eU7ObrCKBmEOm4FoQrNnp0kvQ8X9ic2GtBmweh0A5ww/0Ua
	Q2HCl8rBOa553KNZ4ezBs4UUDfeNpbbhXO6CLzIEKc8zKVHANkOu3hwVJuPAvN2waa6C
	R8iTo8nl04gShVfLUZ4dsfxL/3dKlCemUuDBk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer:content-transfer-encoding;
	b=KpkOj8h2yZZ/6CkImwmItksfC7pClf1JGWTzS6nkTXDoc0Vvo/cv96wLVV1yC8ESB6
	eiIISYgqasroDDTWqPBe0YNIf0TrQ8L/uu+JIAVPIzwsqpcmqhFuJqCaYc2SssPVZwdz
	P2rRmAZfZ5+cN+DVVnI6mDM22uzVHNMjPEunc=
Received: by 10.204.24.83 with SMTP id u19mr2559775bkb.22.1257033024362;
	Sat, 31 Oct 2009 16:50:24 -0700 (PDT)
Received: from ?192.168.178.27? (f050128109.adsl.alicedsl.de [78.50.128.109])
	by mx.google.com with ESMTPS id 18sm2880641fkq.7.2009.10.31.16.50.23
	(version=SSLv3 cipher=RC4-MD5); Sat, 31 Oct 2009 16:50:24 -0700 (PDT)
From: Ron <theoneandonlyron@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20091031173046.GA25795@thorin>
References: <1257008516.3149.45.camel@ron-desktop>
	<20091031173046.GA25795@thorin>
Content-Type: text/plain; charset="UTF-8"
Date: Sun, 01 Nov 2009 00:50:22 +0100
Message-ID: <1257033022.4329.58.camel@ron-desktop>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: "error: invalid magic number" when booting from ISO loopback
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
X-List-Received-Date: Sat, 31 Oct 2009 23:50:32 -0000

On Sat, 2009-10-31 at 18:30 +0100, Robert Millan wrote:
> On Sat, Oct 31, 2009 at 06:01:56PM +0100, Ron wrote:
> > Hi,
> > 
> > I was playing around with Grub2 (latest svn version) and its loopback
> > feature and had some problems to boot an ISO. The ISO file is the 32Bit
> > version of Ubuntu 9.10 which is located on a 8GB USB flash drive with
> > one FAT32 partition. I've tried to boot it with the following menu
> > entry:
> > 
> > menuentry "Ubuntu" {
> >     set isofile="/boot/isos/ubuntu-9.10-desktop-i386.iso"
> > 
> >     loopback loop $isofile 
> >     linux (loop)/casper/vmlinuz boot=casper iso-scan/filename=$isofile
> > quiet splash noprompt --
> >     initrd (loop)/casper/initrd.lz
> > }
> > 
> > This entry fails silently and when the commands were executed one by one
> > the linux command shows the error message "error: invalid magic number".
> 
> This error means vmlinuz wasn't read correctly.
> 
> This could be either a problem in loopback/iso9660 or a problem in the
> partition that contains ubuntu-9.10-desktop-i386.iso.
> 
> Can you figure out which applies?  For example, if you put a physical CD
> with ubuntu-9.10-desktop-i386.iso in the drive and access it from
> GRUB (via ata.mod), are you able to load Linux this way?
> 

I'm sorry but right now I can't burn a CD. But I made some more test
with the ISO file that doesn't work and the copy from it that does work.
As I've mentioned both files shows the same correct MD5 sum under Linux.
Also GRUB shows with the ls command the same file size of 723488768
Bytes (690 MiB) for both of them. But the output of the blocklist
command is looking wrong.

blocklist output for the ISO that doesn't work:
11833144+161304, 13766112+8, 13853680+218800, 14072488+118288

blocklist output for the ISO that does work:
15128592+328728, 11652008+16, 11654088+1792, 11655888+8,11655912+440,
12089440+16, 12404120+126080, 12530256+99464, 12629728+761984, 13413432
+94536

So if you sum up the sectors from the ISO that doesn't work and multiply
it with 512 you get only 255180800 Bytes (243 MiB). It looks like the
blocklist command encounters an error and exits before it is done, but
no error message is visible.

Some more info that may help.

blocklist output from the vmlinuz file from the mounted ISO file (both
ISO files show the same output):
1384372+7598, 1391970[0-224]

fdisk -lu output from the USB flash drive:
Disk /dev/sdb: 8086 MB, 8086618112 bytes
255 heads, 63 sectors/track, 983 cylinders, total 15794176 sectors
Units = sectors of 1 * 512 = 512 bytes
Disk identifier: 0x2c6b7369

   Device Boot      Start         End      Blocks   Id  System
/dev/sdb1   *          63    15791894     7895916    b  W95 FAT32




Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHaO3-0008OY-05
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 02:51:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHaO1-0008OO-7x
	for grub-devel@gnu.org; Wed, 23 Jan 2008 02:51:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHaNy-0008NC-R1
	for grub-devel@gnu.org; Wed, 23 Jan 2008 02:51:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHaNy-0008N9-O8
	for grub-devel@gnu.org; Wed, 23 Jan 2008 02:51:02 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JHaNy-0003oN-Ax
	for grub-devel@gnu.org; Wed, 23 Jan 2008 02:51:02 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <proski@gnu.org>) id 1JHaNx-000671-HL
	for grub-devel@gnu.org; Wed, 23 Jan 2008 02:51:01 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 23 Jan 2008 02:51:01 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 23 Jan 2008
	02:51:00 -0500
Message-ID: <20080123025100.kom2z5wm2o0okk40@webmail.spamcop.net>
Date: Wed, 23 Jan 2008 02:51:00 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20080121165209.GA2557@thorin> <1200937626.4686.17.camel@dv>
	<20080121210641.GC15119@thorin> <1200967864.32578.52.camel@dv>
	<20080122140251.GB11484@thorin>
	<20080122095543.tou1iwfz5woc08c4@webmail.spamcop.net>
	<20080122151701.GB13487@thorin>
In-Reply-To: <20080122151701.GB13487@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] memdisk + grub-mkrescue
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
X-List-Received-Date: Wed, 23 Jan 2008 07:51:05 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Tue, Jan 22, 2008 at 09:55:43AM -0500, Pavel Roskin wrote:
>> >On Mon, Jan 21, 2008 at 09:11:04PM -0500, Pavel Roskin wrote:
>> >>
>> >>I wish I could use it on PowerPC to work around the "claim failed"
>> >>problem, but I'll still need to link "memdisk" and "cpio" with
>> >>grub-mkimage.
>> >
>> >I don't understand.  How would this work around the problem?
>>
>> It would work around the problem if appending modules to kernel.elf
>> with grub-mkimage could be completely avoided.
>
> Ah, I see.  But as you point out, you still need memdisk and cpio.  Maybe =
we
> could put these two in kernel when we have "grub-mkimage -m" support for E=
LF,
> but it looks very ugly to me! :-)

I think I'll submit a patch that introduces the gap between the core =20
end and the modules.  It's better that nothing.  There was a gap =20
before, just much bigger.

>> >>I have a patch for PowerPC, but I think I'll hold it until your patch i=
s
>> >>committed.  I could change my patch to be more in-sync with i386, in
>> >>particular use /boot/grub as the blessed directory.
>> >
>> >Cool!  Could you send it to the list?  I'd like to see if it'll work on
>> >i386-elf targets.
>>
>> OK, attached.  Sorry, this mailer would break the patch otherwise.
>
> Ah, I think I missunderstood.  I thought you implemented "grub-mkimage -m"
> switch.

Sorry, not yet.

>> +# Make GRUB rescue image
>> +# Copyright (C) 1999,2000,2001,2002,2003,2004,2005,2006,2007  Free =20
>>  Software Foundation, Inc.
>
> Missing 2008 here.
>
>> +map_file=3D`mktemp`
>> +cat >${map_file} <<EOF
>> +# EXTN          XLate   CREATOR   TYPE     Comment
>> +grub.img        Raw     'UNIX'    'tbxi'   "bootstrap"
>> +EOF
>
> How standard is this format?  Is this targetted only at one OFW vendor?

The text format is probably specific to genisoimage.  But the =20
attributes themselves are used by PowerPC based Apple machines.  Macs =20
look for bootloader in the "blessed" directory.  The bootloader should =20
have "tbxi" type.

I haven't tried to emulate CHRP and PREP yet.  I know that Fedora =20
LiveCD generator uses additional tricks for both.  I think it's =20
possible to support them.

>> +genisoimage -hfs -part -no-desktop -r -J -o ${output_image} \
>> + -map ${map_file} -hfs-bless ${boot_dir} ${iso_dir}
>
> Same here.

It's all hfs specific.

> Perhaps this should be mentioned in --help or something?

Maybe.

> In the future we could add --image-type=3D options for other platforms
> like i386-pc does with floppy/cdrom ?

My Mac has no floppy, but if qemu emulates it correctly, I could try it.

I understand that PREP need some "boot image" that needs to be put on =20
the CD, so that's another possible image type.

--=20
Regards,
Pavel Roskin



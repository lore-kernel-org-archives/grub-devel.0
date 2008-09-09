Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kd4d8-0007Gu-So
	for mharc-grub-devel@gnu.org; Tue, 09 Sep 2008 10:55:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kd4d6-0007FZ-RD
	for grub-devel@gnu.org; Tue, 09 Sep 2008 10:55:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kd4d4-0007EF-2X
	for grub-devel@gnu.org; Tue, 09 Sep 2008 10:55:44 -0400
Received: from [199.232.76.173] (port=51852 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kd4d3-0007EA-Tz
	for grub-devel@gnu.org; Tue, 09 Sep 2008 10:55:41 -0400
Received: from bay0-omc1-s34.bay0.hotmail.com ([65.54.246.106]:10175)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pcguy11@live.com>) id 1Kd4d3-0000pM-K2
	for grub-devel@gnu.org; Tue, 09 Sep 2008 10:55:41 -0400
Received: from BAY118-W27 ([207.46.8.190]) by bay0-omc1-s34.bay0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.3959); 
	Tue, 9 Sep 2008 07:55:39 -0700
Message-ID: <BAY118-W277957CCBF280E7AE3637ADB540@phx.gbl>
X-Originating-IP: [76.197.181.101]
From: Greg White <pcguy11@live.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 9 Sep 2008 09:55:39 -0500
Importance: Normal
In-Reply-To: <200809090031.00315.Chris.Knadle@coredump.us>
References: <BAY118-W185261A2D7559216397150DB540@phx.gbl>
	<200809090031.00315.Chris.Knadle@coredump.us>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginalArrivalTime: 09 Sep 2008 14:55:39.0544 (UTC)
	FILETIME=[1FD36980:01C9128C]
X-detected-kernel: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Subject: RE: grub and root=label=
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
X-List-Received-Date: Tue, 09 Sep 2008 14:55:45 -0000


> On Monday 08 September 2008 9:26:54 pm Greg wrote:
>>>As far as I know=2C the "root=3D" line is passed as one of the parameter=
s to
>>>the booting kernel=2C so it shouldn't matter what version of Grub you're
>>>using. For instance=2C if you're running Linux=2C look at the Linux kern=
el
>>>documentation for the kernel in /Documentation/kernel-paraemeters.txt --
>>>you'll see that one of the parameters the kernel takes is the "root=3D"
>>>parameter -- and that support is there regardless of you use an initrd
>>>image or not.
>>>
>>>The label that you need to enter in "root=3DLABEL=3D" is the label on th=
e
>>>desired PARTITION=2C not the drive's VOLUME label. 'cfdisk' can list the
>>>partition labels along with the device names on the disk. For doing a
>>>double-check=2C have a look at the 'findfs' command.
>>
>> kernel-parameters.txt:
>> root=3D [KNL] Root filesystem
>>
>> I know I need the root=3D parameter. I need a way to point to a label
>> instead of hard coding a dev entry and no initrd.
>
> Are you compiling your own kernel? i.e. what are you doing to get rid of
> the initrd image requirement? I ask because all the popular distributions
> that I know of ship kernels that come with (and require) an initrd image =
by
> default.

Yes I am compiling my own kernel.  I am compiling everything I need into th=
e kernel.  The policy (written by the previous admin) is to compile everyth=
ing in as the kernel runs faster and is more secure.  There is no =3Dm in t=
he .config only =3Dy or =3Dn.

> I recently gave a presentation on the subject of compiling the Linux 2.6
> kernel a couple of months ago=2C and I went into the details of how to bu=
ild
> the Linux kernel without an initrd image because that's how I like to bui=
ld
> my own. The video and other talk materials are available.
>
> ftp://ftp.coredump.us/kernel-talk_05-13-2008/

I will look at it this afternoon.

>> I tried root=3DLABEL=3DWD320G in menu.lst and it didn't work.
>
> What error do you get? Was it a kernel panic due to not being able to fin=
d
> the root filesystem=2C i.e. "cannot find init"?

VFS: cannot open root device "LABEL=3DWD320G" on unknown-block(0=2C0)
please append a correct "root=3D" boot option
Kernel Panic-not syncing VFS: unable to mount root fs on unknown-block(0=2C=
0)
and the caps lock and scroll lock lights flash.

>> I used e2label to label the hard drive.
>
> Okay.
>
>> Here is the output from cfdisk:
>> cfdisk 2.12r
>>
>> Disk Drive: /dev/sdc
>> Size: 250059350016 bytes=2C 250.0 GB
>> Heads: 255 Sectors per Track: 63 Cylinders: 30401
>>
>> Name Flags Part Type FS Type [Label] Size
>> (MB)
>> ------------------------------------------------------------------------=
---
>>--- sdc1 Boot Primary Linux ext3 [WD320G] 249637.25
>> sdc2 Primary Linux swap 419.49
>>
>> findfs LABEL=3DWD320G
>> /dev/sdc1
>
> Good=2C thanks for including that info -- that looks like it checks out.
>
>> My /etc/fstab looks like this and works:
>> LABEL=3DWD320G / auto defaults 1 1
>
> Good.
>
>> What did I do wrong?
>
> As far as I can tell the problem is that the kernel you're trying to boot
> doesn't contain the necessary support to find the hard disk. Running 'lsm=
od'
> on a kernel that does boot properly (assuming said kernel uses an intrd i=
mage
> and thus loads drivers as modules) will give you some clues as to what de=
vice
> drivers you'll need to build-in to the kernel if you want to boot up with=
out
> an initrd image. Running '/sbin/modinfo ' should give you an
> idea of whether a device driver module is disk related and thus required =
to
> build-in.

Everything is compiled in.  There are no modules.  Everytime I run a make m=
enuconfig and make a change I do a grep for =3Dm in the .config.
grep '=3Dm' .config

Does it matter if I am compiling kernel 2.6.21.7?  I know it is an old kern=
el=2C but it is what I must work with.

>> Thanks=2C
>>
>> PS I know the drive is 250GB but labeled 320G.
>
> Is it? I didn't notice....
>
>> And sorry for the other post with the wrong subject.
>
> Thanks for reposting with the right subject.
>
> -- Chris
>
> --
>
> Chris Knadle
> Chris.Knadle@coredump.us

_________________________________________________________________
Stay up to date on your PC=2C the Web=2C and your mobile phone with Windows=
 Live.
http://clk.atdmt.com/MRT/go/msnnkwxp1020093185mrt/direct/01/=



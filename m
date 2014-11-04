Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XlXtb-0007jE-D2
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2014 01:47:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35884)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlXtU-0007hv-6f
	for grub-devel@gnu.org; Tue, 04 Nov 2014 01:47:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlXtO-0006s5-2s
	for grub-devel@gnu.org; Tue, 04 Nov 2014 01:47:08 -0500
Received: from [50.115.112.57] (port=45237 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlXtN-0006rv-OY
	for grub-devel@gnu.org; Tue, 04 Nov 2014 01:47:02 -0500
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:49925
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XlXtL-0044dw-9L
	for grub-devel@gnu.org; Mon, 03 Nov 2014 23:46:59 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: workaround install boot on btrfs with windows partition scheme
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20141104085010.20a1a04a@opensuse.site>
Date: Mon, 3 Nov 2014 23:46:58 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <AAA3B49C-78FD-4D38-8CE4-E6E85D9D084F@colorremedies.com>
References: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
	<CAA91j0UzByopA2oimUwba=bcuOcU47XHq1Leb8+CvbYTvWK5Fg@mail.gmail.com>
	<128E41CD-F94A-4CAF-A90E-C6F007AFE28A@colorremedies.com>
	<20141102083701.56e93821@opensuse.site>
	<A310868A-0177-4B8D-B6C6-28B6D3360749@colorremedies.com>
	<20141103083637.09a9ec80@opensuse.site>
	<1D5B0DD1-84FC-40CF-AC86-24157DB502BF@colorremedies.com>
	<20141103232951.0cd1b111@opensuse.site>
	<783F70DC-0992-4337-859B-82963BB48838@colorremedies.com>
	<20141104085010.20a1a04a@opensuse.site>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Tue, 04 Nov 2014 06:47:14 -0000


On Nov 3, 2014, at 10:50 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:

> =D0=92 Mon, 3 Nov 2014 14:05:24 -0700
> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>> On Nov 3, 2014, at 1:29 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>=20
>>> =D0=92 Mon, 3 Nov 2014 12:36:24 -0700
>>> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:=

>>>=20
>>>>=20
>>>> On Nov 2, 2014, at 10:36 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>>>=20
>>>>> =D0=92 Sun, 2 Nov 2014 15:19:43 -0700
>>>>> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82=
:
>>>>>=20
>>>>>>=20
>>>>>> On Nov 1, 2014, at 11:37 PM, Andrei Borzenkov =
<arvidjaar@gmail.com> wrote:
>>>>>>>=20
>>>>>>> So far nobody suggested solution for grubenv on unwritable =
location.
>>>>>>> Not to mention implementation =E2=80=A6
>>>>>>=20
>>>>>> Put grubenv on 0xEA/BIOSboot as well.=20
>>>>>=20
>>>>> Please provide scheme how grub can reliably identify which of =
multiple
>>>>> grub partitions on multiple disks is *the* partition where grubenv =
is
>>>>> located.=20
>>>>=20
>>>> Why would the policy be any different than it is now? This isn't a =
new problem, we already have multiple MBR gaps and hence multiple =
core.img instances.
>>>=20
>>> Exactly. We have multiple core.img but single location for grub =
state
>>> and configuration information. It does not matter which core.img is
>>> loaded as long as they all refer to the same /boot/grub.
>>=20
>> Which is fragile, BTW, because if Linux /boot becomes corrupt, now I =
don't even get a GRUB menu and can't boot any other OS on the same =
system, e.g. Windows or a 2nd Linux instance. GRUB as installed to a =
device should be completely self contained, it means fewer single points =
of failure.
>=20
> It is self contained if you treat /boot/grub as bootloader partition.
> You are free to create separate filesystem for it and keep it =
unmounted
> by default.

Sure but no distro actually does this, and we're all making an even =
worse mistake with /boot/efi being persistently mounted for no good =
reason also.


>=20
>>=20
>>=20
>>> How can
>>> multiple core.img refer to the same 0xEA partition to be sure they =
read
>>> (and write!) the same grubenv?
>>=20
>> There's no assurance they do this now. Multiple core.img can have =
multiple roots on multiple devices, so each may point to different =
grubenv anyway. We can't be sure they all point to the same grubenv in =
any case.
>>=20
>> HOWEVER, I understand the confusion, it's my fault. 0xEA proposed by =
Bootloaderspec is FAT32 to be used for Linux /boot and shared. That has =
all sorts of problems that aren't relevant in this thread, but it's not =
the equivalent of BIOSboot on GPT, which is an unformatted partition.
>>=20
>> I'm suggesting an MBR partition type, equivalent to the BIOSboot =
partition, for embedding core.img instead of the MBR gap, so that there =
is always a reliable location for GRUB. If devs want it FAT32 like on =
UEFI, fine. If you want it unformatted like BIOSboot, fine. I have =
nothing to say about that. I just want to see the primary use case for =
installing GRUB on MBR partition drives to actually be the primary use =
case, rather than seemingly always having to fallback on special cases.
>>=20
>> For example on Fedora, since the installer change, they no longer use =
grub-install --force to install GRUB to ext4 /boot and this has really =
made a lot of users angry and most of them refuse to learn how to =
install it manually instead they claim to have moved to different =
distributions that still use --force by default.=20
>>=20
>> For example, opensuse's GUI installer still uses --force by default, =
which by definition is a special case. Their *default* most common case, =
is now using a workflow explicitly not recommended by GRUB upstream. And =
the reason why is because the simple case, installing to MBR gap, is =
unreliable. It has been for a very long time.
>>=20
>>=20
>>=20
>>>=20
>>>> There is no real change other than explicitly defining a suitably
>>> sized partition for GRUB's things to go in, rather than depending on
>>> an unreliable location, i.e. the MBR gap which often is either too
>>> small or could just as likely be used by something else since it's =
not
>>> reserved space for anyone.
>>>>=20
>>>>>=20
>>>>> And it still should work when embedding bootloader in partition. =
Both
>>>>> with and without blocklists.
>>>>=20
>>>> I'm not asking for any one else's workflow to become broken. I'm =
saying the primary workflow should be, primary, as in, consistent =
regardless of the file system used.
>>>=20
>>> Please explain how grub should know when to access =
/boot/grub/grubenv
>>> and when to access 0xEA partition.
>>=20
>> Move core.img+grubenv+grub.cfg to the same partition. Do this for =
UEFI's ESP, and BIOSBoot, and a suitable explicit partition as =
replacement for MBR gap.
>>=20
>=20
> How do you edit grub.cfg which is now in raw partition?

# DO NOT EDIT THIS FILE
#
# It is automatically generated by grub2-mkconfig using templates

It's explicitly not user domain. Arguably 3rd party tools shouldn't be =
editing it either.

Instead there should be a simple drop in script format to inform GRUB =
how to boot other OS's, or trees, on the system. Then grub.cfg doesn't =
need to be edited by either user or distribution, let alone shared among =
multiple distributions (which is really quite an ugly mess). But still =
permits distributions to modify GRUB menu entries by creating/managing =
distro specific boot scripts. Very simple ones. This is probably the =
most useful aspect of Bootloaderspec.


>=20
>> This is also easier to replicate across multiple disks, for raid1/5/6 =
booting.
>>=20
>=20
> Which of replica across multiple disks holds *the* authoritative copy
> of grubenv and grub.cfg?

Well in a perfect world they'd all be identical, made so at grub-install =
and mkconfig time, so it wouldn't matter. This envisions agreement to =
follow a spec, including shared space for bootloader configuration drop =
in scripts. No one is touching the grub.cfg, or anyone else's scripts. =
Each distro manages their own scripts.

In reality, each device could have a core.img and grubenv produced by a =
distro specific GRUB, in which case it's up to the BIOS and whether the =
grub.cfg it effectively causes to load was created to include awareness =
of other OS's on the system. It's no different than now except the =
grubenv is co-located with core.img so that it's ensured to be in a =
reliable read/write location. Plus grubenv isn't user domain either, =
we're supposed to use grub-editenv not directly edit the file.


Chris Murphy



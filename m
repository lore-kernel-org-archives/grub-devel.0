Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xl3V9-000148-78
	for mharc-grub-devel@gnu.org; Sun, 02 Nov 2014 17:19:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46304)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xl3V1-0000xx-RL
	for grub-devel@gnu.org; Sun, 02 Nov 2014 17:19:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xl3Uv-00068A-O5
	for grub-devel@gnu.org; Sun, 02 Nov 2014 17:19:51 -0500
Received: from [50.115.112.57] (port=55691 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Xl3Uv-00067z-EZ
	for grub-devel@gnu.org; Sun, 02 Nov 2014 17:19:45 -0500
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:57249
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1Xl3Uu-004OTY-10
	for grub-devel@gnu.org; Sun, 02 Nov 2014 15:19:44 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: workaround install boot on btrfs with windows partition scheme
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20141102083701.56e93821@opensuse.site>
Date: Sun, 2 Nov 2014 15:19:43 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <A310868A-0177-4B8D-B6C6-28B6D3360749@colorremedies.com>
References: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
	<CAA91j0UzByopA2oimUwba=bcuOcU47XHq1Leb8+CvbYTvWK5Fg@mail.gmail.com>
	<128E41CD-F94A-4CAF-A90E-C6F007AFE28A@colorremedies.com>
	<20141102083701.56e93821@opensuse.site>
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
X-List-Received-Date: Sun, 02 Nov 2014 22:19:57 -0000


On Nov 1, 2014, at 11:37 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:

> =D0=92 Sat, 1 Nov 2014 19:34:56 -0600
> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>> On Oct 30, 2014, at 6:42 AM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>>=20
>>> I still believe this is more flexible; in particular, /boot/grub on
>>> btrfs has problems with unwritable grubenv (quite a few people are =
hit
>>> by this now, when openSUSE defaults to single btrfs partition) so
>>> having separate /boot as ext2 makes sense.
>>=20
>> Hmm, interesting. What's the nature of this problem with grubenv on =
btrfs? Is the current grubenv code expecting the file to be contiguous, =
and due to COW on btrfs it ends up not being contiguous? Does setting =
xattr +C on grubenv fix the problem?
>>=20
>=20
> btrfs code does not execute hooks so block list collection always =
gives
> empty block list and file size 0. That's unfortunate, because it also
> means e.g. progress display is not possible.
>=20
> btrfs data is checksummed so overwriting it would involve recomputing
> checksums and replacing them. It is not possible to do in place =
because
> checksums are checksummed themselves ... you get the idea.
>=20
> btrfs can be on multiple devices so we cannot even expect grubenv to =
be
> located on single disk; and blocklists simply do not support it.
>=20
> btrfs can be compressed so you cannot even expect that new data will
> fit into existing space.

All the more reason for it to go in its own partition, rather than in =
some tiny area, or multiple tiny areas in filesystems. It's taken years =
to coordinate these things.


>=20
>> Having separate /boot on ext was fine as a short/medium term work =
around, but /boot on btrfs has use case benefits so it really needs to =
work eventually.
>>=20
>=20
> So far nobody suggested solution for grubenv on unwritable location.
> Not to mention implementation =E2=80=A6

Put grubenv on 0xEA/BIOSboot as well. It's GRUB's partition it can put =
anything it wants there, exactly where it expects to always find it. No =
coordination with filesystem groups required. I don't see any of the =
fundamental behaviors about Btrfs you're referring to changing anytime =
soon because it's simply how the fs works, they aren't bugs. So either =
GRUB gets its own partition with exclusive domain, or it continues to be =
hobbled by filesystem dependencies like needing to be forced installed =
on ext, can't be installed at all to XFS, and barely fits in 64KB on the =
Btrfs pad.

It's not like there's a shortage of partitions. And for future proofing =
this, enable GRUB to use more than one such partition. So if there's a =
1MB 0xEA/BIOSboot and one day more space is needed, just add another =
one.


Chris Murphy=


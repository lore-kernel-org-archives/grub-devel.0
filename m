Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XlNQd-0000vU-Gr
	for mharc-grub-devel@gnu.org; Mon, 03 Nov 2014 14:36:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39298)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlNQU-0000pw-VC
	for grub-devel@gnu.org; Mon, 03 Nov 2014 14:36:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlNQO-00015K-Tp
	for grub-devel@gnu.org; Mon, 03 Nov 2014 14:36:30 -0500
Received: from [50.115.112.57] (port=60645 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XlNQO-000154-KO
	for grub-devel@gnu.org; Mon, 03 Nov 2014 14:36:24 -0500
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:56092
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XlNQN-003mTP-CM
	for grub-devel@gnu.org; Mon, 03 Nov 2014 12:36:23 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: workaround install boot on btrfs with windows partition scheme
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20141103083637.09a9ec80@opensuse.site>
Date: Mon, 3 Nov 2014 12:36:24 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <1D5B0DD1-84FC-40CF-AC86-24157DB502BF@colorremedies.com>
References: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
	<CAA91j0UzByopA2oimUwba=bcuOcU47XHq1Leb8+CvbYTvWK5Fg@mail.gmail.com>
	<128E41CD-F94A-4CAF-A90E-C6F007AFE28A@colorremedies.com>
	<20141102083701.56e93821@opensuse.site>
	<A310868A-0177-4B8D-B6C6-28B6D3360749@colorremedies.com>
	<20141103083637.09a9ec80@opensuse.site>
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
X-List-Received-Date: Mon, 03 Nov 2014 19:36:37 -0000


On Nov 2, 2014, at 10:36 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:

> =D0=92 Sun, 2 Nov 2014 15:19:43 -0700
> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>> On Nov 1, 2014, at 11:37 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>>=20
>>> So far nobody suggested solution for grubenv on unwritable location.
>>> Not to mention implementation =E2=80=A6
>>=20
>> Put grubenv on 0xEA/BIOSboot as well.=20
>=20
> Please provide scheme how grub can reliably identify which of multiple
> grub partitions on multiple disks is *the* partition where grubenv is
> located.=20

Why would the policy be any different than it is now? This isn't a new =
problem, we already have multiple MBR gaps and hence multiple core.img =
instances. There is no real change other than explicitly defining a =
suitably sized partition for GRUB's things to go in, rather than =
depending on an unreliable location, i.e. the MBR gap which often is =
either too small or could just as likely be used by something else since =
it's not reserved space for anyone.

>=20
> And it still should work when embedding bootloader in partition. Both
> with and without blocklists.

I'm not asking for any one else's workflow to become broken. I'm saying =
the primary workflow should be, primary, as in, consistent regardless of =
the file system used.

>=20
>> It's GRUB's partition it can put anything it wants there, exactly =
where
> it expects to always find it. No coordination with filesystem groups
> required. I don't see any of the fundamental behaviors about Btrfs
> you're referring to changing anytime soon because it's simply how the
> fs works, they aren't bugs. So either GRUB gets its own partition with
> exclusive domain, or it continues to be hobbled by filesystem
> dependencies like needing to be forced installed on ext, can't be
> installed at all to XFS, and barely fits in 64KB on the Btrfs pad.
>>=20
>> It's not like there's a shortage of partitions.
>=20
> There is in real life.

Not really. There's a shortage of primary partitions on MBR but *if* =
GRUB boot.img is permitted on the MBR, which is the default use case, =
then primary partitions aren't needed for core.img+grubenv+grub.cfg, =
those can go on an extended partition. And then even if Linux /boot is =
corrupt, I could still get a working GRUB menu that will permit me to =
boot e.g. Windows on the same disk. Right now this fails.


Chris Murphy



Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S3CQF-0002cr-O7
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2012 15:16:19 -0500
Received: from eggs.gnu.org ([208.118.235.92]:55135)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3CQA-0002WA-SO
	for grub-devel@gnu.org; Thu, 01 Mar 2012 15:16:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3CPp-0005Rv-O1
	for grub-devel@gnu.org; Thu, 01 Mar 2012 15:16:14 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:52706)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S3CPp-0005RU-Kj
	for grub-devel@gnu.org; Thu, 01 Mar 2012 15:15:53 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 4A51E109F; Thu,  1 Mar 2012 15:15:52 -0500 (EST)
Date: Thu, 1 Mar 2012 15:15:52 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120301201552.GG22241@caffeine.csclub.uwaterloo.ca>
References: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
	<4F4FD706.7030204@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F4FD706.7030204@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Thu, 01 Mar 2012 20:16:18 -0000

On Thu, Mar 01, 2012 at 09:07:34PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 01.03.2012 20:47, Lennart Sorensen wrote:
> >root@rceng03new:~# /usr/sbin/grub-probe --device /dev/md1 --target=3Dp=
artmap
> >/usr/sbin/grub-probe: error: disk `mduuid/dc00bd3a0e9491bb0b66fa8b9246=
c2e8' not found.
> Is the uuid correct?

Yes.  No idea about mduuid/ in front, but it matches the uuid I see in
mdadm --detail /dev/md1 (other that it has : every 8 characters).

> >That seems wrong.
> >
> >So does:
> >
> >root@rceng03new:~# /usr/sbin/grub-probe --device /dev/md0 --target=3Dp=
artmap
> >/usr/sbin/grub-probe: error: Couldn't find physical volume `(null)'. C=
heck your device.map.
> The problem is that code stops scanning as soon as it detects enough
> devices to read from RAID.

So why is it complaining if it has what it needs?

> >root@rceng03new:~# cat /proc/mdstat
> >Personalities : [raid1] [raid6] [raid5] [raid4]
> >md1 : active raid5 sdd3[4] sdc3[3](F) sda3[0] sdb3[1]
> >       284773376 blocks super 1.2 level 5, 512k chunk, algorithm 2 [3/=
3] [UUU]
> >
> >md0 : active raid1 sdd2[2] sda2[0] sdb2[1]
> >       976884 blocks super 1.2 [3/3] [UUU]
> >
> >unused devices:<none>
> >
> >grub-install never seems to generate a device.map file anymore either,
> >although --recheck happily deletes it for me.
> >
> >What is supposed to generate the /boot/grub/device.map these days?
> Nothing, it's not used by default anymore and its main use is manual
> override.

Should grub-probe be suggesting checking your device.map if it doesn't
exist and doesn't need it?  That's confusing.

--=20
Len Sorensen


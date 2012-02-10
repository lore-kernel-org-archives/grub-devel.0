Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvvtZ-0004rt-1N
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 14:12:33 -0500
Received: from eggs.gnu.org ([140.186.70.92]:45008)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvtW-0004rL-HA
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:12:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvtS-0004Cs-KJ
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:12:30 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:45834
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvtS-0004Cm-Ho
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:12:26 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 56BFBEE2; Fri, 10 Feb 2012 14:12:26 -0500 (EST)
Date: Fri, 10 Feb 2012 14:12:26 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210191226.GI27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<20120209193301.GX27742@caffeine.csclub.uwaterloo.ca>
	<20120209205045.GY27742@caffeine.csclub.uwaterloo.ca>
	<20120209205603.GZ27742@caffeine.csclub.uwaterloo.ca>
	<4F34509C.5050005@gmail.com>
	<20120210155450.GB27742@caffeine.csclub.uwaterloo.ca>
	<4F3541A4.10502@gmail.com>
	<20120210181823.GD27742@caffeine.csclub.uwaterloo.ca>
	<4F356983.40905@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F356983.40905@gmail.com>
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
X-List-Received-Date: Fri, 10 Feb 2012 19:12:31 -0000

On Fri, Feb 10, 2012 at 08:01:23PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> I agree that it should be fixed but the question is how.

I can't think of a way that would work if the disks were in fact using
different setups, which they could be.

> No

OK, fair enough if the below worked then.

> >   Currently it only
> >tries to include partition table support for grub_device, which being
> >an md raid returns nothing.
> This is a problem. It should return the partmap of underlying device
> and we have code for that. What does grub-probe -t partmap -d
> /dev/mdX is?

root@rceng03new:~# grub-probe -t partmap -d /dev/md0

root@rceng03new:~#

So that would be a problem of course.

root@rceng03new:~# cat /proc/mdstat=20
Personalities : [raid1] [raid6] [raid5] [raid4]=20
md1 : active raid5 sda3[0] sdb3[1]
      284773376 blocks super 1.2 level 5, 512k chunk, algorithm 2 [3/2] [=
UU_]
     =20
md0 : active raid1 sda2[0] sdb2[1]
      976884 blocks super 1.2 [2/2] [UU]
     =20
unused devices: <none>

md0 is /boot
md1 is /

When I do the final install I will probably but lvm on md1 and put /
and swap and other things on that.

--=20
Len Sorensen


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA4KV-0003S5-G6
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 15:02:47 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39458)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4KN-0003PN-Ff
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:02:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4KL-0006W9-Lp
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:02:39 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:36926)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4KL-0006Vk-IF
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:02:37 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 9A61A4335; Tue, 20 Mar 2012 15:02:35 -0400 (EDT)
Date: Tue, 20 Mar 2012 15:02:35 -0400
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120320190235.GF10301@caffeine.csclub.uwaterloo.ca>
References: <4F594A95.9060103@gmail.com>
	<20120309153907.GX14853@caffeine.csclub.uwaterloo.ca>
	<20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
	<4F5A2667.1000908@gmail.com>
	<20120309160538.GA14853@caffeine.csclub.uwaterloo.ca>
	<4F5A48CF.50607@gmail.com>
	<20120309183946.GB14853@caffeine.csclub.uwaterloo.ca>
	<20120309203757.GC14853@caffeine.csclub.uwaterloo.ca>
	<20120319212850.GE10301@caffeine.csclub.uwaterloo.ca>
	<4F685BC2.1030008@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F685BC2.1030008@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GRUB 2 <grub-devel@gnu.org>, Marco d'Itri <md@Linux.IT>,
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
X-List-Received-Date: Tue, 20 Mar 2012 19:02:45 -0000

On Tue, Mar 20, 2012 at 11:28:18AM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> There is no need to debug. I know exactly why GRUB is confused:
> because as far as my understanding goes the superblock makes no
> sense (details in previous mail). What we need is that someone
> familiar with md tells me how this sector should be interpreted.

This is just weird.

I run grub-probe and sometimes it works and sometimes it doesn't.

Something is giving inconsistent results.  I don't know if it is a
problem in 2.6.32 kernel returning inconsistent data for the superblock,
or if grub isn't correctly initializing the superblock before filling it,
or if grub isn't actually reading the superblock properly.

Sometimes /dev/sdd2 isn't being recognized as a member of /dev/md0,
and other times it is.

By the way, the code in grub-install that tries to check if a PReP
partition is empty using 'cmp' doesn't work.  It always fails.
The suggestion it gives doesn't help.

Forcing the partition to contain an elf header makes grub-install happy,
but that's not so easy to do until you got grub already installed there.

Also a recent change to non powerpc ieee1275 in grub-install has broken
nvsetenv, since ofpath is no longer being set on powerpc.  So boot-device
isn't set anymore.  This worked a few weeks ago.

--=20
Len Sorensen


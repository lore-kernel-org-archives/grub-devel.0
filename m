Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S4eC4-0002uG-2A
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2012 15:07:40 -0500
Received: from eggs.gnu.org ([208.118.235.92]:47680)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4eC0-0002t7-VH
	for grub-devel@gnu.org; Mon, 05 Mar 2012 15:07:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4eBu-0004NX-ST
	for grub-devel@gnu.org; Mon, 05 Mar 2012 15:07:36 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:53285)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4eBu-0004NF-OZ
	for grub-devel@gnu.org; Mon, 05 Mar 2012 15:07:30 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 3BADD1A0B; Mon,  5 Mar 2012 15:07:29 -0500 (EST)
Date: Mon, 5 Mar 2012 15:07:29 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120305200729.GE14853@caffeine.csclub.uwaterloo.ca>
References: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
	<4F52947C.3010500@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F52947C.3010500@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Mon, 05 Mar 2012 20:07:38 -0000

On Sat, Mar 03, 2012 at 11:00:28PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 01.03.2012 20:47, Lennart Sorensen wrote:
> >root@rceng03new:~# /usr/sbin/grub-probe --device /dev/md1 --target=3Dp=
artmap
> >/usr/sbin/grub-probe: error: disk `mduuid/dc00bd3a0e9491bb0b66fa8b9246=
c2e8' not found.
> Attached patch eliminates some idiosyncracies problems with mdraid
> 1.x. Also fixes partial import problem and raid5 partial array
> problem.

No improvement that I can see.

Is it possible there is endianess bugs in the code?

1.x format is ALWAYS little endian, but I am on a big endian machine.
0.9 format is host endianess.

--=20
Len Sorensen


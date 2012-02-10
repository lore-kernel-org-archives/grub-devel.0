Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvvGL-0001wy-W1
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 13:32:01 -0500
Received: from eggs.gnu.org ([140.186.70.92]:34215)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvG6-0000ug-H7
	for grub-devel@gnu.org; Fri, 10 Feb 2012 13:31:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvG4-0002rr-Su
	for grub-devel@gnu.org; Fri, 10 Feb 2012 13:31:46 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:54952)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvG4-0002rd-Os
	for grub-devel@gnu.org; Fri, 10 Feb 2012 13:31:44 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id ECEBBBA6A; Fri, 10 Feb 2012 13:31:43 -0500 (EST)
Date: Fri, 10 Feb 2012 13:31:43 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210183143.GE27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<20120209193301.GX27742@caffeine.csclub.uwaterloo.ca>
	<20120209205045.GY27742@caffeine.csclub.uwaterloo.ca>
	<4F3542D2.7000304@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F3542D2.7000304@gmail.com>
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
X-List-Received-Date: Fri, 10 Feb 2012 18:31:48 -0000

On Fri, Feb 10, 2012 at 05:16:18PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> This is not an error. (see other mail) install_device is only read
> from by firmware to locate the core.
> GRUB uses it only to infer root if $grub_device and $install_device
> refer to the same disk but $install_device isn't used otherwise by
> GRUB runtime.
> Please detail symptoms if any. If none, this is a non-issue.

How is grub supposed to know to embed part_msdos.mod if it doesn't
realize that to get to md0 it needs to read sda2/sdb2 which are using
dos partition tables?

Currently unless I tell it explicitly to include part_msdos, it only
boots to a rescue shell and sees only the raw disks, no partitions,
no raid, no filesystems, no nothing useful.

If grub_device is an md raid, then you don't know enough about the
partition table needed to read that raid.

It currectly includes the right raid modules (after fixing the raid
versus diskfilter string in one place), the right filesystem modules,
but it is missing the partition table support and hence can't get to
the other modules.

--=20
Len Sorensen


Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q0aZx-0001gP-Rz
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2011 10:23:01 -0400
Received: from [140.186.70.92] (port=37082 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q0aZu-0001do-AI
	for grub-devel@gnu.org; Fri, 18 Mar 2011 10:22:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q0aZs-0003gP-9J
	for grub-devel@gnu.org; Fri, 18 Mar 2011 10:22:57 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:59322)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q0aZs-0003fQ-5h
	for grub-devel@gnu.org; Fri, 18 Mar 2011 10:22:56 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 26AB61318; Fri, 18 Mar 2011 10:22:53 -0400 (EDT)
Date: Fri, 18 Mar 2011 10:22:53 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20110318142253.GO343@caffeine.csclub.uwaterloo.ca>
References: <20110316151332.GC343@caffeine.csclub.uwaterloo.ca>
	<4D80D75C.9080007@gmail.com>
	<20110316173216.GE343@caffeine.csclub.uwaterloo.ca>
	<4D810D54.1020008@cfl.rr.com> <4D83202A.9060900@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4D83202A.9060900@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Subject: Re: How to debug 'out of disk' error.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 18 Mar 2011 14:22:59 -0000

On Fri, Mar 18, 2011 at 10:04:42AM +0100, Gr=C3=A9goire Sutre wrote:
> I didn't look at the code, but this is probably the ATA geometry of
> the disk, which is returned by the INT-13h (Extended) function 48h
> (Read Drive Parameters).  If I remember correctly, this geometry is
> always 16383/16/63 for disks larger than 8.4GB.

That does match what is returned.

Grub later assumes H=3D255 if it falls back to CHS as far as I can tell.

H=3D255 S=3D63 would be really bad for alignment on SSDs and such (not th=
at
H=3D16 is a whole lot better, but it is better).

--=20
Len Sorensen


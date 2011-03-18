Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q0bZ8-0007i7-2D
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2011 11:26:14 -0400
Received: from [140.186.70.92] (port=37021 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q0bZ5-0007gh-79
	for grub-devel@gnu.org; Fri, 18 Mar 2011 11:26:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q0bZ3-0002Gi-Kv
	for grub-devel@gnu.org; Fri, 18 Mar 2011 11:26:10 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:43870)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q0bZ3-0002Fo-GB
	for grub-devel@gnu.org; Fri, 18 Mar 2011 11:26:09 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id CFD281290; Fri, 18 Mar 2011 11:26:08 -0400 (EDT)
Date: Fri, 18 Mar 2011 11:26:08 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20110318152608.GQ343@caffeine.csclub.uwaterloo.ca>
References: <20110316151332.GC343@caffeine.csclub.uwaterloo.ca>
	<4D80D75C.9080007@gmail.com>
	<20110316173216.GE343@caffeine.csclub.uwaterloo.ca>
	<4D810D54.1020008@cfl.rr.com> <4D83202A.9060900@gmail.com>
	<20110318142253.GO343@caffeine.csclub.uwaterloo.ca>
	<4D83729B.9060504@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4D83729B.9060504@gmail.com>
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
X-List-Received-Date: Fri, 18 Mar 2011 15:26:12 -0000

On Fri, Mar 18, 2011 at 03:56:27PM +0100, Gr=C3=A9goire Sutre wrote:
> If the standard (non-extended) INT-13h interface is used, then addressi=
ng
> is performed via CHS, and w.r.t. to the BIOS geometry (which need not b=
e
> the same as the ATA geometry reported by the disk itself, due to potent=
ial
> address translation by the BIOS).  I guess that H=3D255 is the from the=
 BIOS
> geometry of the disk (as returned by the INT-13h function 08h).

Very likely.

> The geometry just says how to interpret CHS addresses, it does not impl=
y
> any partition alignment.  You can have 1MiB-aligned partitions even wit=
h
> a n/255/63 BIOS geometry.

Certainly true.

--=20
Len Sorensen


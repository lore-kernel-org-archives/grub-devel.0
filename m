Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0FPq-0002xz-Eg
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 11:51:42 -0500
Received: from eggs.gnu.org ([140.186.70.92]:44118)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0FPj-0002qJ-0d
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:51:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0FPf-00031s-MN
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:51:34 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:41497
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0FPf-00031h-Hy
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:51:31 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id B8B85F4BC; Wed, 22 Feb 2012 11:51:30 -0500 (EST)
Date: Wed, 22 Feb 2012 11:51:30 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222165130.GK24235@caffeine.csclub.uwaterloo.ca>
References: <4F43C25C.2040106@gmail.com>
	<20120221161943.GI27742@caffeine.csclub.uwaterloo.ca>
	<4F43CFD0.3010703@gmail.com>
	<20120221184627.GK27742@caffeine.csclub.uwaterloo.ca>
	<20120221195838.GA24235@caffeine.csclub.uwaterloo.ca>
	<4F43FE94.3040401@gmail.com>
	<20120222153418.GE24235@caffeine.csclub.uwaterloo.ca>
	<20120222155041.GF24235@caffeine.csclub.uwaterloo.ca>
	<4F451057.5080404@gmail.com>
	<20120222161854.GG24235@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20120222161854.GG24235@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Wed, 22 Feb 2012 16:51:40 -0000

On Wed, Feb 22, 2012 at 11:18:54AM -0500, Lennart Sorensen wrote:
> On Wed, Feb 22, 2012 at 04:57:11PM +0100, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
> >=20
> > >So with this patch, gcc 4.4 is down to 201 warnings, and gcc 4.6 has=
 175.
> >=20
> > > 102 of those warnings are about missing prototypes for argp_usage
> > > _option_is_short and _option_is_end in argp.h which leaves 99 warni=
ngs
> > > for gcc 4.4 and 73 for gcc 4.6.
> >=20
> > Hm we don't add -Wmissing-prototypes for utils
>=20
> Well it is in WARN_FLAGS and TARGET_CFLAGS in configure.

WARN_FLAGS appears to be new as of Feb 10.

As far as I can tell, the duplication of -Wmissing-prototypes was in:

 2012-02-11  Vladimir Serbinenko  <phcoder@gmail.com>
 =20
        * configure.ac: Remove -Winline altogether and -Wmissing-prototyp=
es on
        utils.
        * util/import_gcry.py: Add -Wno-strict-aliasing on checked module=
s.
=20
which added -Wmissing-prototypes it to TARGET_CFLAGS, and removed some
stuff from WARN_FLAGS, but did not remove -Wmissing-prototypes from
WARN_FLAGS entirely (since it was actually there twice before, and now
is only there once).

--=20
Len Sorensen


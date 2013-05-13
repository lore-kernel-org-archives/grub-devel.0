Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Uc5ux-0004qX-Lz
	for mharc-grub-devel@gnu.org; Mon, 13 May 2013 23:28:47 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50343)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordi@debian.org>) id 1UbyDN-00059W-Ur
	for grub-devel@gnu.org; Mon, 13 May 2013 15:15:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordi@debian.org>) id 1UbyDM-0001bP-HX
	for grub-devel@gnu.org; Mon, 13 May 2013 15:15:17 -0400
Received: from tempesta.oskuro.net ([92.243.30.96]:47998)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordi@debian.org>) id 1UbyDM-0001aW-Bc
	for grub-devel@gnu.org; Mon, 13 May 2013 15:15:16 -0400
Received: from [192.168.1.140] (193.22.15.37.dynamic.jazztel.es [37.15.22.193])
	by tempesta.oskuro.net (Postfix) with ESMTPSA id 35375DFB
	for <grub-devel@gnu.org>; Mon, 13 May 2013 21:15:16 +0200 (CEST)
Message-ID: <1368472507.2365.15.camel@penyagolosa.oskuro.net>
Subject: Re: Where is GRUB development?
From: Jordi Mallach <jordi@debian.org>
To: grub-devel@gnu.org
Date: Mon, 13 May 2013 21:15:07 +0200
In-Reply-To: <CAKRnqNLmybeNepT93g3aHJnzOveseyPRywYRy+jr2OZB0VL3zg@mail.gmail.com>
References: <CAKRnqN+x-DHm69TyKM-XCPQ6MeJWpa29ALe77o5aLGh+sFTd8w@mail.gmail.com>
	<20130513170714.GC14305@csclub.uwaterloo.ca>
	<20130513220941.391f464d@opensuse.site>
	<20130513181650.GD14305@csclub.uwaterloo.ca>
	<CAKRnqNLmybeNepT93g3aHJnzOveseyPRywYRy+jr2OZB0VL3zg@mail.gmail.com>
Organization: Debian
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.8.0-1 
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 92.243.30.96
X-Mailman-Approved-At: Mon, 13 May 2013 23:28:46 -0400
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
X-List-Received-Date: Mon, 13 May 2013 19:15:20 -0000

El dl 13 de 05 de 2013 a les 11:43 -0700, en/na Bruce Korb va escriure:
> I have learned that in the grub2 menu mode, you can press "e" and all
> of a sudden you can edit the command line.  It seems my request boils
> down to some documentation.  In the menu code so when I'm looking at
> the menu, there should be something to indicate that I can press "e"
> and edit the line to include a "1" at the end of the line.  I know
> that theoretically every operating system can have command line
> operands that are completely different.  In practicality, however,
> they are 99.99% UNIX derivatives so pressing five keys to get to
> single user mode ought not be a big issue:   e<enter><space>1<enter>
> -- right?  Not at home to try=E2=80=A6.

The default GRUB menu does hint about what you can do, and explicitly
states e will let you edit an entry.

If your distro is theming grub2 and the theme doesn't have that text,
it's not GRUB who's to blame.

--=20
Jordi Mallach P=C3=A9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/



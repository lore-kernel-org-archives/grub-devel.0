Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S5fGJ-0005Ku-Jr
	for mharc-grub-devel@gnu.org; Thu, 08 Mar 2012 10:28:15 -0500
Received: from eggs.gnu.org ([208.118.235.92]:44813)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5fGE-0005KI-D3
	for grub-devel@gnu.org; Thu, 08 Mar 2012 10:28:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5fG9-0007wp-JC
	for grub-devel@gnu.org; Thu, 08 Mar 2012 10:28:09 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:45333)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5fG9-0007wh-Fi
	for grub-devel@gnu.org; Thu, 08 Mar 2012 10:28:05 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 91A7E2424; Thu,  8 Mar 2012 10:28:04 -0500 (EST)
Date: Thu, 8 Mar 2012 10:28:04 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [BUG] GRUBs option parsing needs fixing
Message-ID: <20120308152804.GR14853@caffeine.csclub.uwaterloo.ca>
References: <4F541349.7070704@anvo-it.de> <4F541723.6030105@gmail.com>
	<4F54A094.1000000@anvo-it.de> <4F54B78B.9010707@gmail.com>
	<4F54DF19.7000804@anvo-it.de> <4F58B03E.2050908@anvo-it.de>
	<4F58BEE8.3050006@gmail.com> <4F58C2E7.6080000@gmail.com>
	<4F58CA35.2060506@anvo-it.de> <4F58CDAD.3010300@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F58CDAD.3010300@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Andreas Vogel <Andreas.Vogel@anvo-it.de>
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
X-List-Received-Date: Thu, 08 Mar 2012 15:28:14 -0000

On Thu, Mar 08, 2012 at 04:18:05PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> We don't have to recreate whole GNU in GRUB either, we don't write
> an OS but a bootloader. In particular having -xfoo for isn't
> necessarry and moreover it will conflict with
> search -su <UUID>

So a 'short' option that looks like a 'long' option?

Or is that -s and -u together?

Options can get confusing at times?

> which is already used in the wild.
> The case of --long-option optional argument can be changed
> especially taking into account migration from 1.98 but -xfoo is
> probably out of the question.

I don't see how -xfoo where foo is a parameter for -x can work if you
support multiple short options being merged (which seems common in
GNU programs).

--=20
Len Sorensen


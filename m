Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S5fDD-0002b0-5v
	for mharc-grub-devel@gnu.org; Thu, 08 Mar 2012 10:25:03 -0500
Received: from eggs.gnu.org ([208.118.235.92]:43980)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5fD7-0002Ye-4Q
	for grub-devel@gnu.org; Thu, 08 Mar 2012 10:25:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5fCj-0007LC-O6
	for grub-devel@gnu.org; Thu, 08 Mar 2012 10:24:56 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:52321)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5fCj-0007Kx-JH
	for grub-devel@gnu.org; Thu, 08 Mar 2012 10:24:33 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id BE82619DF; Thu,  8 Mar 2012 10:24:31 -0500 (EST)
Date: Thu, 8 Mar 2012 10:24:31 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [BUG] GRUBs option parsing needs fixing
Message-ID: <20120308152431.GP14853@caffeine.csclub.uwaterloo.ca>
References: <4F541349.7070704@anvo-it.de> <4F541723.6030105@gmail.com>
	<4F54A094.1000000@anvo-it.de> <4F54B78B.9010707@gmail.com>
	<4F54DF19.7000804@anvo-it.de> <4F58B03E.2050908@anvo-it.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F58B03E.2050908@anvo-it.de>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, Colin Watson <cjwatson@ubuntu.com>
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
X-List-Received-Date: Thu, 08 Mar 2012 15:25:01 -0000

On Thu, Mar 08, 2012 at 02:12:30PM +0100, Andreas Vogel wrote:
> I start a new thread with this mail in order to have a thread on its ow=
n
> for this subject.

Actually you did not, you hijacked an existing thread by replying to it
and changing the subject.  Anyone with a threaded mail client now sees
your messages attached to the thread you hijacked.

> In another thread we've already had some discussion about GRUBs option
> parsing. I wanna summarize and describe here about the issue.
>=20
> Right now I see 2 problems with GRUBs argument parsing:
>=20
> 1) GRUBs argument parsing is not POSIX compliant.
>=20
> Problem:
> POSIX (and GNU too) recommends (see
> http://www.gnu.org/software/libc/manual/html_node/Argument-Syntax.html)=
:
>=20
> "An option and its argument may or may not appear as separate tokens.
> (In other words, the whitespace separating them is optional.) Thus, =E2=
=80=98-o
> foo=E2=80=99 and =E2=80=98-ofoo=E2=80=99 are equivalent."
>=20
> This is doesn't hold for GRUB.
> When I try
>     load_env -fenv
> an error message
>     error: unknown argument '-e'.
> is returned.
>=20
> Solution:
> The GRUB argument parser needs to be fixed so that short options are
> parsed according to POSIX/GNU standards.
>=20
> 2) Optional option argument is not handled correctly (and not according
> to POSIX/GNU standard)
>=20
> Problem:
> Right now the GRUB argument parser doesn't handle optional arguments
> properly and it doesn't comply to POSIX/GNU standards.
>=20
> For short options parsing fails for the reason described above and
> because the parser allows that the option and its (optional) argument
> might be separated with whitespace.
>=20
> For long options parsing fails too because the parser allows that the
> option and its (optional) argument might be separated with whitespace.
> Example:
>     OK: search  --file  --set  --nofloppy  /boot/grub/grub.cfg
>     OK: search  --file  --set  --  /boot/grub/grub.cfg
>     ERROR: search  --file  --set  /boot/grub/grub.cfg
>=20
> Solution:
> This solution follows just the POSIX/GNU standards for argument syntax
> as stated in the above mentioned HTML document.
> In order to be able to handle optional arguments for options the GRUB
> argument parser needs to implement parsing according to the following
> syntax:
>=20
> a) Short option: e.g. option name 'x' taking an optional argument '<arg=
>'
>      Possible options: "-x"   or   "-x<arg>"
>=20
> b) Long option: e.g. option name 'xlong' taking an optional argument '<=
arg>'
>      Possible options: "--xlong"   or   "--xlong=3D<arg>"  or  "--xlong=
=3D"
>      For the third form the upcoming implementation is somehow free to
> decide how to interpret that option. Regarding to GNUs getopt() man
> page, this form will be interpreted by getopt() as if the option isn't
> specified at all (due to a bug). Because that interpretation is based o=
n
> a bug and because it might make more sense the third form could/should
> be interpreted as if "--xlong" has been specified (meaning: options is
> present but without value).
>=20
> So for both, short and long options taking an optional value, no
> whitespace between option and its value (if the value is present) is
> allowed.
>=20
> IMHO the option parsing code in GRUB2 should be fixed as soon as
> possible. The later it will be done the more we'll have to fight with
> compatibility issues.
>=20
> Any comments?

Well as a user I had never noticed.  I suppose I am used to many programs
requireing spaces around arguments, so I consider those that don't odd,
and those that don't allow spaces to be annoying.

Doesn't mean it wouldn't be nice if grub was consistent with other
GNU things.

--=20
Len Sorensen


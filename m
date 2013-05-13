Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ubypg-00033g-NZ
	for mharc-grub-devel@gnu.org; Mon, 13 May 2013 15:54:52 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60769)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Ubypd-00032Z-H5
	for grub-devel@gnu.org; Mon, 13 May 2013 15:54:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Ubypc-0005xR-7A
	for grub-devel@gnu.org; Mon, 13 May 2013 15:54:49 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:47282)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Ubypc-0005xK-2y
	for grub-devel@gnu.org; Mon, 13 May 2013 15:54:48 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 5F01520725;
	Mon, 13 May 2013 15:54:46 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Mon, 13 May 2013 15:54:46 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Mon, 13 May 2013 15:54:46 -0400
To: Bruce Korb <bruce.korb@gmail.com>
Subject: Re: Where is GRUB development?
Message-ID: <20130513195446.GE14305@csclub.uwaterloo.ca>
References: <CAKRnqN+x-DHm69TyKM-XCPQ6MeJWpa29ALe77o5aLGh+sFTd8w@mail.gmail.com>
	<20130513170714.GC14305@csclub.uwaterloo.ca>
	<20130513220941.391f464d@opensuse.site>
	<20130513181650.GD14305@csclub.uwaterloo.ca>
	<CAKRnqNLmybeNepT93g3aHJnzOveseyPRywYRy+jr2OZB0VL3zg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAKRnqNLmybeNepT93g3aHJnzOveseyPRywYRy+jr2OZB0VL3zg@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 13 May 2013 19:54:50 -0000

On Mon, May 13, 2013 at 11:43:50AM -0700, Bruce Korb wrote:
> Well, my distro (openSuSE) generates a special entry for "rescue"
> mode, too.  But it rescues me into run level 5.  "init 3" will,
> indeed, drop me back to multi-user and "init 1" back to single user,
> but without a reboot, various dinkleberries were an interference. (I
> forget why -- perhaps a misperception.  I'm not at home right now.)

Well runlevels and their meanings are a user space issue.  1 is only
single user by tradition, it doesn't have to be.

Really not something a boot loader can know or care about.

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

Hmm, I thought it was right on the screen that e was edit.  I guess if
you use a graphical menu it might not be there.

And of course you ahve to hit control-x to boot your custom entry as
far as I remember.

--=20
Len Sorensen


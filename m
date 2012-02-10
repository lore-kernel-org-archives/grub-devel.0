Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvsfT-0007X5-3f
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 10:45:47 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57214)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvsfK-0007W2-OV
	for grub-devel@gnu.org; Fri, 10 Feb 2012 10:45:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvsfE-0003tD-Ps
	for grub-devel@gnu.org; Fri, 10 Feb 2012 10:45:38 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:42246)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvsfE-0003t4-NJ
	for grub-devel@gnu.org; Fri, 10 Feb 2012 10:45:32 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id B5587A077; Fri, 10 Feb 2012 10:45:31 -0500 (EST)
Date: Fri, 10 Feb 2012 10:45:31 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210154531.GA27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<4F344FEE.3060809@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F344FEE.3060809@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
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
X-List-Received-Date: Fri, 10 Feb 2012 15:45:44 -0000

On Thu, Feb 09, 2012 at 11:59:58PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 09.02.2012 20:02, Lennart Sorensen wrote:
> >I am trying to build a powerpc build using the current bzr tree, and
> >have hit a few problems so far.
> >
> >I am trying to use gcc-4.4, which seems to cause issues with -Werror.
> >I think that is gcc's fault, and --disable-werror gets around that,
> >so not a big deal.
> What is the exact warning?

Complains about something like 'type punning breaks strict aliasing
on diskfilter.19, diskfilter.20, etc.  I saw it from the nv raid file.
I can run it again if the exact message is important.

> >I am hitting bug #35452 of course caused by commit r3826, but even aft=
er
> >fixing that, commit r38xx does the same thing to another set of files.
> How did you fix it?

Going back to the last commit before that change.  So not really fixed,
just avoided.

> >I also hit that grub_arch_dl_get_tramp_got_size isn't defined.  It app=
ears
> >it was cleaned up for powerpc as being unused recently, but dl.c still
> >says that powerpc has it (along with ia64).  Removing powerpc from:
> I have checked and it's still there and is still used. Please check
> that your checkout is correct and if so provide the full log

Funny, the changelog says it was removed from powerpc about 3 weeks ago
by you:

2012-01-18  Vladimir Serbinenko  <phcoder@gmail.com>

        * grub-core/kern/powerpc/dl.c (grub_arch_dl_get_tramp_got_size): =
Remove
        set but not used variable.

> >
> >#if defined (__ia64__) || defined (__powerpc__)
> >   grub_arch_dl_get_tramp_got_size (e,&tramp,&got);
> >
> >seems to fix that.
> >
> >Should I file bug reports, or will someone just fix these?

Actually removing powerpc from here builds successfully and grub is
booting the machine, so it seems to work without it.

--=20
Len Sorensen


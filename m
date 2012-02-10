Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rvx1w-0003Yt-CK
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 15:25:16 -0500
Received: from eggs.gnu.org ([140.186.70.92]:55640)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvx1q-0003Yi-4d
	for grub-devel@gnu.org; Fri, 10 Feb 2012 15:25:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvx1o-0007LR-Pb
	for grub-devel@gnu.org; Fri, 10 Feb 2012 15:25:10 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:49515)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvx1o-0007Kw-KC
	for grub-devel@gnu.org; Fri, 10 Feb 2012 15:25:08 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id C61D39F90; Fri, 10 Feb 2012 15:25:07 -0500 (EST)
Date: Fri, 10 Feb 2012 15:25:07 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210202507.GK27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<4F344FEE.3060809@gmail.com>
	<20120210154531.GA27742@caffeine.csclub.uwaterloo.ca>
	<4F353FA2.7070504@gmail.com>
	<20120210181523.GC27742@caffeine.csclub.uwaterloo.ca>
	<4F3568D1.5020304@gmail.com>
	<20120210190852.GH27742@caffeine.csclub.uwaterloo.ca>
	<20120210191421.GJ27742@caffeine.csclub.uwaterloo.ca>
	<4F356F2C.1000308@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F356F2C.1000308@gmail.com>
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
X-List-Received-Date: Fri, 10 Feb 2012 20:25:15 -0000

On Fri, Feb 10, 2012 at 08:25:32PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 10.02.2012 20:14, Lennart Sorensen wrote:
> >On Fri, Feb 10, 2012 at 02:08:52PM -0500, Lennart Sorensen wrote:
> >>On Fri, Feb 10, 2012 at 07:58:25PM +0100, Vladimir '=CF=86-coder/phco=
der' Serbinenko wrote:
> >>>On 10.02.2012 19:15, Lennart Sorensen wrote:
> >>>>Where should grub_arch_dl_get_tramp_got_size come from?  The linker
> >>>>whines about it.
> >>>It's in grub-core/kern/powerpc/dl.c
> >>>I have no trouble to cross-compile ppc port on my amd64 machine.
> >>I will get the exact error again once I get the new code to stop whin=
ing
> >>so much. :)
> >>
> >>Or I can put the defined(__powerpc__) back in the older code and try
> >>that again.
> >OK I did that:
> Oh, it's powerpc-emu. That changes everything.

Well I am using the debian package rules which build both emu and
ieee1275.

I am not using emu, but I am building it.  Building doesn't take long
on a p710 after all.

--=20
Len Sorensen


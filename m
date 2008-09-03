Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KamL0-0004VY-Ge
	for mharc-grub-devel@gnu.org; Wed, 03 Sep 2008 02:59:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KamKy-0004VO-8p
	for grub-devel@gnu.org; Wed, 03 Sep 2008 02:59:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KamKs-0004VC-Pw
	for grub-devel@gnu.org; Wed, 03 Sep 2008 02:59:30 -0400
Received: from [199.232.76.173] (port=59028 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KamKs-0004V9-L7
	for grub-devel@gnu.org; Wed, 03 Sep 2008 02:59:26 -0400
Received: from mx20.gnu.org ([199.232.41.8]:55986)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fzielcke@z-51.de>) id 1KamKr-0003Lm-W0
	for grub-devel@gnu.org; Wed, 03 Sep 2008 02:59:26 -0400
Received: from moutng.kundenserver.de ([212.227.126.186])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KamKq-0007rs-QR
	for grub-devel@gnu.org; Wed, 03 Sep 2008 02:59:25 -0400
Received: from [85.180.19.197] (e180019197.adsl.alicedsl.de [85.180.19.197])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1KamKp1cH0-0008GE; Wed, 03 Sep 2008 08:59:23 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080902134732.1f1a0f04@gibibit.com>
References: <1220373834.6359.42.camel@fz.local>
	<1220375405.6359.45.camel@fz.local> <20080902192740.GD9070@thorin>
	<48BD977A.5090305@nic.fi>  <20080902134732.1f1a0f04@gibibit.com>
Content-Type: text/plain; charset=UTF-8
Date: Wed, 03 Sep 2008 08:59:22 +0200
Message-Id: <1220425162.4164.12.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX18DotbI98XCekg27gR+qwf6okRg6FWPgF2M8+M
	McM9jg12nfXyWDuKqcNojtL6DQ2wNGDQZEob+2BOTzlyllSxgm
	tkocSM/hD7v3Sov4g06VpQ1bYd7O1TV
X-detected-kernel: by mx20.gnu.org: Linux 2.6? (barebone, rare!)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [RFC] make output of compiling a bit less verbose to make
	warnings more visible
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 03 Sep 2008 06:59:32 -0000

Am Dienstag, den 02.09.2008, 13:47 -0700 schrieb Colin D Bennett:
> On Tue, 02 Sep 2008 22:43:54 +0300
> Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac@nic.fi> wrote:
>=20
> > Robert Millan wrote:
> > > I don't remember that discussion well;  ISTR I complained.  Maybe
> > > that stopped it?  Anyway, as long as it's user-selectable it's not
> > > a problem for me.  Maybe I even end up using it ;-)

This only needs to be the default then you Robert will end up using
it ;)

> I have held off on doing this with all new variables, because it would
> mean changing *every* reference to the toolchain variables.  I found
> that by simply overriding them, it was really nonintrusive, in
> general.  However, there were developers that objected to the
> overriding.
>=20

Honourly I'm exactly your opion.
The linux primary kernel Makefile clearly says how it works, I haven't
bothered to check the other files how exactly they implemented it. I
doubt that it would help me.

For grub2 these overrides seems to be the best solution as long as
nobody is willing/able to rewrite the whole build system.

There exists even a thing called `GNU automake' which converts
Makefile.am files to Makefile.in
I never used it though, so I don't really know if it would be easier
with it then in that ruby stuff currently used.

I'd really love to have this, but if these overrides are not acceptable
then I doubt we will have it ever.
I would need ages to find out how to do it with that ruby stuff or even
how to rewrite the whole build system :(
I myself wrote only some small little Makefiles not Makefile.am not
Makefile.in but a final small Makefile.

--=20
Felix Zielcke




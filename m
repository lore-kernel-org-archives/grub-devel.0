Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJKWG-0004uZ-R8
	for mharc-grub-devel@gnu.org; Sun, 17 Oct 2004 19:32:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJKWD-0004sB-Vv
	for grub-devel@gnu.org; Sun, 17 Oct 2004 19:32:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJKWA-0004qg-7k
	for grub-devel@gnu.org; Sun, 17 Oct 2004 19:32:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJKWA-0004qI-2W
	for grub-devel@gnu.org; Sun, 17 Oct 2004 19:32:50 -0400
Received: from [199.232.41.8] (helo=mx20.gnu.org)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CJKOn-0000YH-4T
	for grub-devel@gnu.org; Sun, 17 Oct 2004 19:25:13 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by mx20.gnu.org with esmtp (Exim 4.34) id 1CJKBg-0007Nk-6c
	for grub-devel@gnu.org; Sun, 17 Oct 2004 19:11:40 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	i9HNBbnG014065
	(version=TLSv1/SSLv3 cipher=RC4-SHA bits=128 verify=NO)
	for <grub-devel@gnu.org>; Mon, 18 Oct 2004 00:11:38 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.34)
	id 1CJKBd-0003xy-Rp
	for grub-devel@gnu.org; Mon, 18 Oct 2004 00:11:38 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Mon, 18 Oct 2004 00:11:37 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 18 Oct 2004 00:11:31 +0100
User-Agent: KMail/1.7
References: <200410091742.27861.T.E.Baldwin99@members.leeds.ac.uk>
	<20041015000737.GA1434@artax.karlin.mff.cuni.cz>
In-Reply-To: <20041015000737.GA1434@artax.karlin.mff.cuni.cz>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1304813.qyfWIHt5o1";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200410180011.34388.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Sender: Timothy Baldwin <tim@majoroak.f2s.com>
Subject: Re: [patch] Dynamic Loader Bugs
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
X-List-Received-Date: Sun, 17 Oct 2004 23:32:54 -0000

--nextPart1304813.qyfWIHt5o1
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Friday 15 Oct 2004 01:07, Tomas Ebenlendr wrote:
> This patch is nice, after aplying this patch, and fixing the
> mregparm=3D3 stuff, grub-emu can be changed to load the modules dynamical=
ly,
> instead of statically linking.
>
> I have just few questions, because I want to know how it works.
>
> > 1. Gcc 3.4 will delete the module initialization and finalisation
> > functions as they appear to be unused.
>
> It is deleted before objcopy -K ... aplies ? Or -K is just ignored?

Yes, it is not included in the assembler output of gcc 3.4.

> > 3. The modules contain common symbols, which the dynamic loader can't
> > handle.
>
> Yes I saw one variable somwhere in normal.mod that was not
> preinitialized, and so gcc assumes, that dynamic loader will aloccate
> appropriate space.(And it doesn't.) Is this what you mean?

Yes

>
> > 4. The dynamic loader uses the size of common symbols as their address,
> > instead of returning an error.

Sorry, it uses the alignment of the sysmbol.

>
> If I understand it well, it thinks that the symbol lives at address 0x4.

Or whatever the alignment is.

=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    Victory to the iraqi resistance!

--nextPart1304813.qyfWIHt5o1
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD8DBQBBcvwmjXSPyZ9/z+QRAri+AKCUiAE6qpZNh5PNlL8Nd6c7m7GOCgCgmJek
bIqrBp9j3CFIiG9syoXcsBc=
=O78F
-----END PGP SIGNATURE-----

--nextPart1304813.qyfWIHt5o1--



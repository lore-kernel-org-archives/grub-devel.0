Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CWG8U-0004KN-Mu
	for mharc-grub-devel@gnu.org; Mon, 22 Nov 2004 10:29:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CWG8S-0004K9-HV
	for grub-devel@gnu.org; Mon, 22 Nov 2004 10:29:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CWG8R-0004Jk-Mx
	for grub-devel@gnu.org; Mon, 22 Nov 2004 10:29:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CWG8R-0004JQ-Gx
	for grub-devel@gnu.org; Mon, 22 Nov 2004 10:29:47 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CWFyB-0000dF-HU
	for grub-devel@gnu.org; Mon, 22 Nov 2004 10:19:11 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	iAMFJ8nG024011
	(version=TLSv1/SSLv3 cipher=RC4-SHA bits=128 verify=NO)
	for <grub-devel@gnu.org>; Mon, 22 Nov 2004 15:19:09 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.34)
	id 1CWFy6-00019S-Ah
	for grub-devel@gnu.org; Mon, 22 Nov 2004 15:19:06 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Mon, 22 Nov 2004 15:19:05 +0000 (GMT)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 22 Nov 2004 15:18:53 +0000
User-Agent: KMail/1.7
References: <87u0x4c6hq.fsf@marco.marco-g.com>
	<20040921082219.GA911@artax.karlin.mff.cuni.cz>
	<87ekis8os9.fsf@marco.marco-g.com>
In-Reply-To: <87ekis8os9.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1165410.yz882fG1Wo";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200411221519.01780.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Sender: Timothy Baldwin <tim@majoroak.f2s.com>
Subject: Re: Module loading - grub-emu, bug in kern/dl.c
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
X-List-Received-Date: Mon, 22 Nov 2004 15:29:48 -0000

--nextPart1165410.yz882fG1Wo
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Wednesday 17 Nov 2004 15:43, Marco Gerards wrote:
> Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> writes:
> > If anyone have read and understands elf specification, please tell how
> > it should be fixed correctly. Otherwise I will learn how to fix it in
> > one month (maybe earlier).
>
> What is the status of this?  On the powerpc the missing module loader
> is becoming a big problem and this is something I'd like to solve
> ASAP.  Is it possible to make a clean patch of what you have so far or
> can I work on module loading for grub-emu?

My patch fixes that bug.

=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    Victory to the iraqi resistance!

--nextPart1165410.yz882fG1Wo
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)

iD8DBQBBogNljXSPyZ9/z+QRAqwkAJ4gWt0GwiM+ZWBWwcmnypB1oyAdhACdE8SQ
Pg5PziHfZkP+EzHPFkvlMCU=
=AVT1
-----END PGP SIGNATURE-----

--nextPart1165410.yz882fG1Wo--



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FUn5b-0002Jl-HP
	for mharc-grub-devel@gnu.org; Sat, 15 Apr 2006 11:53:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FUn5Z-0002Iq-BP
	for grub-devel@gnu.org; Sat, 15 Apr 2006 11:53:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FUn5W-0002IF-F7
	for grub-devel@gnu.org; Sat, 15 Apr 2006 11:53:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FUn5W-0002IC-Cd
	for grub-devel@gnu.org; Sat, 15 Apr 2006 11:53:30 -0400
Received: from [68.142.206.239] (helo=smtp106.plus.mail.mud.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.52) id 1FUn5k-0002gj-If
	for grub-devel@gnu.org; Sat, 15 Apr 2006 11:53:44 -0400
Received: (qmail 35737 invoked from network); 15 Apr 2006 12:44:22 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:From:To:Subject:Date:User-Agent:References:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id;
	b=EloyLGSCUnVXqyc95ROZRYXmx79ROCjOw3q4cf9+kFxSfTl1o4Wgk+rPUJu0v5CH+2DYHxEEFvPJDZdHKqj3Owwc7MAr3hVI+f6KKRPflrW1JSj5a8AnnZ5fp7wKWlrRp0XotIw/FJvcw9TSNe4yzOllRsKoCKn3F6lj0F2ezeg=
	; 
Received: from unknown (HELO synapse) (subdino2004@82.127.253.14 with plain)
	by smtp106.plus.mail.mud.yahoo.com with SMTP; 15 Apr 2006 12:44:21 -0000
From: Vincent Pelletier <subdino2004@yahoo.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 15 Apr 2006 14:44:16 +0200
User-Agent: KMail/1.9.1
References: <3ee0a8f18ea58d3a5094266f8e7f8e42@penguinppc.org>
	<1fa98bd274eb1d8fffb77fe4de3f1363@penguinppc.org>
	<87ejzzceht.fsf@xs4all.nl>
In-Reply-To: <87ejzzceht.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart19414623.FMD0l0zFkV";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200604151444.20340.subdino2004@yahoo.fr>
Subject: Re: [ppc patch] link with -m32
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
X-List-Received-Date: Sat, 15 Apr 2006 15:53:33 -0000

--nextPart19414623.FMD0l0zFkV
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Le Samedi 15 Avril 2006 12:36, Marco Gerards a =E9crit=A0:
> Hollis Blanchard <hollis@penguinppc.org> writes:
> > Hmm, I didn't notice the error messages this caused. -m32 is a gcc
> > flag, not an ld flag. However, there's some confusion about LDFLAGS
> > and CFLAGS in genmk.rb (and conf/*.rmk). In particular, you cannot do
> > $(CC) $(LDFLAGS), and you cannot do $(LD) $(CFLAGS).
> I think LDFLAGS are really processed by cc, no?  So we do not use ld,
> but cc if I am not mistaken.

I've had such problems with the sparc64 port, so the solution might be in=20
my .rmk . IIRC, there was a specific way to pass arguments to ld through gc=
c,=20
like -gccoption ldoption1,ldopt2,ldopt3,...

=2D-=20
Vincent Pelletier

--nextPart19414623.FMD0l0zFkV
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.3 (GNU/Linux)

iD8DBQBEQOqkFEQoKRQyjtURAnuKAJwK3opYY364OliLXHL+T9Cxse9MNgCgiwok
aDsmOk0kyZLtRrr70YVhU8I=
=0bgk
-----END PGP SIGNATURE-----

--nextPart19414623.FMD0l0zFkV--

	

	
		
___________________________________________________________________________ 
Faites de Yahoo! votre page d'accueil sur le web pour retrouver directement vos services préférés : vérifiez vos nouveaux mails, lancez vos recherches et suivez l'actualité en temps réel. 
Rendez-vous sur http://fr.yahoo.com/set




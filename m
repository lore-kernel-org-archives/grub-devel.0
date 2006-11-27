Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gosyk-0000hf-Ap
	for mharc-grub-devel@gnu.org; Mon, 27 Nov 2006 21:45:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gosyh-0000dw-9Q
	for grub-devel@gnu.org; Mon, 27 Nov 2006 21:45:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gosyc-0000Zj-8m
	for grub-devel@gnu.org; Mon, 27 Nov 2006 21:45:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gosyb-0000ZR-RK
	for grub-devel@gnu.org; Mon, 27 Nov 2006 21:45:41 -0500
Received: from [199.232.41.67] (helo=mx20.gnu.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GorQN-0002xr-RY
	for grub-devel@gnu.org; Mon, 27 Nov 2006 20:06:15 -0500
Received: from [206.190.53.34] (helo=smtp109.plus.mail.re2.yahoo.com)
	by mx20.gnu.org with smtp (Exim 4.52) id 1Gooqj-0005on-LQ
	for grub-devel@gnu.org; Mon, 27 Nov 2006 17:21:17 -0500
Received: (qmail 22668 invoked from network); 27 Nov 2006 22:20:16 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:X-YMail-OSG:From:To:Subject:Date:User-Agent:References:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id;
	b=ifYeJU9Z+6gBcyFUWswwL3pRY8ndeQNtmGO7CfVU70XvyoW5hlhp8yDDxsBlXHvIiER7anZejLVWaMzdkggexRsUe78OvAXru1AGnx9+186PivKX1sHFM7NzW9rwdn9aIARQumQOzhP0m2wlVO0rScSr9fm0k6ub3jdhwrN485M=
	; 
Received: from unknown (HELO x2) (subdino2004@90.18.42.20 with plain)
	by smtp109.plus.mail.re2.yahoo.com with SMTP; 27 Nov 2006 22:20:16 -0000
X-YMail-OSG: bzDKLLIVM1kHpbkBaFodQyBL1wvhvZAEPcsZykb1HwDSq94TtYeomuRoVEPcrB3RhUDMoTFBwed7MEvP266BguLfPTjs9FHvypd_H.kqWLP71nLqG6hy5A--
From: Vincent Pelletier <subdino2004@yahoo.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 27 Nov 2006 23:20:06 +0100
User-Agent: KMail/1.9.5
References: <20061015101842.GC4265@khazad.dyndns.org>
	<20061127170016.GA5132@aragorn>
In-Reply-To: <20061127170016.GA5132@aragorn>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart6895619.d1Zs242T54";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200611272320.14526.subdino2004@yahoo.fr>
Subject: Re: ping (update-grub2)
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
X-List-Received-Date: Tue, 28 Nov 2006 02:45:48 -0000

--nextPart6895619.d1Zs242T54
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Le lundi 27 novembre 2006 18:00, Robert Millan a =E9crit=A0:
> No comments?  Are you interested in getting this into the main grub tree?
> In my opinion, since update-grub needs a rewrite it's a good oportunity to
> merge this now and unify grub.cfg generation across distributions
> (something that wasn't possible with the old update-grub because of
> copyright issues).
>
> That said, if you don't like the idea then we could proceed adding it in
> debian, but that might close the door to merging in the future (maintaini=
ng
> the script in debian ourselves implies accepting contributions from many
> people without any paperwork arrangements).

Personally, the way update-grub works on all my applicable debian installs=
=20
suits me perfectly.

But as Declan said, it's bad to overwrite the file...
I wonder if it could become just a generation of a file which would be=20
included (or not) by the "main" config file.
If that main config file does not exist at all, it could be generated - unl=
ess=20
we consider that a user might want not to have a config file at all.

I don't know if the current scripting allows this, I haven't put an eye on =
it=20
for a looong time.

Another idea, which I just had while writing this mail :

What about putting the .d directory in /boot(/grub) and implementing a=20
mechanism in grub to be able to handle such configuration directory ?
My idea is about multi-OS (multi-distro, whatever) users, which have to=20
privilege one among and merge the boot possibilities - by hand most probabl=
y.=20
If this offers a common way of storing boot entries, it can solve that=20
problem.

In my idea, I would go even further by suggesting a non grub-specific way o=
f=20
doing so, allowing to switch bootloaders which would support such=20
configuration layouts. But I guess few people are ready to spend much effor=
t=20
in making boot loaders compatible one with the other...

=2D-=20
Vincent Pelletier

--nextPart6895619.d1Zs242T54
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.5 (GNU/Linux)

iD8DBQBFa2SeFEQoKRQyjtURAp33AJ9MwlNvkTlCWArzhgHTrfClg56+tQCgjWIJ
0kzkkcKTzL+F6ZHMTcxsr0o=
=J0n+
-----END PGP SIGNATURE-----

--nextPart6895619.d1Zs242T54--

	

	
		
___________________________________________________________________________ 
Découvrez une nouvelle façon d'obtenir des réponses à toutes vos questions ! 
Profitez des connaissances, des opinions et des expériences des internautes sur Yahoo! Questions/Réponses 
http://fr.answers.yahoo.com




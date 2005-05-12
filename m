Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DWA0O-0007FV-8M
	for mharc-grub-devel@gnu.org; Thu, 12 May 2005 05:29:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DW9yP-0006Zu-B4
	for grub-devel@gnu.org; Thu, 12 May 2005 05:27:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DW9jP-0003eZ-AA
	for grub-devel@gnu.org; Thu, 12 May 2005 05:11:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DW9be-0000lR-2c
	for grub-devel@gnu.org; Thu, 12 May 2005 05:03:46 -0400
Received: from [213.146.113.242] (helo=ei.schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DW9YP-0007I9-3L
	for grub-devel@gnu.org; Thu, 12 May 2005 05:00:25 -0400
Received: (qmail 2849 invoked by uid 501); 12 May 2005 08:49:01 -0000
Date: Thu, 12 May 2005 10:49:00 +0200
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050512084900.GG31136@schottelius.org>
References: <d456a1813c95294609881feade861238@penguinppc.org>
	<87y8anot4i.fsf@student.han.nl>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="yQbNiKLmgenwUfTN"
Content-Disposition: inline
In-Reply-To: <87y8anot4i.fsf@student.han.nl>
User-Agent: echo $message | gpg -e $sender  -s | netcat mailhost 25
X-Linux-Info: http://linux.schottelius.org/
X-Operating-System: Linux 2.6.11.6
Subject: Re: PPC executable name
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
X-List-Received-Date: Thu, 12 May 2005 09:29:16 -0000


--yQbNiKLmgenwUfTN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Marco Gerards [Tue, May 10, 2005 at 08:03:57PM +0200]:
> Hollis Blanchard <hollis@penguinppc.org> writes:
>=20
> > I'd like to rename the PPC executable from "grubof" to "grub". If
> > nothing else, it will avoid the question "is it grubof.cfg or
> > grub.cfg?". Thoughts?
>=20
> What I would prefer is _grub or so.  To make clear it is not usable
> just like this.  We don't want people loading this file directly.
> Adding a "_" might make it clear this is a file that is weird in a way
> and users should not use it directly.  The name `grubof' is not *that*
> bad either.  People do not use it directly, right?
>=20
> For any arch the config file should be called grub.cfg, IMO.

Oh, I misunderstood hollis, if that's true. I thought grubof will later
be the 'call it with a configuration, wait some seconds, and grub is
installed'-tool.

Btw, what will the way you advise,
   a) like yaboot, mount the bootstrap partiton only when writing config
   b) or mount it as /boot, modifiy grub.cfg on it?

I would like the later option, because as far as I understood, making
changes to grub.cfg does not need any command execution, as grub
(the binary, which can be loaded by of) didn't change.

Or is this assumption wrong?

Nico

--=20
Keep it simple & stupid, use what's available.
Please use pgp encryption: 8D0E 27A4 is my id.
http://nico.schotteli.us | http://linux.schottelius.org

--yQbNiKLmgenwUfTN
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iQIVAwUBQoMYerOTBMvCUbrlAQIsUA//RWGVK0Sec7wHEVWr//68tQt2t/nAVGeB
1e+dhQchW8qMDW6+b+mj9O7CaQF+5h3dEw1WwZpAdSt2zcgRUKitvmqASsjZO/wW
BCO86A1+CFVqGNGa5tH7ntA6FWyZu7mjgYC1yu7h1Dxu6Y7T6IzwzabgqxJDPdJG
PCJ8fytkVK1G4C84hraA0kkKgQ7HVFqXHqC04J4DybCHUw0efISNsWDB08a/T9NR
Zfyu8pLgglm4uwuqFbjTSqso40/A9flpL8B6/wOFTqnlX4upc4WHFvOiOtuleU5y
FkAGCsjJ0vFObxVJJK1HYK5xllX4K6oTGrtcih5VMhzq6RBn0oMeSqdxEGhI47It
mvS4//WTrFZc/xW68gCgDy2gqPrriFxVgJjZfZ4EPRI2uhuS+06vJ4lLxqR8SgG2
XpXHkmLvujDmeZY+hQBrfvEk3lq1g9Spk+2V+1tLiJJOR4oXMH2mBAVF+ooPbLCL
xgC3u3aWyvhI5/VGgQGHKxKGygusIpttM5Y9XAG/t+XxJw9990TFD6fIqNcGDzin
+CO28i25JrvZ9ciW8ZKyMAjQHZOr/9mspQaGRZBHdne/Qpuw0ffEIIsP3US6ksey
T65jfaab/hyngy4zIToA9GnIhB8N+qa09vlWcs4sRAaKN6osKASCbeQGJdewJGtX
KU3OZ2LRQZg=
=IbsW
-----END PGP SIGNATURE-----

--yQbNiKLmgenwUfTN--



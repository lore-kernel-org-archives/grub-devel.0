Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJpqG-0005V2-UZ
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2005 05:31:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJpqB-0005UH-F3
	for grub-devel@gnu.org; Fri, 08 Apr 2005 05:31:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJpq7-0005TB-EJ
	for grub-devel@gnu.org; Fri, 08 Apr 2005 05:31:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJpq7-0005SX-7m
	for grub-devel@gnu.org; Fri, 08 Apr 2005 05:31:47 -0400
Received: from [213.146.113.242] (helo=scice.schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DJqHJ-0000AP-00
	for grub-devel@gnu.org; Fri, 08 Apr 2005 05:59:53 -0400
Received: (qmail 7079 invoked by uid 1000); 8 Apr 2005 10:01:02 -0000
Date: Fri, 8 Apr 2005 12:01:02 +0200
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050408100102.GC23464@schottelius.org>
References: <20050407214610.GF5211@schottelius.org>
	<a17d9b7003484414a0e52fc2e84f847f@penguinppc.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="LwW0XdcUbUexiWVK"
Content-Disposition: inline
In-Reply-To: <a17d9b7003484414a0e52fc2e84f847f@penguinppc.org>
User-Agent: echo $message | gpg -e $sender  -s | netcat mailhost 25
X-Linux-Info: http://linux.schottelius.org/
X-Operating-System: Linux 2.6.11.6
Subject: Re: [BUG+Experiences] grub2 on ppc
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
X-List-Received-Date: Fri, 08 Apr 2005 09:31:53 -0000


--LwW0XdcUbUexiWVK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hollis Blanchard [Thu, Apr 07, 2005 at 11:07:27PM -0500]:
> [removing double harddisk output]

Let's see whether I can tell you it works fine at my next test ;-)

> [grub debug=3Dall]

good to know for the next time. will you realize debugging as a module
or compile time option, so one can easily remove it?

> >5. When loading grub after the _first_ yaboot prompt
> >   (where one can select openfirmware, macos, linux) grub
> >   does not cleanly overwrite the text written before!
>=20
> I see lots of screen garbage, especially when command tab-completion=20
> wraps to the next line, or when returning from "suspend". This is on my=
=20
> list to investigate, but lower than some other things. Is this also=20
> present on x86?

Sorry, no x86 right here, which I could use for testing.

But what you describe is different from what I mean:
I simply mean grub does _not_ cleanup the screen before it prints,
so partly the old message from yaboot's first stage is still there.

When using tab-expansion, I didn't noticed (nor did I pay attention to)
any screen garbage.

Nico

--=20
Keep it simple & stupid, use what's available.
Please use pgp encryption: 8D0E 27A4 is my id.
http://nico.schotteli.us | http://linux.schottelius.org

--LwW0XdcUbUexiWVK
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.0 (GNU/Linux)

iQIVAwUBQlZWXLOTBMvCUbrlAQL8+g//Qi7tR74laWsdjexjvrB5r0bFbBtJByze
REGeqf33bh12IyIoup+MZqioauhe/JUF7udqv4Oc5EOM6PxewL76+hbpzty+IQlM
nhN5IeGgZu1NFzwnad1FdLYK02Doc3m799YTRs58qX2ITrGQpYKBkkD1Jrt63Xt4
p2T/riBI2W3PaYy9IDvKwEKF165wCIt7Nl2ZM9u4dzbIdhwVecEanHmBqwsLKEE6
9WW9+qUTM7Ug+NShxTK7IW1zo81pwJA1ZBTJfDoYDgggq6MudIvsQC7QVyyGPWEf
PhC3Cp6ijN9LMNk8odDnAtrxFq+/3JkNKfCuXxnkkil1gN76Kc2MaWDpNytOtGWd
vwmrBto1JnzE6fcozvN76JwL6rK7IEU3NN7WJ9ydgVMaL+SldbJueRgzknVl5+DS
GdGotQNWZBJK0UKxOOayzuVxPkAxjQ3qCF4laELgjiOFVgUjtNyS3LyAoPKkGcfK
IWJ3iJgq5KvYLaifASwEHBOAGFVG4nPzkX9IPPm78DrNwAsw9jwCj6/R7vsrCeAU
UIeNzHWV9LcbAurw6e1TvW2CyOumDr1nm5lRebb+VvnkFHfPvAJl7xGZ5Sm7Hkpn
A/BXuptjs9aaHiKnaGxj7nPIVPHSlaa7IyE5nLjrY/uZFHfmHa36h6+F74LCKuYB
mAxR0ZmE72E=
=zqtU
-----END PGP SIGNATURE-----

--LwW0XdcUbUexiWVK--



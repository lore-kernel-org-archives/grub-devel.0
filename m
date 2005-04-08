Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJrjb-0000cU-EP
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2005 07:33:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJrjV-0000X5-49
	for grub-devel@gnu.org; Fri, 08 Apr 2005 07:33:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJrjQ-0000Uh-9q
	for grub-devel@gnu.org; Fri, 08 Apr 2005 07:33:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJrjQ-0000U7-0a
	for grub-devel@gnu.org; Fri, 08 Apr 2005 07:33:00 -0400
Received: from [213.146.113.242] (helo=scice.schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DJsBn-00081K-1J
	for grub-devel@gnu.org; Fri, 08 Apr 2005 08:02:19 -0400
Received: (qmail 28935 invoked by uid 1000); 8 Apr 2005 12:03:27 -0000
Date: Fri, 8 Apr 2005 14:03:27 +0200
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050408120327.GE23464@schottelius.org>
References: <20050407214610.GF5211@schottelius.org>
	<a17d9b7003484414a0e52fc2e84f847f@penguinppc.org>
	<20050408100102.GC23464@schottelius.org>
	<87k6ndo9fd.fsf@student.han.nl>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="a+b56+3nqLzpiR9O"
Content-Disposition: inline
In-Reply-To: <87k6ndo9fd.fsf@student.han.nl>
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
X-List-Received-Date: Fri, 08 Apr 2005 11:33:08 -0000


--a+b56+3nqLzpiR9O
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Marco Gerards [Fri, Apr 08, 2005 at 12:21:58PM +0200]:
> Nico -telmich- Schottelius <nico-linux-grub@schottelius.org> writes:
>=20
> > But what you describe is different from what I mean:
> > I simply mean grub does _not_ cleanup the screen before it prints,
> > so partly the old message from yaboot's first stage is still there.
>=20
> This is only the case when using rescue mode, right?  IIRC normal code
> clears the screen before showing the welcome message.

"I don't know".

All what I did was loaded grubof.modules from hd,3. The system was
in a 'normal' state before.

What do you mean with rescue mode? No, I didn't enable anything like
that in grub, nor did grub use a menu (seems to be a wrong formated
grub.cfg).

Nico

--=20
Keep it simple & stupid, use what's available.
Please use pgp encryption: 8D0E 27A4 is my id.
http://nico.schotteli.us | http://linux.schottelius.org

--a+b56+3nqLzpiR9O
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.0 (GNU/Linux)

iQIVAwUBQlZzDLOTBMvCUbrlAQJcQg//Wq4HyfaepmDdNH3zC8osKeJtIyYL09lq
Kr7SzLr5zw+NgXG/vhaYBAOi8uXpMixXJZesQr117k5EpK57ufVV4OaQAY2Ek5FY
q69jS2OdJ+jmO2rPBmT8kBZo6BwfVZ0G1cJl4FOUxAT7AibX/bViVhIOWN8SK+Gc
ZL1ftPNGmVj8az2B3UpH7FvhyCkIfQS54wi0LfnuM33COojaNASOl9vqDGF4R6nP
o6XLcaC148xdtDMcaRR737tNNMFLFqKY/aK7Eu/5ECiUVd6NIC/fI/y5QIQJOjpi
24KbVXAXTUL4ZNGlrz2QWEAo+XbtRV6huZIJ3l749r38AyywnB1MYC2wLsal6lqg
Qt3aBuKb/04NaFHvQq3QubqWm+wpeE0cOqOMLaqiZs55LSNoYB6O3+RepfiNS5YQ
9Q1LO2micxmI4YJ+v3vXaCceTrxKcFmVQxcRlx0TkXbDltPzV5VHtSzDBG4u9Kvx
n18jrxwxT+ZRLDnEIjf7l9ZB26s7b993NIu4RUhg6scPvHlpfCcwQPc9Q0ymXSRe
Y16AnRiQpR3FCGVGk1M5PrguGXUcQSj185zcpeEBPN0iBQhJtJPo61NzIIFkfcFt
+Iq9rnyu2Ek9L8mcVdQouCpJvQzVr/ioqox2YBWO2mpIEfmcZTcDLP+km2LZj4YH
v4ssP8XYMDc=
=AMLD
-----END PGP SIGNATURE-----

--a+b56+3nqLzpiR9O--



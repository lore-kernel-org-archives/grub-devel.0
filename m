Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jE590-0001uK-Gg
	for mharc-grub-devel@gnu.org; Tue, 17 Mar 2020 01:52:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37644)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jE58y-0001sA-5n
 for grub-devel@gnu.org; Tue, 17 Mar 2020 01:52:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jE58x-0004Jy-4E
 for grub-devel@gnu.org; Tue, 17 Mar 2020 01:52:00 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:59205)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jE58w-0004A9-LT
 for grub-devel@gnu.org; Tue, 17 Mar 2020 01:51:59 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id B9A0A5C0090;
 Tue, 17 Mar 2020 01:51:56 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Tue, 17 Mar 2020 01:51:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=I3UMA46CpegY0OM+czY8U2iwRFI
 n1KE/hi5ePDHqp7o=; b=ZFDkEyEjY3z/7oQZeR4JdZzazMuqHQXDjjoZ3BFDeoY
 +8Y+IldH091D6XWOePrVhJgMHf+5gVl2Z0ML9dT3VLw2MbUNDsy68RMshZNVD3Os
 7aVJW/6ieQobejdxjIR+O4LmJ7wDnEB/AnNnqAdpFvU4hcnZ6kOVhEfKsXCFCaXm
 5IoN5Ztw1b9Fkez/Hrs1ckLlR/Pz0G+R8GwBRRA9MmOSQch0BFnJr02JbdxaDtzW
 1DyDkbBUAF/gkmPrgEuaqAIH8UbxiMWK/biZK/mQh1Qbx+pUiilTkWW1LcneQtoI
 wMMIqHPkNR54x/dMoNKUxGrSxu4foc/tHouHrYW1ftQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=I3UMA4
 6CpegY0OM+czY8U2iwRFIn1KE/hi5ePDHqp7o=; b=iQ742BNptGebD3UWJzKibJ
 mK39AlenxWI1cnYMlGitUPlWHFR2Yn+rWCaYRLq55oGBfGhIdbploZEP/rDWoE+o
 UmdLQCqiSVrWcWKV6ZD3UVu+nH1fj9xFntTFqzMdJJ2vlRoQquXB2ocEshr8yOm4
 GcR7d0R3zd4frD8TF8SuZ2X7h2PU+KNrKRPEjHmN96J8fsQm4vEuwJHYwr/xo13b
 udIwt3ObdOQQVhYDOfHW7zHE4O6YOGuldag5kbx2exVAk0Ogg3T8SrBdQ+uffqXc
 kwBeh0qsg5d08miLtYvntUmvIoOiftc3RAYxZDgVlb29ALiAwCOyTEUZ87D55dmg
 ==
X-ME-Sender: <xms:fGVwXpFUs2K6R55K06c3-2jgA2dDkqmBs5c7bcBzcRR9xZov-yDfhw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrudefgedgkeejucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeekrdehge
 drudeirddvvdeknecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhf
 rhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:fGVwXnvZQfzaWahea6tJ0KiVA-x4RwH_Ezu-bkJpTk61Y0wTvW4SyQ>
 <xmx:fGVwXkSa9Meb774tMLi_RnG00HmqAPy7BQQOtbF8lZGJMSIPUMTVBA>
 <xmx:fGVwXiH1S08sEVZQDEC4v3MB5dbkArMDyDIhbNTYl1yMWXx0mpx9xA>
 <xmx:fGVwXkSizt7E2ZWDKVPVQjb7Bp17imQh0QmG9fhGDS9hM8GVOMrntg>
Received: from vm-mail (x4e3610e4.dyn.telefonica.de [78.54.16.228])
 by mail.messagingengine.com (Postfix) with ESMTPA id 33B4E328005A;
 Tue, 17 Mar 2020 01:51:55 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 217bc4cd
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Tue, 17 Mar 2020 05:51:49 +0000 (UTC)
Date: Tue, 17 Mar 2020 06:51:54 +0100
From: Patrick Steinhardt <ps@pks.im>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leif Lindholm <leif@nuviainc.com>, agraf@csgraf.de, pjones@redhat.com,
 mjg59@google.com, phcoder@gmail.com, Milan Broz <gmazyland@gmail.com>
Subject: Re: [PATCH v3 3/5] argon2: Import Argon2 from cryptsetup
Message-ID: <20200317055154.GA4784@ncase>
References: <cover.1583866610.git.ps@pks.im>
 <eadc4bcd89070ec5468a9224bbf5fdb708d3d269.1583866610.git.ps@pks.im>
 <20200313131349.txdyacrwo4bexe4o@tomti.i.net-space.pl>
 <20200316172106.qyfnfknrm4uiegtv@tomti.i.net-space.pl>
 <20200316175230.GA4568@ncase>
 <20200316200324.cdufx72f6icnurtu@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="wac7ysb48OaltWcw"
Content-Disposition: inline
In-Reply-To: <20200316200324.cdufx72f6icnurtu@tomti.i.net-space.pl>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.25
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 17 Mar 2020 05:52:01 -0000


--wac7ysb48OaltWcw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Mar 16, 2020 at 09:03:24PM +0100, Daniel Kiper wrote:
> On Mon, Mar 16, 2020 at 06:52:30PM +0100, Patrick Steinhardt wrote:
> > On Mon, Mar 16, 2020 at 06:21:06PM +0100, Daniel Kiper wrote:
> This is my understating too. Though I will be sure when I get a reply
> from lawyers...
>=20
> > > Sadly usual turn around is about two weeks...
> >
> > While I could still try to squeeze into v2.04, I think the most sensible
>=20
> s/v2.04/v2.06/?
>=20
> > way forward would be to defer Argon2 support to v2.06. There's still
>=20
> s/v2.06/v2.08/?

Oops, yes, of course.

> > some open questions, and I'm not sure I feel comfortable with hitting
> > master so close to the pending release. Let me know if you feel
> > otherwise.
>=20
> I have the same feeling. So, if it is not very critical for you to have
> this in 2.06 I would suggest to deffer development until the release.
> In the mean time I think we will be able to hammer out solutions for
> your open questions.

Not at all. I'm happy with LUKS2 support in the first place, and
initially one may just use a PBKDF2 keyslot. It's trivial enough to
migrate to Argon2 at a later point anyway. So let's defer it!

Patrick

--wac7ysb48OaltWcw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl5wZXcACgkQVbJhu7ck
PpSTAw//Zyzn3c1keNrW27fQFh2rKptLTRr40vrvmlDLADuDfcPg08eK2SPEFQwe
UJNJRz0kY6zudVdsnDkJfzhDQi6Xw0M8Bi7TDa2z3ZiFFXA8DiEU0+u1/uhEjmXA
RAwF+EPfcNdp09u5cf0r6YYk5V6BiTg0jZpH9CVD7UKw8dY5dFVvjqhvaDJEMOrH
gQOoYaeoWXEuvqEBRwX9GczdAdwU+oyfwqHFr7zBLoYkow8Z8OdmB4mYLcjbT5pP
lsy9OmZOyIJAy+YPsDYxxu2CkmQXyXVlYcdZz441vsuujR+gu+KOldlyCbkx1hMF
omzh4X/rKUFYwJamcns+SVG+E13cun//YG0jRK7nkrLzlVEO4ALoQABUr+I46vqW
+KjQkKzUoCgS+8Xto9M28HA+SwWZskt80VXJfGxEUm6102HilOsF3nV87Jq1kef3
fMqmk4iuu4bkoVRpnZVYVxbGxCgIfwpF1uXbVDpf5YyjxDn/tc5aL6jI9i62GAQP
RldGcF7dX04rBY/cjn+b8DK9vLykyaR49Rs6bje2jPgZDt3RnJv5T2V3IbovxgQe
QfaFiy1yGw5ROglnyVdD0ZU5xJuaiglnW5nfg//IJYaNFqt1oSgVmDFGOL78UvLl
Slyz1RdZ1h9HXjUx3SOz1T2JgCn0RxJYGWbE/GY+wOo1haS8aoI=
=BPAB
-----END PGP SIGNATURE-----

--wac7ysb48OaltWcw--


Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jBHQi-0005Vu-MH
	for mharc-grub-devel@gnu.org; Mon, 09 Mar 2020 08:22:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58018)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jBHQf-0005Pc-KY
 for grub-devel@gnu.org; Mon, 09 Mar 2020 08:22:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jBHQe-0001oC-Kb
 for grub-devel@gnu.org; Mon, 09 Mar 2020 08:22:41 -0400
Received: from wout5-smtp.messagingengine.com ([64.147.123.21]:54775)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jBHQe-0001lz-1H
 for grub-devel@gnu.org; Mon, 09 Mar 2020 08:22:40 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 3C689547;
 Mon,  9 Mar 2020 08:22:38 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Mon, 09 Mar 2020 08:22:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=QAAhMF1behfKTbOOOnuRQpL6pX/
 AMO8/0c5LDrbH1Cs=; b=iHU2w1lTdxkRK8JZPIYsStdn4FZ/VY75NMN2+6y/nqK
 to0tDqf4tXD2QFQ3oip9OXXvuXK7ATZzHFDhuECMC31Q8DMxLJVa6iwSztYAg2rB
 /XS+7BMi7CTZ2TLLsYt/rz9egtodYHy8UA5OMc9rECoSN1WQKI37Z//scAtUXjxw
 qE/hZh6IyG61kDJWDuKujbclQ5Rs6Efxzv/pa52iS/oTftjnw2wlz6yExRJOeDuc
 zwPYurGKLZLXUpPHN7w4syml+H/4B8C+TByrwisH3tvWy0pe0UkFJ0clEWH2XKcc
 XxpwQRC+YivDEdo6yNA+xQVjcjxUSHve3/RNB5b/mPw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=QAAhMF
 1behfKTbOOOnuRQpL6pX/AMO8/0c5LDrbH1Cs=; b=0Q7A6Ss19pkCzpmt5/k6ng
 +sOTAp2okn1Fjx3BMCqTN1V+jvpWH/CHzJ3MeBmuYqnXKhUeAHwbdAsaWkQLPhZi
 8tkOTdTI8FXgJrpdor/na60KBFipOAV3F2ZFiEIvrMB20VY7pbR2OvEPWEG+aHUH
 A2En+w3rbC8kkdEAVKdE7SDLk4q3xsT9q4DXsnyRiZdRDd1D81dumUG1FAJJijzB
 IVgNKvIJka9wpIXw9tNTraxOlhOb8wPpE85ODastDh73EJgt7xa+1kK90dCVhefy
 T2W9NrWOf9QuqDSj03pjpHA8bauTkPQaEO+kX4Xl541PkhFYaZncNiqrVu9Z/wEQ
 ==
X-ME-Sender: <xms:DDVmXqwXSkLdDfGBu2JL-TmsePBGfTUDJo55fX5oN7DbnkZw_FyUpQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedruddukedggedtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeejrdduke
 efrddvvdefrdduudegnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghi
 lhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:DDVmXuLK45ZQgRBqK4CdFWfPvh5S0C0mT2vRa9-_yf0YpXP2qx9ZRA>
 <xmx:DDVmXvnUaJvufovWYrgtDKj3mwwQbT7G_IVVrXv2nSno-grQoZEIpQ>
 <xmx:DDVmXlW6M1dYbnjx8lKmNEAGtAz5enSyrdK5CGAwuoS1fIkZqbI8iw>
 <xmx:DTVmXqxXq6tMNGf8AGYJ4H8r8XMcPO3MVTHeSaAWyCmpGHK63zRP7g>
Received: from vm-mail (x4db7df72.dyn.telefonica.de [77.183.223.114])
 by mail.messagingengine.com (Postfix) with ESMTPA id CA83A30614FA;
 Mon,  9 Mar 2020 08:22:35 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 7268527d
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 9 Mar 2020 12:22:34 +0000 (UTC)
Date: Mon, 9 Mar 2020 13:22:34 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Olaf Hering <olaf@aepfle.de>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 1/2] build: Fix option to explicitly disable memory
 debugging
Message-ID: <20200309122234.GA5843@ncase>
References: <cover.1583584285.git.ps@pks.im>
 <ac2ba1a933732086633927f7423002c928d7adff.1583584285.git.ps@pks.im>
 <ed3b287c-2648-1ae4-61b5-518f594d78c7@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="rwEMma7ioTxnRzrJ"
Content-Disposition: inline
In-Reply-To: <ed3b287c-2648-1ae4-61b5-518f594d78c7@molgen.mpg.de>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.21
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
X-List-Received-Date: Mon, 09 Mar 2020 12:22:44 -0000


--rwEMma7ioTxnRzrJ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Mar 09, 2020 at 12:18:41PM +0100, Paul Menzel wrote:
> Dear Patrick,
>=20
>=20
> On 2020-03-07 17:29, Patrick Steinhardt wrote:
> > The memory management system supports a debug mode that can be enabled
> > at build time by passing "--enable-mm-debug" to the configure script.
> > Passing the option will cause us define MM_DEBUG as expected, but in
> > fact the reverse option "--disable-mm-deubg" will do the exact same
>=20
> s/deubg/debug/

Thanks for pointing this out! Daniel, you want me to send out a v2 of
this to fix the typo or will you fix it up locally?

Patrick

--rwEMma7ioTxnRzrJ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEtmscHsieVjl9VyNUEXxntp6r8SwFAl5mNQgACgkQEXxntp6r
8SyIdQ/+ILcRrV0DQ3M9DP1Xurn0hYoU7OMrgaBwoPPvh58HfsROsxddS30IQOgG
bqaIUQtrLBG+kwggUjCo02U8z8coR4N6pQTlynTFMDM2RdRZgubRbwDsg3K2BHpy
I+dHpakpGRc7wbYbjPMlbvJG+n9fRCygAy+j9PfsOJmGx4xegw9pqBKrBV+ONqHn
TMwQFeU8ldrZ4Iv8dFu2bntWPuNE8z1A6JPUPEIxua5nANZ+1Bg+J3dFz644Muav
muG+mgJVKC4d/lf1uwvRckglqEYxQtlfAcXAbd+dcCO2umtjxHnA9nTf8oWdtbXW
H6tTq7NKCpZaSMXVz43IA73Rg/dwLCHFgo/QBLdpa/l65RXa6fBAIenbC5KnCmpg
fM7GIIKuAeUaVn6mPL5GIiTJfqFZSt49e2PUz/BZsUAjHFB4bmigh2j4WuxpzT3U
IWgaTWeWakta9+l83AfCwRMJdTZUiD6xGvswLNGdlQo/yWrIJiXrMZtXApbWJTxC
cF+gtjHXEEK/EAKNzoB3tCrdqZgboIhZznbjtTN/CeuQ0O73qmm6ghg/SwIImejN
Brkv/E0KhkBJ/Z6BiLQ5s15922eqELopCbUEi3klU4at0Va9/rTya9FWzKaSG27I
fmQmRxEXbe9Eo/4E0x3FVGfANuOySKsqpEwMOjrIsubzjnnhhpY=
=5pnN
-----END PGP SIGNATURE-----

--rwEMma7ioTxnRzrJ--


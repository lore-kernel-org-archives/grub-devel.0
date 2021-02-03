Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7NTu-0002s7-6O
	for mharc-grub-devel@gnu.org; Wed, 03 Feb 2021 14:06:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39888)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1l7NTr-0002p5-CC
 for grub-devel@gnu.org; Wed, 03 Feb 2021 14:06:24 -0500
Received: from out2-smtp.messagingengine.com ([66.111.4.26]:58961)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1l7NTl-0003bx-BE
 for grub-devel@gnu.org; Wed, 03 Feb 2021 14:06:22 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id AAA295C010D;
 Wed,  3 Feb 2021 14:06:14 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Wed, 03 Feb 2021 14:06:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=8ZjqnwB4Ggf/yBdJAy79SC8xzYi
 pMwiZNeXfrJPminw=; b=o5AN5yE0l/xH4EuxVkr3su0ctJWWG6AurmArPHIFKk6
 NUjNJqPf3h4+RGSsxlw+D1Z4envKsM7weABOi6X3pE7GAcrOeswkepWDNeDs03Fj
 aZS1ABnfFpYT+qCB7MdpvyOwzEhrNVB/jtwU6IOsEvL4ESmtED4+EJX0Bzov40zp
 vt/pUcQslXQ2FyePko1bIBsyTTkDdgoQ8p7QLFyeUGVZb0m7HOdfOvnQjsSkAoTM
 wpEIBaJO5iNOp3T6nyihileQdMUB/ATvje0y5PdXna1VqNVEWZmA4iwRT9whnEFz
 chueQKR47t8Aj4CE5MxEl5C67lwnXto8FleGmITclvQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=8Zjqnw
 B4Ggf/yBdJAy79SC8xzYipMwiZNeXfrJPminw=; b=vb2SnDKXTLGzXRvMzIE1WH
 ksKpAgzXOWNe8LwB9vXOCkrzcmPpOKcj+VMfl0A4fD3txivLNSyJ0f3f98lTyKkD
 pZ/t6iH1hH33UI6XQQPPIeOIGTha0RFDQTJiuO3Bpr5cSP1JoA1VWJl7EBiUOR0F
 7SmNeNztzdU4MNi6qv4BuwP4VO9HcPotI3Dre1MTCPZSWNz8hHcwuGMx3UtaJRVf
 Ad2q4UwPBrABEn52JECXJi2dJN5HfhLNY+9Og5LkkC3WgGknaoGwg1eie85ZaWQv
 xGrG/v9HHB+TlhkIDs3u6JHkOkTR0Fu1b2L/dZ2X2jSG2E5ojBrkrYLV7bLJqC6w
 ==
X-ME-Sender: <xms:JvQaYG4e7LiekKgj_EqX1l7EAr0JFxAOOe0Q7r5a1eTJAHkfUyRHGw>
 <xme:JvQaYP7kPZmXQzxZe0pKq4_bnXFeG-ErFgj900sWhp1UaiKUCxo_sgrfdeJqA6EM8
 cRQcpv-F_JTumnBwA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduledrgedvgdduudelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepjeekrdehgedrtddrvddvtdenucevlhhushhtvghrufhiiigvpedtnecurfgrrh
 grmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:JvQaYFcMnzA-Xl1Xdstysr3y-h6-Poxm7ZioqFGsOxAJwfgWDXAtxQ>
 <xmx:JvQaYDLX5a_cgnRGdKQCAINiEJobRQTyAazVml_-eVz5Ujsq6bvQfg>
 <xmx:JvQaYKJQj17kwdCTsUFYzL38P_dhCBtX3dipnNVsuqbQ4NWt6FN1xw>
 <xmx:JvQaYEy9Cgc1XCOsDSg3epttG-xyHOiTaUrcXGgKpN8LPDWSYoxn7A>
Received: from vm-mail.pks.im
 (dynamic-078-054-000-220.78.54.pool.telefonica.de [78.54.0.220])
 by mail.messagingengine.com (Postfix) with ESMTPA id CA535240064;
 Wed,  3 Feb 2021 14:06:13 -0500 (EST)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id f1f319f1
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 3 Feb 2021 19:06:09 +0000 (UTC)
Date: Wed, 3 Feb 2021 20:07:23 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 1/1] docs: luks2: Mention key derival function support
Message-ID: <YBr0a7d5yral/LzN@tanuki>
References: <20210203110219.11390-1-pvorel@suse.cz>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="MWd+vPEAzyFGy6Fu"
Content-Disposition: inline
In-Reply-To: <20210203110219.11390-1-pvorel@suse.cz>
Received-SPF: pass client-ip=66.111.4.26; envelope-from=ps@pks.im;
 helo=out2-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 03 Feb 2021 19:06:25 -0000


--MWd+vPEAzyFGy6Fu
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Feb 03, 2021 at 12:02:19PM +0100, Petr Vorel wrote:
> To give users hint why Argon2 (the default in cryptsetup for LUKS2)
> does not work.
>=20
> Signed-off-by: Petr Vorel <pvorel@suse.cz>

Reviewed-by: Patrick Steinhardt <ps@pks.im>

> ---
> Hi,
>=20
> it'd be nice to have it for Grub 2.06.
>=20
> Kind regards,
> Petr

Make sense to me, thanks! I don't see a reason to not include it in
v2.06 to set expectations straight.

Patrick

>  docs/grub.texi | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/docs/grub.texi b/docs/grub.texi
> index eeac9b2ce..7360da128 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -4291,7 +4291,8 @@ devices; option @option{-b} configures all geli con=
tainers that have boot flag s
> =20
>  GRUB suports devices encrypted using LUKS, LUKS2 and geli. Note that nec=
essary
>  modules (@var{luks}, @var{luks2} and @var{geli}) have to be loaded manua=
lly
> -before this command can be used.
> +before this command can be used. For LUKS2 only the PBKDF2 key derival
> +function is supported (Argon2 is not yet supported).
>  @end deffn
> =20
> =20
> --=20
> 2.30.0
>=20

--MWd+vPEAzyFGy6Fu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmAa9GoACgkQVbJhu7ck
PpRX9A//Tg/Iydihua/y3U62KA+aBHaT5G1wrwyXipIOy9XiUN7gL2hBrNL0KqG+
5zUbraYnmy7YV/QrkEhy87W1m2tLXg4W57MNBq8sU8i3plT5DnXlAG5uBlaG6NjL
27udFBv3B6tMo2QNxnsUZXYdcc2KW4YjD53KKqL45Z8gnrZHU/69R5oSpdLeusz8
s+WeJ3T/tdTHqoku295v82hHeVY4J1L5mRus+PSIZ9kfrMddYgVPsLc6u22ouChS
W6gZKxB3eRkg0qktbaUbp3uIiX9JkFfo9a/bPCWq1lgaH7rFFsm+EH0zqYrWMCdc
dJ0wCTIjlMFkpvImvyuTkIWBu4iF/J2/4ESNRcuJjYM979riN/ed6/0g2fyyfKn/
YDMNY+LvL6MyqzgD/dxr01vC0GQJqEDkKV9u0F+1wP/CX9jXfmCVCMKTxjZlWjAx
xVKt4p5GLvBnX67MEOYDxNx7hf41KW5KZyFhB6khVIKK4tSmg9OuHNmQSU2250LU
PUbdFg30vIg/Q8HNTyynVM04SXTzlc3iGejUWWOQQewwclXUZffHJaLq9y0/3Sgp
U8G7eWIG+DA2tKaNF3sZTQaxMSCeADlNrui9p6riFfeKuqLltejuic0b+zifV9P8
cn8w/35qFbqK2E6eHCcxsVAsAfRIL6w5Ipby9O7AtJVRaW9tHl0=
=aSeQ
-----END PGP SIGNATURE-----

--MWd+vPEAzyFGy6Fu--


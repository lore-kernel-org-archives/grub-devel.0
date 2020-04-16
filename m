Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP3jY-0006d4-TN
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 08:35:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55194)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jP3jW-0006ct-Ey
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:35:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jP3jV-0002hD-Ey
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:35:06 -0400
Received: from out5-smtp.messagingengine.com ([66.111.4.29]:44505)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jP3jU-0002es-Rd
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:35:05 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 684295C0232;
 Thu, 16 Apr 2020 08:35:04 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Thu, 16 Apr 2020 08:35:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=nZY0QSkUD5Hovulp/8KMhXgVtjU
 AOBmoLa2nGivHbAA=; b=iHl3izbom2FJYnTGp9naPoU6x69IbvKuCdde6c3nMZk
 +/XWEaJnKQkCj5wqv2kZuV0hwQC/CxbOoWhvMM9tQhSXnEDrETYuF4ne6JOL7on4
 d20B8+WwkGDLAIbvtRsyiwESR8WzNJQtmg3GdhjzjDiypOJAJFW0qUcpP1+vgWN9
 /BSP0EA7SPBml/jHIzl2h7358I/nARRZ0P60iUgQ70OYbb0S1hEIIoi8bWPKO5gX
 EigU+j8kCOFB/Eu0UB8CgzMw5W/VM8ar6EVbA0dMMvFWbBjHsHEXuFw9lS90YiCQ
 PaYoLuhiMrPtyF5mOMJUj2o9Fz0AhRzYrUQc0RM98rw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=nZY0QS
 kUD5Hovulp/8KMhXgVtjUAOBmoLa2nGivHbAA=; b=jYPE2NofML6wXIQQM63Ra0
 o1TOZyJupfHiwlL1oFy1YDvoqBOs44OnQEodYK8hjl8D6+S+kOc+z0Qi0BZWk6Fq
 IU9U1PDK/LQEgcJkXGroDrJyWXUAhGCxtQvD/KqeXrkY2F3e9cSbsFVKnRD9ow5P
 lqIqLe6f9i7dwj7jv3OaF7ePu0iSivG8NEnfm+amuMLrVeQ/KBdWyE8KfnPnR3Iq
 0im1+b5//obnONVwr2RLSQmgs1d2aZxRisgExNk2Tiq/FrCljbpN3lh0YXvRIGIo
 rRdS4ogXpOm+X2EXhiTEs4Nr1rn6P7vpuErBC32M/r1RFaCWh51HcOEV5YPWJ2jQ
 ==
X-ME-Sender: <xms:91CYXpahyvnmohRhAY1n8WcarMYK6_HgA1bZJ-JA9ANmMozUu5ERpA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrfeehgdehgecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeejkedrheehrd
 dukeefrdejieenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhlfhhr
 ohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:91CYXpOfFsMDUiH_FkNGYxxSkm2z7fCAfTuDorxueT9N4BZJ1jtw1g>
 <xmx:91CYXijxqonZB3OTnV5DsyB8vT-nZduz_4Cgs27zGSGONjyhVbesJw>
 <xmx:91CYXlAzViNmTC3_n3iiAq_cCREVP8R01RAI3a6QXvAk12pVDr0i4w>
 <xmx:-FCYXmRDmZbHho3KTyeHzJitpqcGGKlf5kmfXexv2ENQB8FzYrULpw>
Received: from vm-mail.pks.im (x4e37b74c.dyn.telefonica.de [78.55.183.76])
 by mail.messagingengine.com (Postfix) with ESMTPA id 54E843060078;
 Thu, 16 Apr 2020 08:35:03 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 52bc3889
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 16 Apr 2020 12:34:58 +0000 (UTC)
Date: Thu, 16 Apr 2020 14:34:57 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] json: Update jsmn library to upstream commit 053d3cd
Message-ID: <20200416123457.GA277885@tanuki.pks.im>
References: <cover.1587032061.git.ps@pks.im>
 <1930e9b2b0bc56cb13bb13197612260ee3c12503.1587032061.git.ps@pks.im>
 <20200416122943.xtc2cwtojlp6ztl7@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="mYCpIKhGyMATD0i+"
Content-Disposition: inline
In-Reply-To: <20200416122943.xtc2cwtojlp6ztl7@tomti.i.net-space.pl>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.29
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
X-List-Received-Date: Thu, 16 Apr 2020 12:35:07 -0000


--mYCpIKhGyMATD0i+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Apr 16, 2020 at 02:29:43PM +0200, Daniel Kiper wrote:
> On Thu, Apr 16, 2020 at 12:19:48PM +0200, Patrick Steinhardt wrote:
> > Update our embedded version of the jsmn library to upstream commit
> > 053d3cd (Merge pull request #175 from pks-t/pks/struct-type,
> > 2020-04-02).
>=20
> Does this commit contain all changes listed below? No more no less?
> If yes Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>=20
> Daniel

Yup. I've just copied "jsmn.h" from upstream commit 053d3cd verbosely.

Patrick

--mYCpIKhGyMATD0i+
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl6YUPAACgkQVbJhu7ck
PpTWbhAAknplblPx6CS26xjYEGBSnCbC02EJ4agpt9dc+Blo3AnYHzPhpL/SQl7i
tQAtBnouXQzm8NXSap3ELvM5TSl4fmQ6K0wvPMjfYxhcN9cgkiR8aDx6TeKs2BKc
5YonTv9ATyp5KFIPMXg5GN1zn8N/ke8+z++knGV5KXsOX2ZjMPPrHdTPOmnBB5lS
EKplVB6Mp3dNtViWLa1u7ov4DKIqna7O3HWa27G1drAvo3sutsVSQv1dLF3LVSso
U066SmXb3dH+aQMYk4GG8GExak9NVZJubpJ30SmS+IFHTSjhMBgjtMlhkcSFu7ol
00fb0+DFpHW4cYThhxvzSG7EoWrItDHmAKgask8RxeOTwwyt6Bz4vzE4esG6ZSQV
eEGI8z0QWkWBNaGIPFRNKMtoaDRRCpq3CHtzvkiXJmccgf5BnRc8KTMjVkbtwfUE
izRvSLbJEYPe9rN27CCZVR7L5Yj+BEJnn0Ud4MulZI8DaCTArhyrwbeudIBDtqNI
mV6o2vmLdK5eGFDfGRrqIUN1/09NOdEd8l9juZmc5OKFQ5CBH/+W+v4le+AIpbpw
HIjZOwUmy3R/Tkq5EsTz4mqBTXpxs6SHGQnJuSar8vEWTf+/WBEDjwMu2nWDs5SV
sofjNJ22/EumbVC/L54+wjEtCe4v2kLTlpS0rS8RCdDqx8X8dM4=
=rs89
-----END PGP SIGNATURE-----

--mYCpIKhGyMATD0i+--


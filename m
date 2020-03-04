Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9Lne-0000nR-Pk
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 23:38:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50636)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1j9Lnc-0000nG-Da
 for grub-devel@gnu.org; Tue, 03 Mar 2020 23:38:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1j9Lna-0001Od-IQ
 for grub-devel@gnu.org; Tue, 03 Mar 2020 23:38:24 -0500
Received: from out2-smtp.messagingengine.com ([66.111.4.26]:33257)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1j9Lna-0001N2-0l
 for grub-devel@gnu.org; Tue, 03 Mar 2020 23:38:22 -0500
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 12163220A7
 for <grub-devel@gnu.org>; Tue,  3 Mar 2020 23:38:21 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Tue, 03 Mar 2020 23:38:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:subject:message-id:references:mime-version:content-type
 :in-reply-to; s=fm3; bh=weVvo5SDWCNBxBq25mQDeos5tmnqSAKjoBqS/V3V
 zBw=; b=Kq3A7RkF8U5Ls30nthrYLxdSReQTmmTk8aBq1ikCDXorjE3KIwPhcYOv
 M18xbQiY+hDy7xl5tXALdXlV8wzullFQICRI0XvcwGXTiSWGti7yps6BI6b0Kh8j
 2z+o8+FzakQ+ovW2AId5SZvIqP99yuRGQa9zn+4sB/BWLl2GVtO4VBCgYcMX7Dib
 iZv+iUkgrSwgWN0BavureCP/aIIpDmk4q+JxLTkZiJ5XYVbcKGNDVHc6IWeKGESy
 b38B3jgaNU9Amhpb1weUXEmf5yb7krKjFi+EEOwJSyhGIq6e1vHcu2SSKxWIZgpF
 tqtmAWzy9WGToH3jocefMophHda13A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=weVvo5
 SDWCNBxBq25mQDeos5tmnqSAKjoBqS/V3VzBw=; b=B8cNuTPCHY7VkJS0gFMtCN
 jdNb2FT5uF8R9J0//Kv50hFgUtIazwGYaJnKWRzuS3xqoLxeGiJJoaJl+5RCgjS8
 5v82fgzly69VSbO3vOVLD7bF8CvH011vJDKWr3sCLDJs10p/g4+yQaR4VjvMRwuH
 mvCCRp4W2Zt651jQ0t1nB3tDhqt3G5wTz/uif9FHV84TT6Wd8JqgkanMlsIMlIce
 j3fIiTjYsHpNIMHvKJwSfhk3T1MK0lBh+x5nHcaffUjZD30Dpea182FAc26o/cIW
 XbbigegKvY+z9QN0yARGHEAQPuVq5GBeueEnj83rCnOwKSDm9WBfWYGtyYDSIWMA
 ==
X-ME-Sender: <xms:vDBfXq-Y6G9xkx8q5Ws0a2TT_emNuchcnJoiKRiAan2XV4tboXV31g>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedruddtjedgjeefucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeejrddule
 durdekvddrvddvudenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhl
 fhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:vDBfXsNYUeT-ndA8V-0secGg9cF3kgeUwHwPwvrWyklFBEJ3b_Sw1g>
 <xmx:vDBfXoqLPu81w3KhF1AQN73mBfP8O2VIoMKyH9yPwnMPWKHD9_H9iA>
 <xmx:vDBfXkd4kKNc4AJ1KQ58z4fjyCwUWG5ULEcrZUTuX5cyN9c-n8mRuA>
 <xmx:vTBfXj-34gmo5Qgkv1GbkmQG34qxm6SjwJRVUE93vNaThaN1fvZpqA>
Received: from vm-mail (x4dbf52dd.dyn.telefonica.de [77.191.82.221])
 by mail.messagingengine.com (Postfix) with ESMTPA id 17A833060F09
 for <grub-devel@gnu.org>; Tue,  3 Mar 2020 23:38:19 -0500 (EST)
Received: from localhost (xps [10.192.0.12])
 by vm-mail (OpenSMTPD) with ESMTPSA id 42436127
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO) for <grub-devel@gnu.org>;
 Wed, 4 Mar 2020 04:38:18 +0000 (UTC)
Date: Wed, 4 Mar 2020 05:39:10 +0100
From: Patrick Steinhardt <ps@pks.im>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.06 release
Message-ID: <20200304043910.GA9469@xps>
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <20200303172603.2dm67gmy7ga7hj6k@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="opJtzjQTFsWo+cga"
Content-Disposition: inline
In-Reply-To: <20200303172603.2dm67gmy7ga7hj6k@tomti.i.net-space.pl>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.26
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
X-List-Received-Date: Wed, 04 Mar 2020 04:38:25 -0000


--opJtzjQTFsWo+cga
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Mar 03, 2020 at 06:26:03PM +0100, Daniel Kiper wrote:
> On Wed, Feb 19, 2020 at 04:01:38PM +0100, Daniel Kiper wrote:
> > Hi all,
> >
> > As I told during my FOSDEM 2020 presentation we are preparing for
> > GRUB 2.06 release. Tentative schedule is below:
> >   - code freeze: 15th of March, 23:59:59 UTC; everything posted after
> >     that date will not be considered as a release material,
>=20
> Just a kind reminder... Less than two weeks left...
>=20
> Daniel

Any chance to get the Arogn2 changes in? As far as I remember we were
pending some legal issues where you've reached out to GNU, right? Please
correct me if I'm wrong here and you're waiting for me on anything
there.

Patrick

--opJtzjQTFsWo+cga
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEtmscHsieVjl9VyNUEXxntp6r8SwFAl5fMO4ACgkQEXxntp6r
8Sz7bw/+NDRa+tql4rGhvD4VPMxlvjGQq6U02bsuu2u6/XBIJpVGa+UvZJ3HNBAB
h/LiQMiIRUjCgZf1KaJCcMBQh9Pw9aBpzoGGXBL+IonT1dYD+9NJ7P7aWsGf+zgH
OJOe+GUU91dSXigDNuyQzUQPrz+yIdoEi9zLSzLH3jlnQtfQ41fhWwVYvnAR1LTu
V+uIW+NZpvIzbri8ZsYl2BXBDqN4xZRSjfUg0QSW6cziKaeFw6xl2wZ3x7ALEzgm
EvXcJEDyXyg0/biVHkgYmMVBNzPR+gU3Bbnl6vrKQhMnAvkzTj2lc2f0NZaK0z3D
q+EUBCqNG9JTyKW/1ZMrLs16YrLP7DnzWT0/uh1mVeHQiuqbwDe/HhwGS/a5MLMa
nvHwq5SzsqlbB/EASsv9uGooZFWr+Sj48wZJvDplu9WPB9aYrtTSFh/AK64Prfox
8Pk1/wEKwU+hK8cf1NC+bOthhhprHG2ccf52HJyPJGoJf/nv1WSG+DzTSUPJX5s5
waVfTesOskMrfbbLEdMVMqzKKh2JNKLJvf6pmhFAQ6tFeXlWUzFCuwzHFvscKIHQ
YaZNszfPE60y/iMCzHYaTLx2NAE1cPxBB0xciG5frpzvPxMrJIzZQs6zVD9+Xt+6
FeTYqjbQ37qfrZwmUg3cAvXlg0jQ7+i1r4meAD7PukrnChwUWSk=
=Mq/8
-----END PGP SIGNATURE-----

--opJtzjQTFsWo+cga--


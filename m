Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAcJV-0004Ji-Bq
	for mharc-grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:44109)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jAcJT-0004Gy-6p
 for grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jAcJS-0003Iv-7x
 for grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:31 -0500
Received: from wout5-smtp.messagingengine.com ([64.147.123.21]:46061)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jAcJR-0003H8-Vf
 for grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:30 -0500
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 0B636548;
 Sat,  7 Mar 2020 11:28:28 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Sat, 07 Mar 2020 11:28:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=EAc646b3hdtyNQE2CCXj6+AUh/e
 mesjW/rxSkPhBgzo=; b=F9hTlC0mcHdtb3EaZktzXB2QszMKX8rd2XJS5ClbLtt
 pWySeBZ2POfQEcLbwb0D7N/OdlCB8dgN7SCnK/aVAHHeqQS8+0xb9fq++mXOBB7t
 aIasn1wC+rK8tDuC+ZkX/FwpJw60ksoQ52WUi25PJ4hqx5FCQoc/DxcMOG6DSKl4
 1vlP1arangJ4xZ2arTQcFC8eFLds/LptPRu9Tj29KVdN+etgjwymr4wNymE5hEcm
 kwPYgi7XxEYylxf2lFKBy25yYeDq3DuFM8OS/CRNhRbUvXYYuZgeY/CkTyOi2yt2
 JOl1FH+6bFG5xnAYyE55HDs47VZzMfqNY5IgQb6RH2g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=EAc646
 b3hdtyNQE2CCXj6+AUh/emesjW/rxSkPhBgzo=; b=BaygcZzREqNuu2t1R4eFSV
 BRf54NMNfu21sWci70O6gkw4iLrV4kQuH9cbN3thVhpOQwE3SQWT06YFYM+gC1jx
 pcdAhjXVMOwCYexFRFYZrniL4rD07nuv1SmFcQvhYWRpO3hceaOyDHsa5IMa0ypA
 ph16lEEaKUoV1YCIDECUIGsA9ZlbrgaRyyjzMb0NDXfzsC6xvAlbNkARMD0t7vo8
 6Eajeqgu33fk6h19OYH0c8XxlzTnrRUWEgU9tTGgOOFyuABGt/9wiN5VnHbNmRAj
 y3r+vLWRcX3HYfX8xhr7F8Km/3mNcIwQU4otaXFmWdyZrE9wtCfzA4FVjK7dioSA
 ==
X-ME-Sender: <xms:rMtjXtFQ6qOIcMeO4wRhVJ-1mzvS2olVgBfc-SfeOZDTzz0lthVaHA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedruddugedgleduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeejrddule
 durddvhedvrddugeenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhl
 fhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:rMtjXk-vttwRrEPSX7Xd-uQuO_YaW9GKFZZ0jAzRQvmEm3oOq96-bw>
 <xmx:rMtjXlNgsBfqS8q-NzZcJ8pFb8C4Yh8zPeI9V5FdH0UwLqSvFo62vw>
 <xmx:rMtjXvWxZLxMWnayqfbHPR2ZZ4UV_mNi0dxcoTLDH8b5Qdh9b3bFvg>
 <xmx:rMtjXntaWnBT-9EeknoHbp1LdxT7qVhyGR9ARYKLQzjfGFuFg5qghQ>
Received: from vm-mail (x4dbffc0e.dyn.telefonica.de [77.191.252.14])
 by mail.messagingengine.com (Postfix) with ESMTPA id 311B5328005A;
 Sat,  7 Mar 2020 11:28:28 -0500 (EST)
Received: from localhost (xps [10.192.0.12])
 by vm-mail (OpenSMTPD) with ESMTPSA id 413b9efa
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sat, 7 Mar 2020 16:28:27 +0000 (UTC)
Date: Sat, 7 Mar 2020 17:29:20 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.06 release
Message-ID: <20200307162920.GA4325@xps>
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <20200303172603.2dm67gmy7ga7hj6k@tomti.i.net-space.pl>
 <20200304043910.GA9469@xps>
 <20200305135039.pyzcdnpx3psymh7p@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="liOOAslEiF7prFVr"
Content-Disposition: inline
In-Reply-To: <20200305135039.pyzcdnpx3psymh7p@tomti.i.net-space.pl>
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
X-List-Received-Date: Sat, 07 Mar 2020 16:28:32 -0000


--liOOAslEiF7prFVr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Mar 05, 2020 at 02:50:39PM +0100, Daniel Kiper wrote:
> On Wed, Mar 04, 2020 at 05:39:10AM +0100, Patrick Steinhardt wrote:
> > Any chance to get the Arogn2 changes in? As far as I remember we were
>=20
> Let's try... We will see how it goes. If you run over the freeze date
> then I can give you an exception. However, not so long...
>=20
> > pending some legal issues where you've reached out to GNU, right? Please
>=20
> Yeah, I sent your question to FSF folks a few days ago. Sadly, still no r=
eply...
>=20
> > correct me if I'm wrong here and you're waiting for me on anything
> > there.
>=20
> What about this UEFI allocator thing? Anyway, I would suggest posting
> next version for review now. Then we should have code quite quickly
> hammered out. Legal stuff should not take long if we get a reply which
> we more or less expect what it will be.

I forgot about that, thanks for reminding me. I'll have a look tomorrow
at whether I'm able to get it working as I interpret Leif's vision. By
the way, do you happen to know if other platforms will be impacted by
the increased memory requirement, too?

Patrick

--liOOAslEiF7prFVr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEtmscHsieVjl9VyNUEXxntp6r8SwFAl5jy94ACgkQEXxntp6r
8SxHag//Ze1WkPi3145A7PHNTnysAr3e/tEN/vWDK5C7H3VD9Kmr2KsAf66Ez5cE
Z6n1D7EI9BcDfVKr8Kdujy98MHnsW15ulAkk7XnFb8v0etEJZneIhtAKST11FflB
YRAMWnurVd15zS8yHZUA9UaRSG4nK2eHvOYFu0utrSZfg/PoOwxCS4FDHXRy8Ome
gJ9/qKwu/UNjabq+r5GySh1s8Ji3CdsvCkSImpMwnzOt67+fP3WsCIvPn1lSUDFZ
rrcw6oYbYQ68SFn+axWdiry0yWsvMLTQb8mZnaz9XPPPnQWdZj+2l0+eplfMVh5b
AdHO7hiPWHRf6buQtZT/AWIcGKoF68vWZ1RuIMwtiaBcM7yzuAQiKtMraaiKBvN0
8GKAtSoGDkvgBt9LrgcWBO2PlB2Mrz13jUFXeC94xP19mTnjdhwUt0z4ik6i6wLs
LJ++Hn2ZkqhEZanGwbYwM298mheAEzC5skRvDiT9JOWeCkw/j/FT8wFV+EMW7W6D
PcxFGh/u4uNgLuGvafvmvzJBY+tAY7jvjmWnUFplyTLL6mAPiUXVrjULrf7pyppV
EoE/4thwwSSroubg9BxHOL9TdDrZyjgdV8MwajZ3E5zy5NCd16UrBY1WeOJG3w29
5BXIbpUnwa/7b5pibKUhWAg2le65V69ycsDzlmFikhDtX9zOcrQ=
=i0iu
-----END PGP SIGNATURE-----

--liOOAslEiF7prFVr--


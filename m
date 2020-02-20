Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j4rZk-00036g-2o
	for mharc-grub-devel@gnu.org; Thu, 20 Feb 2020 14:33:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34799)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1j4rZh-00036Z-OQ
 for grub-devel@gnu.org; Thu, 20 Feb 2020 14:33:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1j4rZg-0005xR-QY
 for grub-devel@gnu.org; Thu, 20 Feb 2020 14:33:29 -0500
Received: from wout4-smtp.messagingengine.com ([64.147.123.20]:55033)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1j4rZg-0005wf-Ix
 for grub-devel@gnu.org; Thu, 20 Feb 2020 14:33:28 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id 1711D4E8;
 Thu, 20 Feb 2020 14:33:27 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Thu, 20 Feb 2020 14:33:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=cWievlKp9eVjQJVvlvPQdU1YKgx
 d3ufGvedW9ERjLOo=; b=kuT8nwjrwfnuGBBr7TGdiq4OKwi/8BroqD5x8mHd74g
 beg6Un1Hro7cGzvrWAvJgLtZiy1Q5w9YwalF/AA1BMzODZxp6YGvhBib2D1H14rw
 0MeMvQsHsRHemEdEhC6ec4zCtV7W7zIEbi5t00VCPXUkjxwLPPDUfigHotOkcT5l
 3RSY4Am4uel/OUaMRw1P9PBzA/iFVbfm1s9Vmk6nmVEU80vtUf9GRIiW7buSBB27
 7FRqr5PkCRtuqy/u1KVzEKnSqhVs9XQMQWtzzpDDgICSglwLjQpbwzAAza5BBGvu
 YZYSDGJFylQAfIT2DSnUNLM1aXZtSfEg5ejf9mZzttQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=cWievl
 Kp9eVjQJVvlvPQdU1YKgxd3ufGvedW9ERjLOo=; b=xkJ3JC1iosDi584CfRWdLk
 9ZjQGozSQ9PTVBNZmdFdys2ewNrTjDmbJUcLGnURC/w0EXP32yQ2f3W/sgmuidAy
 dcj9ZtLy3gB8UsLkMEnc/KTvh6MzSuLNnEjceC47zPfr6q2XIq5GAnxA1zSryssD
 a1MYDUj7KK+xTg2nsRoKs94HA0LjNDJSTCb8/m3o++Aa/uOox3RD8aHWMrjbC+a7
 c7duDZIgOjzrGeGeCOlA4Oo7CbrpzR0tu+xc1b59P4zNqtl2gbzaUhhHU0HeT3wu
 7OcP2L0VBYicfnBp1MOI9vjsrHiCrBzFkllwIgvNj4j1RR3vFKGlyPlkJ9J0XDFg
 ==
X-ME-Sender: <xms:Bd9OXoRXe7AXHaCyZhL7RQVwfGIcwlxCDHbh7zg3aJ5h3p9XAto2Pg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrkedvgdduvdelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeekrdehhe
 drvddvrddujeenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhlfhhr
 ohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:Bd9OXl_3KdgqGjm4OLCV4U55n4VvKyMfNH1eShaKFiGzqFyUEpzsfw>
 <xmx:Bd9OXocSlX92aIJ1z8TMIzoYXTVxRMdvxPuGaH7IoB26QXOc5iDVrQ>
 <xmx:Bd9OXnkkEr5hbVtWM97pcu4HrJEhDiILVBGSRmMHBm_mg3LtkvD7Mg>
 <xmx:Bt9OXkxJRE9jB4Xtspla1j52kZBFP_xpDVMXvTVQJdi1z9yYcK7Zhg>
Received: from vm-mail (x4e371611.dyn.telefonica.de [78.55.22.17])
 by mail.messagingengine.com (Postfix) with ESMTPA id 64A683060F9B;
 Thu, 20 Feb 2020 14:33:24 -0500 (EST)
Received: from localhost (xps [10.192.0.12])
 by vm-mail (OpenSMTPD) with ESMTPSA id 28a89629
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 20 Feb 2020 19:33:23 +0000 (UTC)
Date: Thu, 20 Feb 2020 20:34:24 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Milan Broz <gmazyland@gmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>, leif@nuviainc.com,
 agraf@csgraf.de, pjones@redhat.com, mjg59@google.com, phcoder@gmail.com
Subject: Re: [PATCH 0/5] Support Argon2 KDF in LUKS2
Message-ID: <20200220193424.GB4235@xps>
References: <cover.1580998938.git.ps@pks.im>
 <20200211215359.m7dpfsq45zssqvtq@tomti.i.net-space.pl>
 <5a584f9d-a863-edc1-05ec-e8a1803c1c60@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="TakKZr9L6Hm6aLOc"
Content-Disposition: inline
In-Reply-To: <5a584f9d-a863-edc1-05ec-e8a1803c1c60@gmail.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.20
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
X-List-Received-Date: Thu, 20 Feb 2020 19:33:30 -0000


--TakKZr9L6Hm6aLOc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Feb 12, 2020 at 08:18:32AM +0100, Milan Broz wrote:
> On 11/02/2020 22:53, Daniel Kiper wrote:
> > On Thu, Feb 06, 2020 at 03:27:28PM +0100, Patrick Steinhardt wrote:
> >>     - The import of Argon2 itself. I've imported code from the
> >>       cryptsetup project, but I've modified it quite a bit to fit into
> >=20
> > Milan mentioned something about libgcrypt. Milan, when the Argon2 code
> > may land in libgcrypt?
>=20
> Once we have volunteer to implement it / port it to gcrypt :-)

I'm not familiar with how the gcrypt project itself operates. In case
it's only a simple port similar to what I'm currently doing for GRUB,
then I would be happy to invest that time.

> BTW if you have embedded Argon2 code, you should also add some test vecto=
rs
> to your testsuite.
> (You can use these we have in cryptsetup - see tests/crypto-vectors.c)

I didn't include test vectors for v2 yet, but will do so as soon as we
get closer to something shippable.

Patrick

--TakKZr9L6Hm6aLOc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEtmscHsieVjl9VyNUEXxntp6r8SwFAl5O30AACgkQEXxntp6r
8SwjgQ/9H7jAbgmDE3T08lyslW7tMksqcxqn9ejLxh0kRG6WktoXCXlYbQUCfMqx
UM4Vj1tV34HnvuGtX6DSrjumdjxUWjuFOv9lyomHFAVq6k+TQQ1BN9HcNRwN2L52
/Zzk3daM1tALGPL4iYUXDhGY3kejIFeYf/B/jydc6Cyg58ioM9dtp85DB7NjI9mB
qEln6kFQpy4AroiCLSNlBXVDov6hcyUGVX7m3J97Tj35LirGcRvtmtPledabZQ8f
QV41C/gvEcPY7TVPcGUQPy5+xOWie9H+JMOxJBXhmxLIAZqyq9+JhLoKF4cxeg77
C4da+LFJ7fAKFyIMLBulwOdCGldKJbSOPs6J7iefyXO8EBDKNsm7+pefEHJBv1FV
rgqWohzHKZ9oB6a5ftYPRdTLmAQnPahBY8V5gjpXDscj/e/0zoGxc/K9skXoPGjX
a04ae/htx+d8JYnmWNDYf1VBqEyRFRTpJXHMPnph9KNogViLyWjVi60foQ8DaLoj
Zfklh8SECwfKWUcf7025tvNGmyg6XsBlycJZfUBZS/H4j7YtAZRTleCZL7WPp9BX
6MXtBIJChEuFBQumggAb18x/97cEn1j+BgWYqwNObbEuvPBW89GsUM45I69ovqSB
SXdTzDEAT8rnG+p4zG4X6kSTzdFBHeov5NYli/C8B4tNPKTRkoE=
=cVlm
-----END PGP SIGNATURE-----

--TakKZr9L6Hm6aLOc--


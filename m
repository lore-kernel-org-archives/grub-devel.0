Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kUyKO-00034B-6s
	for mharc-grub-devel@gnu.org; Tue, 20 Oct 2020 16:33:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55170)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1kUyKL-0002zk-LE
 for grub-devel@gnu.org; Tue, 20 Oct 2020 16:33:49 -0400
Received: from orion.archlinux.org ([2a01:4f8:160:6087::1]:57430)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1kUyKI-0007zK-QH
 for grub-devel@gnu.org; Tue, 20 Oct 2020 16:33:48 -0400
Received: from orion.archlinux.org (localhost [127.0.0.1])
 by orion.archlinux.org (Postfix) with ESMTP id 040D11D3ADDE36
 for <grub-devel@gnu.org>; Tue, 20 Oct 2020 20:33:33 +0000 (UTC)
X-Spam-BL-Results: 
Subject: Re: GRUB 2.06 release
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=archlinux.org;
 s=orion; t=1603226012;
 bh=ERlljEsWo97A2Mp27N2vXNGjOsL3EFykWIVEPYvjthg=;
 h=Subject:To:References:From:Date:In-Reply-To;
 b=HA+jYJRnpv9Fwj+I88HgzzQq/rHxiq/B3eu1T9V4wWgAgemg9dl9Qew0FzCC0ue52
 pmfs1vCHDBeMtUSPhJo9iKCpPdoWBdzjfAq3tJqgPCVVCOlNdBZjbYfPLNDjBppW5f
 8MDug7PZ/3X3xgeUX+6FiFiZAQEpXQ+W7QlTQMXo2cES05Yz0a/B/oK6ddOkTgFfoV
 Yh72ylTdVGkEH9PA3ObziXXO+J2kHX2sWLCD0ePycleDt2q7mq36RAfVThbU+/vl/x
 CV8OfshT5zFsyzQ19gpfyOXyFSiKuQh4fsRkag1PL9d+Em2oWgGk5ElOYHjkxZ4dWb
 dSSYyHaSH1PHe3AbswWON69bOsfM8zQROBKAEYaE2nZERkCfEgaYWBTxXi88ZlFJ5M
 lLreFFo3aEpPZMKPfUrTXX8YLfW37rNrxU81phT9SbhEI2iirlMUhna9kYqjvAFfmg
 L4HxlJTdeeURtdMO4Pr0mSng/KpfOIGXWa7572EJKEXRl/S52nERuPvBy0pN5tUlPo
 gE3EmqSLRBITqe4UJ9YISc3fvILon5UZcEL1TrUbst4oWjOmjX2qN1d1aD9CjOSpfl
 XXzv8Zr9GKvegzOMQbbGd1qkn0qhvJhvZgBcoRROBaOPgqupJQufotPBRirwW9hbyp
 ZKtGyDyTjxGt7sSW0JER+fFw=
To: grub-devel@gnu.org
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <20200303172603.2dm67gmy7ga7hj6k@tomti.i.net-space.pl>
 <20200311104735.3kzh5pqtln5h5dxq@tomti.i.net-space.pl>
 <20200316164129.vd2ujvqim3bcnzjt@tomti.i.net-space.pl>
 <20200422102440.jtb2qmvw7zt6t42n@tomti.i.net-space.pl>
 <20200529120729.4qa7bonugkkuannp@tomti.i.net-space.pl>
 <20200729174643.mlv6ip6jcf4bpcde@tomti.i.net-space.pl>
 <1b09ca4d-af2a-ffc3-21e5-cf5ea21d8138@akeo.ie>
 <20201020190002.24mlo6bt5fiu5q5b@jak-t480s>
 <d9b199e3-e2ae-3e32-935c-61749f869900@archlinux.org>
 <20201020200550.wv272nck4u3m4kmi@jak-t480s>
From: Eli Schwartz <eschwartz@archlinux.org>
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <9a0ac939-03c8-cf1f-723c-0e3d92553fbb@archlinux.org>
Date: Tue, 20 Oct 2020 16:33:17 -0400
MIME-Version: 1.0
In-Reply-To: <20201020200550.wv272nck4u3m4kmi@jak-t480s>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="Esevg8WRG29i1bXu8r8rX7dybw4WNxwna"
Received-SPF: pass client-ip=2a01:4f8:160:6087::1;
 envelope-from=eschwartz@archlinux.org; helo=orion.archlinux.org
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 20 Oct 2020 20:33:49 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Esevg8WRG29i1bXu8r8rX7dybw4WNxwna
Content-Type: multipart/mixed; boundary="cKGItenLYNYA4jxj4PsFZBoCV254HsEdV"

--cKGItenLYNYA4jxj4PsFZBoCV254HsEdV
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 10/20/20 4:05 PM, Julian Andres Klode wrote:
> I don't know. It would have made the effort significantly harder to
> rebase to 2.04.1 instead of just appending the patches to the ton
> of patches we already have.

Why is this a grub development concern? It might be work for Debian, but
other distros might not have nearly as many patches...

If these patches are so important, *and* they are backported from
official grub commits, then they could be nominated for inclusion into
some prospective 2.04.1 maintenance release too.

Either way, having fewer patches to track on top of more up to date
official sources should always be considered a good thing. Having a
delta between upstream sources and built sources is never *good*, even
if it is often a *necessary evil*.

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--cKGItenLYNYA4jxj4PsFZBoCV254HsEdV--

--Esevg8WRG29i1bXu8r8rX7dybw4WNxwna
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvSewel70XCra9w4EhIGKaBmvSpsFAl+PSY0ACgkQhIGKaBmv
Sps9MRAAmUGnH3jUAviCBGq230f6XVVQERfbnuPMtPYFHAsvTiflqnquj1tx9DQL
w4yOrXFPlVx0ruTBtc4y1uk6qdWrXcF026ZxBYeQ4PyTymc9qphxTg0wxp1OMSPd
2eNTNfprVOgg+WyfK0v7B8Z1JOY2OhX1PgzKTL9TLFR53sutXingbmALWiTtmh75
BKE9o32SFc0UB97Mb6e05/5PfcLQuKIIp8HdneY6wxLQr9WSMlmuKs6GMyv2ayDY
lLaFviq3Th+EZ+ZdrGcs7H4JkKqMumcc6XfFws+Gh5MQ86l36mpJW6vgGoqT3wrF
+SXzXq8RiEEnEGzwO6Y8QcDVhLKJJfJb5eeMkDaPtxuzZgCLuCufhN6tpjmxtP8K
/PL9+TpHD9uisApNq3a/BRKlH1HYAjp5XpjiBuQDqc/MjLkhD2wWoOPdjIZpOHZ8
IZhce42MPKJypOkLLtpoRfZv+kmsjrcov47j9dupFIIAtAX8E51jN4DCx7n5oM1f
UITsrOFXlOvrqq2etnwyIE2ExAeKlNDokbDiHFdidbOODhENdIyKeSr7WgN4syXD
CrkxgA2vpCh+bcUypVYubr55nXOx7sDb3eBiSedeSnafWA8rXFTIkfBI8R0tfdIX
fOvMLDhFwkS+S1x0QexTOhBMbsGnJX8hdVepASHWUsMGH8z4CGWJAjMEAQEKAB0W
IQRgQRMEwJ02YoNA7v/OsWfvtXIr1gUCX49JjQAKCRDOsWfvtXIr1lTzEACiabLK
7YT74TeOnjxAAEtWbRGvfPdsZrEMg6erq2AEqmUuZLE0GwtBV3ltH6W/YO+ANO4D
hVRqeeV2fHvHKbLIvaqK6P+/btzQt2NNy0rPn3I+q+yJCksdUTRADYv+AqIPKbsA
ai7ZKvzOjyVzkdAvJoJtfudCU2mq6Vs0oQh506ZM5BFQlzyE/e4vPTwZaeoP4CCf
KWpoqsq6xVlhKv/XcN4B+ACViHDw08j9xKIXIF5e5dySKCAKgFkuqhUND8xtT2j5
0CWSNJ85kqSnYGZ3hiFu1KHH7TvVWhe7dlCNgLMlo+bpS7yezSCHXS+q8VeBBD9d
kEZ2tgSdtdLRtlVAsLQctPi2noJ7S2wEYY6PvNkG4AA+Lo9Q8lR2WM7P0/+l7LzW
EI/9gZH5jdKkN4EVU7nVW6hPxNjhELMgPf86QCDu7zTcJ9dOoeeceN3wx3vUHNbP
2dBdmISyElWK+dQOShbsvN8GEGcbjLRqWYCFc1hqUdgN+Q6w93TJI0RkONitatSH
AEJmC6OIYh9IEpTxeOItAvpKG9DsFQjWbZ9nf4v43fgN7njCJBQmD8kPOa9lSbI9
a/JwPnSNY1hRJ14iafoma+thsqfLl+upksba7uWgJNVZBxmPgm1n6owBe832CiIa
igtLJ0Ftqkhi4iR4z6Ibv3KlZs4ys4rKuM1M4Q==
=lImJ
-----END PGP SIGNATURE-----

--Esevg8WRG29i1bXu8r8rX7dybw4WNxwna--


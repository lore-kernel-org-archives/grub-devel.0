Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jyyWo-0002E9-Jt
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2020 10:18:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43930)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jyyWn-0002Bq-3O
 for grub-devel@gnu.org; Fri, 24 Jul 2020 10:18:25 -0400
Received: from wout3-smtp.messagingengine.com ([64.147.123.19]:49993)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jyyWl-0002PJ-C9
 for grub-devel@gnu.org; Fri, 24 Jul 2020 10:18:24 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 14354A8C;
 Fri, 24 Jul 2020 10:18:20 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Fri, 24 Jul 2020 10:18:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=vIEC3Qd74TTM6g//5wr+RXPjcIG
 S4P1K1FjvqsBCkuA=; b=WvcsNr5noJyC5bpKZI2nuq1U4/8m7SYDmF1dl8eORGN
 eHRIJsqem1o3Vqqs4wPjpibx2aKgMlPpr9qeLhxX1neQzZkRcxcdHOusUVwNfWHX
 Ahb1U5YpD73H/mI4+H8RytbVnkoTFU7y88mekLCRuNhsQ5xEZ1eJM29IwK8K53BR
 V+y7Sx+dBk6PKyLrqGLyQ5bot4wlb4+9XEfqzzScdLAaVuCxNzmQ397ByJSJ9jjO
 u0hq8fkrL+2FuI5VDu3+HR/dxOY7eH9hYZoeIOulQ2bM6S6lN/TPieJQNStEBgco
 M6q7YHojLSt0cjXz2UVuTIz43TeM7Io7ZTCSvbABFyg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=vIEC3Q
 d74TTM6g//5wr+RXPjcIGS4P1K1FjvqsBCkuA=; b=XKhp2NzpkO3piQxq+0apcM
 0dy1f8RuqZZ6Qo6aqqvz3vzdlZn5uYSknuogukCsCZmgNOO5vSs8rK7JoPBkVL+E
 +O0bCdZ8EJVYN3ikXUzB69Vg+QGtfnOEDu35J8EU2qHCUvLwBaCsidocnVaetHId
 vp3p6/e3p3Mt9vZhWTpwr3z3oUMPAIOJJhNQpwy5lQFnPIHQuSDyJRlNa+dPlObS
 ynw8/EZNvLySDRLPbCdS8+mAT2d5Vhwub/J/uq0Ho8IAgVH4LT8q93pHL8HT38Ny
 dmhjiQVyXn8ahSZ825mYy0IgHSMiAhKpiXEgUU0CIlnAt7M2TRcbcgjqKo1MBiGw
 ==
X-ME-Sender: <xms:q-0aX37HNWVOpG0SLFkKDZWg3TtdYJokfPoKOBwn4FpLwZwJ5TECFA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedrheefgdejjecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 kfhppeejjedrudeluddrgeehrddukeelnecuvehluhhsthgvrhfuihiivgeptdenucfrrg
 hrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:q-0aX85AP90t-KeHcnm2OLbvDtspST9U_LJtUmMRJXTWckBE8KM9bA>
 <xmx:q-0aX-cDcGEFop4AESakLOhj7vmLiu3VK3B_076IXbG0deiWjrMiNg>
 <xmx:q-0aX4KfClDhXO4KRB1BJEho6uLHBVZ5qCj_-FG4hSjH289EKmojrQ>
 <xmx:q-0aX2l_8Y3xLXnZrdzot2kaxRFKE3hF8mEe7i-PFjN3ARja1vBT3w>
Received: from vm-mail.pks.im (x4dbf2dbd.dyn.telefonica.de [77.191.45.189])
 by mail.messagingengine.com (Postfix) with ESMTPA id 7E2BA3280065;
 Fri, 24 Jul 2020 10:18:18 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 212b5922
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Fri, 24 Jul 2020 14:18:13 +0000 (UTC)
Date: Fri, 24 Jul 2020 16:20:02 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] forgotten in Subject, Was:  v5 for detached headers and
 key files
Message-ID: <20200724142002.GA1032@xps.pks.im>
References: <20200611161807.4802-1-GNUtoo@cyberdimension.org>
 <20200612073000.77ca1ae5@primarylaptop.localdomain>
 <20200612083345.GA834@ncase.pks.intern>
 <20200722161124.65e98d62@primarylaptop.localdomain>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="k1lZvvs/B4yU6o8G"
Content-Disposition: inline
In-Reply-To: <20200722161124.65e98d62@primarylaptop.localdomain>
Received-SPF: pass client-ip=64.147.123.19; envelope-from=ps@pks.im;
 helo=wout3-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/07/24 10:18:20
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 24 Jul 2020 14:18:25 -0000


--k1lZvvs/B4yU6o8G
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Jul 22, 2020 at 04:11:24PM +0200, Denis 'GNUtoo' Carikli wrote:
> Hi,
>=20
> Do I need to resend the patches with [PATCH] in the topic?
>=20
> Or do I need to do something to get the patch merged now that there is
> a Reviewed-by tag?
>=20
> Denis.

Hi,

Daniel hasn't been active recently. My assumption is that he's
currently simply lacking the time to get patches in. With all the
crazyness going on in the world I wouldn't be too surprised.

So I guess there's nothing you can do right no but wait :)

Patrick

--k1lZvvs/B4yU6o8G
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl8a7hIACgkQVbJhu7ck
PpR4ew/+J3ZcmEm95EO9J9VeFDhSJTPJt1iTDsKdLe0YTbwADN5oz/5QlU84CR0S
yCthF7nJ2WPNA36q5Hb4KSDZf2vFnJ9/2Ktdr3p4TG7CZ5egAM5HIhitkJdC2UOL
4s7LdR1IMNcqXriiK5JdMZeHGospO3yjcZ8HKLMChPqCkXKMFe/EdEnSNFLx9KLB
c6/1ytLURQdNYJVGGgxywpMNeuchxcalf3noGQ7nsHzbtb+I1Y3CFsfJJYwfpg/9
wllEfMk1s1ANHOQHlsewjAnCXwAnHoSrxNSG4zIcsNVo4MDDfjSKKw7xduAJksHg
4zligZFOqhggd9qqZyiBrWE9gVBcGtLd7Oh6gIsSu+crmpaEvCq6M1ZE/ypX030f
zcW6fFQzLbC8dJsIlpDI9KLAQTOJAozErwMCHPzCJnsLQ/6+YvlBL4rSPN7fYPev
WwDwIGCz2u4QG7N39Nsp996GbOJ5/3nMuTg600RjjkksatkHVbAmLyjKzFkSl/MK
5KhGP4+77qY5ohp5D1hJCSZroEsWgIWJBVqYSS8IGmTXdDYerzexPkyIrroZ0v2E
4LK6lUOMmHGtEFjyROG5cSmM8duAvb3isJCQTjZjtWG1AFu3lZTXpjptYU7aIxFe
vH/bJRDYrRUDKx8G46oyhe4yo8h7CLXrEJiXnHnE4XN5kxDT0oI=
=7m0p
-----END PGP SIGNATURE-----

--k1lZvvs/B4yU6o8G--


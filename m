Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP85t-00025k-Qq
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35881)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jP85r-000247-6j
 for grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jP85p-0001Dk-2U
 for grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:27 -0400
Received: from out3-smtp.messagingengine.com ([66.111.4.27]:43127)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jP85o-0001Ba-BV
 for grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:25 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 7D64F5C030B;
 Thu, 16 Apr 2020 13:14:22 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Thu, 16 Apr 2020 13:14:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=V88lNqE4zIRQkadyd0RhDDfETqY
 EHjNifFsr+clBUzA=; b=CXz96Vp4/k0b1swr1rKwF4iG8rKoTY6zGoM7Ei2eIMi
 9q/exDIY277TmDXr914ouucCH9Q+gJTL2HvGG6a9LvNVDlx1C2imvCHTrwxzfyIQ
 q0Jjzy+IudVfu241cA6vB7BZr+O4NxmnpK3cHOYIgbxnih2kRlaXAw+hvvQWtks9
 OOdVIb+GJ59XsNxIBmlmdj5FshcTCLDAKUidM2NIMuQ5WAYqgdOagbkKanwh0C7c
 /8Ac/sQNM0MLEhGQV3VRZpwzpVTOspuF8Ca3WP7bGEUdXyo8Oc5XKWo/7Syu30nm
 4urlO/Eu9okxfJDWhc8Gq0O2LB7q6IDFFFHe4U02dUA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=V88lNq
 E4zIRQkadyd0RhDDfETqYEHjNifFsr+clBUzA=; b=yJEPH77vDg7iiZ6AQrG2Ws
 cOf2mBBgfO1U70zfkY/HWFjYVJ+Pt84Q9QjSQFt6bQj5CYFfqcEWHaWtVsdC0cBE
 Jnt5mvY1ixlzR2lBQYMBDyCHok3lfsJL0MsBUcUelYsRmZaWU8JlrjaoEZMxbFd7
 vrBVG82/d0IUyrU2Hd8bqjdbgfZT68rHYXfVYjNgKzFewJCz49XGOPuayETdwq6r
 fWHbNWSrQ2ZwhHjBBsXVRMhVcTmptZ6/i+hLWdyHBjNEXFJhdNAbCkaskw2hm0IA
 19n6VRRLbaiogx11aSLCpRhDZqROkSU8owDzXKDJ4DpEfPq+Zgo5ucYBs1SGoMZw
 ==
X-ME-Sender: <xms:bZKYXtBMu6oX8F8WYsZf9ObaEEZwakzMzvikGEG2vxHVug72XXEtuw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrfeehgdduuddtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeekrdehhe
 drudekfedrjeeinecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhf
 rhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:bZKYXoNycD8uf9HAALtlZZe790FUUEoAIuqlX_CYwokekTPAOWzE_A>
 <xmx:bZKYXj4sOYqBulEaLSQq93JNFCHiEnmO-2wM14BmXFYNb9LbtUV2nA>
 <xmx:bZKYXqxnlK0fTnPy1ZcIOws-1FViJ7vcFUZQctZaYwixcY9_1bi6qQ>
 <xmx:bpKYXmi8IBhGnWZxnpQQ8sLwkngGrbJs8fysbV6y-oaoHvhs22o_1A>
Received: from vm-mail.pks.im (x4e37b74c.dyn.telefonica.de [78.55.183.76])
 by mail.messagingengine.com (Postfix) with ESMTPA id 5142F3060065;
 Thu, 16 Apr 2020 13:14:21 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 31823f36
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 16 Apr 2020 17:14:19 +0000 (UTC)
Date: Thu, 16 Apr 2020 19:15:06 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH v2 0/2] Improve LUKS2 error reporting
Message-ID: <cover.1587057064.git.ps@pks.im>
References: <af9432230fb85ee7c3b12b6115f860eaa1b16485.1587032245.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="WIyZ46R2i8wDzkSu"
Content-Disposition: inline
In-Reply-To: <af9432230fb85ee7c3b12b6115f860eaa1b16485.1587032245.git.ps@pks.im>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.27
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
X-List-Received-Date: Thu, 16 Apr 2020 17:14:28 -0000


--WIyZ46R2i8wDzkSu
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

this is the second version of my patch that has the aim of improving
error reporting for LUKS2 in case decryption of the disk fails. There's
no functional changes, but I've split up the single patch into two as
proposed by Daniel.

@Daniel: Note that I've added your Reviewed-by to the second patch, but
not to the first one as it's message is completely new.

Patrick

Patrick Steinhardt (2):
  luks2: Propagate error when reading area key fails
  luks2: Improve error reporting when recovering keys

 grub-core/disk/luks2.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--=20
2.26.1


--WIyZ46R2i8wDzkSu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl6YkpkACgkQVbJhu7ck
PpS61g//Xgz85b2QfgrFxRFEwCM1/WIXS5IhLNJXyxVFLYOEmGCwY+aBvlojekFZ
R5TN+SVreek09Kzwb2zlpkQks2GyeNlL+WvQFMTj/JgKO4VG4uzQEdVuUINmVfFZ
oiSY+yAPxKU5drm/nWKuZSj3EhiOGS8jxKy6p2HJLfNGBOkBazbydHFW9qJlYrbd
oLyLwniZO2FW9XNPwbnHRJYzCTtbM1Ggf7OSRVa1NqzTx9fw14kT5EptY3fNpqa/
OD0DVxnLRcez8jh62REf9eK4SlyKe5ElMRsmf3sI5ShY6bC5MPOt3GO4jaIpou9l
HuGT3Ot7DzSiAI1FOGBB+SUM7SGParhw89MW9n+ToZND1N9oFT+FUs77B2Cbtcjo
zBKR/f1CWd/QQTmSa8mTBoVlEle80SDvisgfR3d/soHqdS+8W06NJfrZ++ZHFiwH
FbTFk03kNvyS0caaWv+3omN1PVPr1vzvCM1euvOVJWOMKlt5hj1cuCxAAk0ipdHp
wBTfNA03IZYeoG15TOh9W8bFYRTUKd13VAHQuzU34OBlBKsx9trxt9BTO2U9KSdE
5ku8749tEvlSQwXNQlzUlM9asinnoQiVGGH2NtIkDG0Yn8JYwSrIxcOFR/OzdBkA
3S7RGS8tIg7HF+J9a5pvjuhz4GLspSUdGaNsjWGQk/QoRggXEpo=
=Z0kM
-----END PGP SIGNATURE-----

--WIyZ46R2i8wDzkSu--


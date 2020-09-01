Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kD8DR-0003GP-TV
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2020 11:28:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50924)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kD8DQ-0003CR-HT
 for grub-devel@gnu.org; Tue, 01 Sep 2020 11:28:56 -0400
Received: from out3-smtp.messagingengine.com ([66.111.4.27]:42137)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kD8DO-0007fz-H7
 for grub-devel@gnu.org; Tue, 01 Sep 2020 11:28:56 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id F3FE95C02B4;
 Tue,  1 Sep 2020 11:28:50 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Tue, 01 Sep 2020 11:28:50 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=GZZJLqRdH58Y+zTHG2PIxLr/h/c
 4g7lOh/V9C0F8C1g=; b=CS2szPl6md7ryKxur0Vct4bb7Kw4tfqgFIPt7r4xHNx
 UR6JnwHo8zwg58IgGBon57b+VhsYphfVBm72uOlgBWFdItbCbisKhu2cJRQflwgo
 eLXxYWw3A+zPxf2L6694O6arBV4SqUqlDCnBcWhkj2XAS4MuqfcOPXA26q9/AyW1
 qkBbrLC1YIPKUiTGCTKe1HKnfW355sov1qq1wUuzl9/W3uJqUewxs+HfLTxITkyd
 DKMjHJJTJtAwb3fsAgBhiiImL6v88NXvW0I0+W3lPxnETlIxoSvab53dcFu8PUO8
 UrYT/GMqWL/IhUnpwnKum0/F0BqvunKXy3IMA93y8cA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=GZZJLq
 RdH58Y+zTHG2PIxLr/h/c4g7lOh/V9C0F8C1g=; b=Wf14h3v00LI4VD9caeb8gE
 +6jXsxxFkSVwgtAtFVanyQv6+N1fxybzk0xWBfzyZnzToWQqJEJpY04mmKGP3yPq
 6Qee6kprusaua+bX7BR2lBKRoZgm8QuVd00FNzUZ99EV9/RmUN9vDOYfllUOrzVd
 1fYvGOFpldgxWGObKTrebKVSxgihDAX12MUKMK/3H/F/2Du2+wDt+Y/LQ4TUOVHE
 sR0Ju7P1nFbL3QBtLWuYKob3c0ENCi88Ki0VT1G5BueCw2YQVdGQ58gQYM3HXXJc
 4n2otj7TSF7ywP6VMEEohbp9jVO2p3Dkr4xHo63aUEUhI04ANJoh7P+EowOLvK/Q
 ==
X-ME-Sender: <xms:smhOX4JzZ_7CE9Am3y1pO06n4w58CoA4-gsr7UecLde3KEZYtLwkMg>
 <xme:smhOX4IWocP4dHU33Uy2qxEOeIdkY5pvOUHjI4JDEk0xTReY0ABqlmMYUFUkkyfFK
 8xE2jOhP58hPQr80w>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedrudefjedgledtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepkeelrdduvddrgedurdeikeenucevlhhushhtvghrufhiiigvpedtnecurfgrrh
 grmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:smhOX4u5B3kRkeHIPMj3ief5FrLDe-T8EeTx48allywcGcRiZ8rxtg>
 <xmx:smhOX1ZOBFRXc3izG0fFmpz-jGYF-MAklAddNGW22X--wlaPt5iXsw>
 <xmx:smhOX_ZiwquSQnOcp2HMFSS2lSylB6yDtx6lUQ2vVGJPde7wwov4qA>
 <xmx:smhOX2yO-lgZzx8pEE_ZBah_q7uug_YBWCEHq05vsoYQaYl4B6XuHQ>
Received: from vm-mail.pks.im (x590c2944.dyn.telefonica.de [89.12.41.68])
 by mail.messagingengine.com (Postfix) with ESMTPA id 92A383280065;
 Tue,  1 Sep 2020 11:28:49 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 2220ba67
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Tue, 1 Sep 2020 15:28:45 +0000 (UTC)
Date: Tue, 1 Sep 2020 17:28:44 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Denis GNUtoo Carikli <GNUtoo@cyberdimension.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 9/9] cryptodisk: Properly handle non-512 byte sized
 sectors
Message-ID: <20200901152844.GA184277@tanuki.pks.im>
References: <cover.1598179677.git.ps@pks.im> <cover.1598429170.git.ps@pks.im>
 <f520aecfa28d2a91be7ee42ef24da6ff5ec38914.1598429170.git.ps@pks.im>
 <20200831134336.2dfaa2fc@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="AhhlLboLdkugWU4S"
Content-Disposition: inline
In-Reply-To: <20200831134336.2dfaa2fc@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=66.111.4.27; envelope-from=ps@pks.im;
 helo=out3-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/01 11:28:51
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Tue, 01 Sep 2020 15:28:57 -0000


--AhhlLboLdkugWU4S
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Aug 31, 2020 at 01:43:36PM -0500, Glenn Washburn wrote:
> I just noticed that I have a couple minor non-functional changes that I
> think will make this patch a little better.  I had been planning on
> updating my original patch, but since you're picking this up, this is a
> better place to update.  Let me know if you'd like the updated version
> of the patch instead of my inline comments below.

Yeah, I guess it's easier if you just send the updated patch in response
to my patch series. I'll make sure to pick it up then. Thanks in
advance!

Patrick

--AhhlLboLdkugWU4S
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl9OaKsACgkQVbJhu7ck
PpSrBRAAkD3WYDoVuHqH6YB+T/riedajfy04I8rdz+jQlBiNOn+Z+WD6nHe7C2VY
8PKxIn7fFICAV266F+5YJzHYCtrd1ooZbPgU8DMwN4MhqltgNfTnnKSOx4oLWF6c
PG4tdTqsy3ONMMNli7irlHCflwS6ZN7ssfqgRmsFbLqA7qzLuhym/gShlwwZrr0u
2XrZhpw+XjUOVANhcu/YMtp/IJqAtZwsJO0mFy14MCPEtIPf4ti4JnzCyri9PJAk
W5deIZUJrB2MI/8Llga1NPcgBiaFUt5pDdUFjz10/aOA5d9frD4GrrUYSEr6yG2T
VJ+rANsVIAiC4sKiBFYmb+tkIfJJhZxK8xAzqYbq5daaSwzR5q1uYaXuinH+4BJu
nWaj2gw0YgbKnvBSxhqtxBomg6GyPdELvnjd1Zpj/bUju5bkZx/tq6WW4+Z3mKOJ
jHFRO0jFE4DdOXYeZYGmPce0SZCt+fV4R/B3X9RaT/HKdunaKL7IuW1D1RbfUFsd
n2KQaYWbDG8LKCL98FNjQRF7VyFRAOKw2GmX9YsCtsuphI/u0/qNo86bNo3UHIhL
wm4tYffx1Kp/KR27Y8F2bfZACzRmIE1pI90S6dwOQhT4/Dr0ivGks1TCuL0cbfTX
/RCykCtxTU/KisF47JaaSLgisIf6NwhG77JyPKBCxg7vR3O1ocY=
=3C87
-----END PGP SIGNATURE-----

--AhhlLboLdkugWU4S--


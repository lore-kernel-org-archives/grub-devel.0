Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l1wHE-0003pV-0y
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2021 14:02:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59438)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1l1wHC-0003ni-9W
 for grub-devel@gnu.org; Tue, 19 Jan 2021 14:02:50 -0500
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:35993)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1l1wH8-0005Sn-Uo
 for grub-devel@gnu.org; Tue, 19 Jan 2021 14:02:50 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id BBB045C00CE;
 Tue, 19 Jan 2021 14:02:43 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Tue, 19 Jan 2021 14:02:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=hA7tcXWRefZhpz/hrKMRRu/xyiG
 eDng6yqvVxhEwAvM=; b=t9APV8v8/iifqGJcV4zPCW6Pyqh8ZMqYLyJ7itNElMv
 wtze7JftEY77LB89sFy12zucR5N0FXV6vbYe4oQjy3UjQl3BYlJ7fClgTpBax2bm
 AEk3GrXAV4v8UYXYilFFRDGOHoVBipLA7sUy+4YV8LFRUY+5jiRQTsiUoZEBrVGn
 jQEtYJn1cYPmncQdBISulcGhx4hyHx3jvxh+3LGAEUOCBKvlkJTUtZwq7/OS0Ok0
 OCAaItLUtxOArpVKTp6wPBmTQHwh38RBBbQs37H+yMB2t6obE9FcfBL7DhwtBOfS
 h9V9D0swgA1K7o5anzS7LTX34vkTktxBFxmT8hlzjFg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; bh=hA7tcX
 WRefZhpz/hrKMRRu/xyiGeDng6yqvVxhEwAvM=; b=qGkrEtvy7YNuxJNARDQ9g9
 iDzTvPnDHnPfEx+HFH87XMn24TtLu1Phj51khhypfR50X7JWkGeEu/CTUFDNrLPc
 iABo+V53xYKI17xDIjCdx4AQWDBGlE5OrQMrUoKzML2VobwkfxNy6Xvro7lGPw1w
 xfgIP4+pJu/GeAg5frAA65q1rb+Vhj5dRL3E6xRyHjdgK2rW2tANVJwct5QKtiBn
 qpCi7krgIp+eX9oNrcsfAFb9VLmoi19Y1qk4A5NG/kNC/V9/wdpA7EXXYE10WmIk
 P0++H6w/rUwlYVSn2e4qvH+9Zwyjx0w+1j08/TVo1m895RPICNbLURTbbcBMQX5w
 ==
X-ME-Sender: <xms:0ywHYHDBFNmHTphK0bS_Ki3Csxc_Drf4JTsCiVuHIlDW-BTCPmboqg>
 <xme:0ywHYNgY184ysSvo-2pIBWn5kOzseNTofdJO4zJlyj9IeZeKs1krUBjITOMYiTulQ
 HV0pwYgPdnRzcoUbA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduledruddtgdduvdduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepkeelrddugedrgeeirddutdeinecuvehluhhsthgvrhfuihiivgeptdenucfrrg
 hrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:0ywHYCn8Z4AcPLvF4PUqfiC3Jk0XDD0rER0vWx-wR4_yUvgsHqAylA>
 <xmx:0ywHYJyfgmE834LaVedJMVp1c8kfjmiJVCYkFQM4Z9fCo6LB-TJUAQ>
 <xmx:0ywHYMThF4hI2ONlXRUWBzvwraFJtPZxlZquY7UvcoU7cr6XBZHWow>
 <xmx:0ywHYHKC28P8o1Ttj5RRccr9nbci7RNIoinxbHOARsSzapruJSIeOA>
Received: from vm-mail.pks.im
 (dynamic-089-014-046-106.89.14.pool.telefonica.de [89.14.46.106])
 by mail.messagingengine.com (Postfix) with ESMTPA id D9965108005B;
 Tue, 19 Jan 2021 14:02:42 -0500 (EST)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 2547965c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Tue, 19 Jan 2021 19:02:38 +0000 (UTC)
Date: Tue, 19 Jan 2021 20:03:52 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Petr Vorel <petr.vorel@gmail.com>
Cc: Dmitry <reagentoo@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v3 3/5] argon2: Import Argon2 from cryptsetup
Message-ID: <YActD8jHwAHsCxcI@tanuki>
References: <eadc4bcd89070ec5468a9224bbf5fdb708d3d269.1583866610.git.ps@pks.im>
 <20210119000758.GA178434@pevik>
 <CABqXoSd6joYErmLK8XPe5pt4Y_CNyFdtBdaLR8UNOfkRsGMPKg@mail.gmail.com>
 <YAbZR7Qvia/MAuVE@pevik>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="DtD+gUfStY3DIgCX"
Content-Disposition: inline
In-Reply-To: <YAbZR7Qvia/MAuVE@pevik>
Received-SPF: pass client-ip=66.111.4.25; envelope-from=ps@pks.im;
 helo=out1-smtp.messagingengine.com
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
X-List-Received-Date: Tue, 19 Jan 2021 19:02:50 -0000


--DtD+gUfStY3DIgCX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Jan 19, 2021 at 02:06:15PM +0100, Petr Vorel wrote:
> Hi,
>=20
> > Please try to build only for the "efi-64" platform. (not "pc")
> right, I'll test it, but we need to support also legacy bios.

I wasn't aware it wouldn't build on the "pc" platform, but I never even
tried in the first place. The patch series definitely needs more
polishing anyway, but thanks for making me aware.

> BTW as Argon2 is the default PBKDF algorithm in current cryptsetup, Debian
> installer (and probably other distros' installers) uses it and it has to =
be
> converted after installation with Live CD / connecting HDD on different m=
achine.
>=20
> Therefore postponing Argon2 to another release means users will have it i=
n 2+
> years after 2.06 release (unless distros backport it).

That cannot be helped, unfortunately. The current release has been
taking far too long already, and delaying it even further will
completely bar anybody from using LUKS2 with GRUB in the first place.

I don't really know about the release cycle, but personally I wouldn't
mind to accelerate it. That's only my two cents though as somebody who
hasn't been involved in the project that deeply.

Patrick

--DtD+gUfStY3DIgCX
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmAHLRgACgkQVbJhu7ck
PpS9Ug/+I7XBIbjvX+Y7mDeGSgojRdNnXRK1wVEFf7ZjtzI1TAVx41+4xIFpKXQe
LJEXMFfOZfy9UCOegfKtnB7W8YC9at9sjKmhY8MX3gveCe/i7ZDScEVhVaZiUGPi
B0yWNIAH2+KoXvWz8tLw/G6pL8VpHo9C3AZCi2ptb1EHsjCjM0k0NRpc8bFFa+sI
0H54lkcUpB3VNM4ckqfwVFKTCCClVlRgl9CQFuDTu5ga6i7ZbC6W8j6QpdQVEZZu
kOE+Mptegl94EslnA+5rgkFe5nN70YBcYtkdDTqG/Bbw8+vnkDdDZXUGUFjX4pAR
xIJnj1a7ETxkdzHQvMPEhboJn1pvX1zhzWfSWD0P2ja2/zZfcezU1lArJOeebz2b
lh34h7AaY/SHWpz4qaHJGyS5THiivalVUN5KeCJT+TsEcN8/gcoKCU/cIppbX4a4
R4erUrf7wE76qbo2e4p8Nr88G8b0G4cpGXW8szF08U7sEABtCJLNQN/LPrjLZJQt
cjFG3Y1K16pn0X6k+X4I+XJolzz6cmwFApqrIGnc+N8Q+AkH9PJeYjNPR5YjDRbd
O3FmSRBg4NnZQFpovxLc5ka/ixgI8brPSb5GF7roisgV5qjsomL27ZHMJfPYRKQF
JFzrPPAsEGpvFqCn4QLLJq6KHKpRIpPch2aWXtjWnr5YRR/AQ0A=
=fB9k
-----END PGP SIGNATURE-----

--DtD+gUfStY3DIgCX--


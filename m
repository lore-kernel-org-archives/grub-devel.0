Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mKlOF-0000Xr-U1
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2021 13:48:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35004)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mKlOE-0000XN-1a
 for grub-devel@gnu.org; Mon, 30 Aug 2021 13:48:10 -0400
Received: from out3-smtp.messagingengine.com ([66.111.4.27]:33269)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mKlOB-0008HU-TL
 for grub-devel@gnu.org; Mon, 30 Aug 2021 13:48:09 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id E6CEE5C012A;
 Mon, 30 Aug 2021 13:48:04 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Mon, 30 Aug 2021 13:48:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=gAUCyqDCM7DWSb8F9NlVSTIkgi2
 +/v3/37PT+3DRdjE=; b=OcCEelDz8zeAQQrB/jaYgur+X7abkJFD3+l4uufmDnu
 Rt/gWhvtCFTPhjUZDQapdloKdwHh/TDkAAR7Bmcj4dmGIa2DiWJ7GcQienizmLJs
 HQEBSJK6NO5rjH6sh98A2eCk2EVmTqkm5LJ1gpg4CiSFKM6U1fVILIDv4kfwKypS
 MO7t0U7A8ma6RzmdjPaMgH32iFdYR6MiJXpkNpdpOwtvvDbmllS5gcSCDAGQyxLy
 /V9pRNn9sKo5TgYP6Sdu8+HHZx4wW38kqTXE3vgNMQHYUbZZGaDCjKcJOJOIof1z
 PnSmY8yGvcAfLlhq53n6+383iETPNFgBsdo5bnZEecA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=gAUCyq
 DCM7DWSb8F9NlVSTIkgi2+/v3/37PT+3DRdjE=; b=ExhUNmnN74VAiYh/WX8i9S
 ibL3js5eNehnbrkC5xND3QmEwuCJ51X6dX/CL4lNJljMSiBGWgqK42QH0EXJz+NN
 6gztM5ck3Wxqm7gknrBwBdpxhzXHn+InUFvhxgg3AWdx5c5QWcHMFXZ1odyAr1q/
 wrc2Gp2txeJzYL70qKI9vpVIc2uud2dkh5CJbZoQUDdCHqWIaRmhqwh4X7iGy29c
 dGv0y7wXY1CLTVKf+XVqq/ZHP3fd1S4h09HC9danHTSo2nWcEAoygH+HZ1HNgI1t
 H0MMbPcRS5t30BC5/msoPFULVVLIw9B17EZdBAlW0j22ZbpsEvNNZvhEdHdgodxw
 ==
X-ME-Sender: <xms:0xktYVPXUd2bTCMOk6BJloU_21Z6J3PP0mjpWr0WI5nN5F2b2o7XLA>
 <xme:0xktYX9cx4VAwhF8nMgHsxBh8hGcX8BKCY8VCv-peK22xCAYnHCbrCK9qKk6eedur
 1mBpHK-SF5X8x_msw>
X-ME-Received: <xmr:0xktYUTUcHELCBXV5R30tX0hrFtHIYhZh4Amrmhb-hv64gQ373XD2LDc1THqHpbEqtJ9t0YPWruRvw8txVnIwoS9B3zWUaR8TbNxN5RRm4eJpu2N9OSCsCM>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrudduledguddujecutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepudegieeuffefgfegudeiueduhfdvffelvdfhkedvleetfeffudegveekieejieei
 necuffhomhgrihhnpehgnhhurdhorhhgnecuvehluhhsthgvrhfuihiivgeptdenucfrrg
 hrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:0xktYRvlUpemhgEnOTHrl9p3chHQDTcDbDBiid8cSfgVWvuyR_tbsg>
 <xmx:0xktYdeSScO4ipa9hZCYfqqNNkKXDfGX9Pm8xi1CseGqOzZ8XCBp3g>
 <xmx:0xktYd1LW5EKJ_UOEA8Y6xQ56iQ8PhR8Acsku8lqqd-LYKbnqspgcg>
 <xmx:1BktYeqDjV12bh-pP0kXaYVFHmZ7eVL0qNI6NfLP78OhYU9XlsOvEg>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Aug 2021 13:48:03 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id fd83361c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 30 Aug 2021 17:47:58 +0000 (UTC)
Date: Mon, 30 Aug 2021 19:50:51 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org
Subject: Re: [PATCH 00/12] Grub-shell improvements
Message-ID: <YS0aezAQ3/J5ckXh@tanuki>
References: <cover.1617240986.git.development@efficientek.com>
 <20210825180630.5378bb5c@crass-HP-ZBook-15-G2>
 <20210826180032.qf7z5ybrizro3wdt@tomti.i.net-space.pl>
 <20210826170821.040d202b@crass-HP-ZBook-15-G2>
 <20210830152344.v6rgven6wnpnygcg@tomti.i.net-space.pl>
 <20210830183315.65b020ab@primarylaptop.localdomain>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="JCpuf63311R1PK25"
Content-Disposition: inline
In-Reply-To: <20210830183315.65b020ab@primarylaptop.localdomain>
Received-SPF: pass client-ip=66.111.4.27; envelope-from=ps@pks.im;
 helo=out3-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Mon, 30 Aug 2021 17:48:10 -0000


--JCpuf63311R1PK25
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Aug 30, 2021 at 06:33:15PM +0200, Denis 'GNUtoo' Carikli wrote:
> On Mon, 30 Aug 2021 17:23:44 +0200
> Daniel Kiper <daniel.kiper@oracle.com> wrote:
>=20
> > CC-ing Denis and Patrick...
> >=20
> > On Thu, Aug 26, 2021 at 05:08:21PM -0500, Glenn Washburn wrote:
> > > Hi Daniel,
> > >
> > > On Thu, 26 Aug 2021 20:00:32 +0200
> > > Daniel Kiper <daniel.kiper@oracle.com> wrote:
> > >
> > > > Hi Glenn,
> > > >
> > > > On Wed, Aug 25, 2021 at 06:06:30PM -0500, Glenn Washburn wrote:
> > > > > Hi Daniel,
> > > > >
> > > > > What are the chances this patch series can be reviewed in the
> > > > > near future? Some feedback would be greatly appreciated.
> > > >
> > > > I can see the following patches from you waiting in my review
> > > > queue:
> > > >   - [CRYPTO-LUKS v1 00/19] Fixes and improvements for
> > > > cryptodisks+luks2 and a few other things.
> > > > https://lists.gnu.org/archive/html/grub-devel/2020-07/msg00088.html
> > > >   - [CRYPTOMOUNT-TEST 0/7] Add LUKS1/2 tests for cryptomount
> > > >     https://lists.gnu.org/archive/html/grub-devel/2020-08/msg00010.=
html
> > > >   - [PATCH 0/5] Testing improvements
> > > >     https://lists.gnu.org/archive/html/grub-devel/2020-12/msg00246.=
html
> > > >   - [CI 00/17] Gitlab CI and test framework improvements
> > > >     https://lists.gnu.org/archive/html/grub-devel/2021-02/msg00071.=
html
> > > >   - [PROCFS 0/5] Add and improve (proc) entries
> > > >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00264.=
html
> > > >   - [PATCH 0/4] Various LUKS2 improvements
> > > >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00272.=
html
> > > >   - [PATCH 0/4] Miscellaneous changes to aid in troubleshooting
> > > >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00279.=
html
> > > >   - [PATCH] fs: Allow number of blocks in block list to be
> > > > optional, defaulting length to device length
> > > > https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00286.html
> > > >   - [PATCH v2 0/2] cryptodisk: Allows UUIDs to be compared in a
> > > > dash-insensitive manner
> > > > https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00344.html
> > > >   - [PATCH] command: Add silent mode to read command to suppress
> > > > input echo
> > > > https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00291.html
> > > >   - [PATCH 0/2] Allow overriding commands
> > > >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00292.=
html
> > > >   - [PATCH 00/12] Grub-shell improvements
> > > >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00390.=
html
> > > >   - [PATCH v2 0/8] Various fixes/improvements for tests
> > > >     https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00110.=
html
> > > >   - [PATCH 0/3] Refactor/improve cryptomount data passing to
> > > > crypto modules
> > > > https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00129.html
> > > >
> > > > Please sort them in the order of importance/preference/... Then I
> > > > will be looking at them (more or less) in that order, one patch
> > > > set at a time.
> > > >
> > > > I hope I did not miss any of your patches.
> > >
> > > As far as I can tell, this is the full list.
> >=20
> > Great!
> >=20
> > > My order preference is as follows:
> > >
> > > These two patches are only first because it should be a quick
> > > review.
> > >   - [PATCH] command: Add silent mode to read command to suppress
> > >     input echo
> > >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00291.ht=
ml
> > >   - [PATCH] fs: Allow number of blocks in block list to be optional,
> > >     defaulting length to device length
> > >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00286.ht=
ml
> >=20
> > OK.
> >=20
> > > This is a high priority because I think it should be merged before
> > > the keyfile and detached header support patch series. If this is
> > > merged, I'll submit and updated keyfile and detached header patch
> > > series that works with this patch series.
> > >   - [PATCH 0/3] Refactor/improve cryptomount data passing to crypto
> > >     modules
> > >     https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00129.ht=
ml
> >=20
> > Denis, Patrick, are you both OK with this?
> I'm OK with it.
>=20
> The "Refactor/improve cryptomount data passing to crypto modules" looks
> way cleaner than what we had before: it can scale better than the
> previous design because it's more generic, it can be extended more
> easily, and we can have more fine grained communication between the
> cryptodisk and the backends.

Agreed, this has been a pain point in the current architecture.

Patrick

--JCpuf63311R1PK25
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEtGnoACgkQVbJhu7ck
PpRlYg/+KKmCER3AZo+fclpT6ZKDQ9MZWhQqaVncIfVMQgxtlyATwA+PIs/RDfde
GFkG/bHWhsI92X1DsYMgeBstdABIftRD1k8CU6Uq7PQUB9RE4NCOf5imGGFo44Zx
byE3l8t50NdPWCXxOS3oLlZ8v52mYMkh8iWXI8MctLPL8M+SyYxoI62gBq/4Im8R
j1bkgoPM4ufyAKzZSDJIFciiHqdTiubtxR9HFLmLnrlxcOWYLIPtwyz3HLIiP3m4
HDz294XjwriQaBYY0Ch9k5DQ/o/GELvpS3k4y3R6J7rTwNFrQKZrhuB0OmyMs7wz
c0FCe65fjwFjrSoyZ5l2QA4O4MCJnFMtOwBsOJAgKv9PrjAueRp7vL9GND5VdSgP
2/f7kQd723LAPnDa7ekjkYx7S/tn/N0L2IUQvkKQAlcFtgV6UwmKdOOYQ7u7JR98
8VtP8ywWQkKV5etGXg6CO5Z8/x0pdPa3IaZf/wpsAKO0E0I1TLq8fSKxtR20n4DB
i1ZUPmSS6UADaWLWQxvQs12CeHK1FWYW4mRLxMMUyezDaV1RON9hpHaeWH+xBe3r
zsxdgUnCWlkq0gtySH+2ou8p3jAoQpZvYuSuaVCZlGM4FIIA56OeNBUbbDbP1ol7
jLmUUzeFCI6OJN0zERUeCw0FFJRgT62Do4pxETPwsducUYkmX9A=
=CIRj
-----END PGP SIGNATURE-----

--JCpuf63311R1PK25--


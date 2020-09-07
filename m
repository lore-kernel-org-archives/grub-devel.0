Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kFJ4R-000565-Mz
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2020 11:28:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60322)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kFJ4Q-00051Q-5y
 for grub-devel@gnu.org; Mon, 07 Sep 2020 11:28:38 -0400
Received: from wout2-smtp.messagingengine.com ([64.147.123.25]:44245)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kFJ4O-0007ME-6z
 for grub-devel@gnu.org; Mon, 07 Sep 2020 11:28:37 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 00DEEB47;
 Mon,  7 Sep 2020 11:28:34 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Mon, 07 Sep 2020 11:28:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm2; bh=Ss7VsTZTRDZUw3uj5d5GV9BEuqP
 mkDH+YCtf1gZkftM=; b=QhZS8/lkSFPcVU2Od/mvAsTr1W5ualWovf3TwlfPn8x
 xVuBCP9VpKTzf+VP1/3A44rXvrI45C8X5d80g3P8rGEQrVwFETH+SuecLRhw2zjl
 e8nkoW9p8i0fJ0kqhknUOVKXhOY+MUUkpa2TZac05BbZUe+hJPWpiVQHL8GS/Mft
 fxvx/SiFBfTb2mze9g4UVMUJYWtqAGxdRkxU8n6HM4SWoUpbejHBF6oLYT+Vc3s9
 ChDKDE/E+sG7IOqBRJkP0lyvmldCtzoxzOWBIp03XadcdrOy4Zlxk/9LfMtmgzDH
 ciLgv+ULoUT539J3HxKnlaMBXRWvZ4pLFQTb7ethluA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=Ss7VsT
 ZTRDZUw3uj5d5GV9BEuqPmkDH+YCtf1gZkftM=; b=jDPp1t0aV160rAc2b4S7cE
 yw0V62PWBza/GR1/LRXIUZHQU6I3ka/oBPk3CFBkEn9zedeelAurKyfyA6gJKSqF
 9asOblmQR40o0kqW2+wiunHKYNq5Tj1SS6sNUZZudvVaTrg3xsFw7TsNeajPitV/
 ms4CdvRMxAsnckGIAXECasnQwDwolS88iE5YEl1UPOJoVcM8DgGTPJBAIslxMsl/
 0lbGpJgOpAtFtrMQmBnAC7YNOgoHH9ZfgGpVuFYI6eDNlJZe33RGYYvnEgHM7jrr
 RHrv0YShKnobYzmOTsH239FO3iI/ubPNwrCxLuE3T8v7u/r5tNBBIaZRr4luTY+Q
 ==
X-ME-Sender: <xms:olFWX4A5U4Xnekl6O5J1YM757fZhuqfWCBmn24Qt0XVPciVjv16MxA>
 <xme:olFWX6iXDtQLOW6rvBx6nsVkaRlSMQ-aFM97pADGd3DPWeRbP8XaFoelkFf_vlCcL
 F4XOpl_5CiZqgM0Pg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedrudehtddgledtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucenucfjughrpeffhffvuffkfhggtggujgesghdtre
 ertddtvdenucfhrhhomheprfgrthhrihgtkhcuufhtvghinhhhrghrughtuceophhssehp
 khhsrdhimheqnecuggftrfgrthhtvghrnhepheeghfdtfeeuffehkefgffduleffjedthf
 dvjeektdfhhedvlefgtefgvdettdfhnecukfhppeekledrudegrdefkedrudefgeenucev
 lhhushhtvghrufhiiigvpedutdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:olFWX7nat9ys7VbmxkZn1fwW6mkKBuOksp_m5TxUFuVfxwKTj8-zng>
 <xmx:olFWX-zCOX6vS3o43YzTtB6os8FDReo8dUUkcw7bE8iNRiuZ0JXb5Q>
 <xmx:olFWX9TKiznfBRayP_9JtH1MUf4nWwrdpKotuIn0Mq3qOLiRn1_CQQ>
 <xmx:olFWX4MXHxk17IFZ8coWbHIdCmx5tr1Eej59hlln-K_D2WYzMFVSVw>
Received: from vm-mail.pks.im (x590e2686.dyn.telefonica.de [89.14.38.134])
 by mail.messagingengine.com (Postfix) with ESMTPA id 10F313064610;
 Mon,  7 Sep 2020 11:28:33 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 56a58718
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 7 Sep 2020 15:28:33 +0000 (UTC)
Date: Mon, 7 Sep 2020 17:28:32 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] cryptodisk: Properly handle non-512 byte sized sectors.
Message-ID: <20200907152832.GA146863@tanuki.pks.im>
References: <f520aecfa28d2a91be7ee42ef24da6ff5ec38914.1598429170.git.ps@pks.im>
 <20200901232100.510456-1-development@efficientek.com>
 <20200901190124.7460ac57@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="UugvWAfsgieZRqgk"
Content-Disposition: inline
In-Reply-To: <20200901190124.7460ac57@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=64.147.123.25; envelope-from=ps@pks.im;
 helo=wout2-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/07 11:26:12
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
X-List-Received-Date: Mon, 07 Sep 2020 15:28:38 -0000


--UugvWAfsgieZRqgk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Sep 01, 2020 at 07:01:24PM -0500, Glenn Washburn wrote:
> The main difference with this patch is that sector_size is renamed to
> log_sector_size, grub has enough inaccurate or misleading names.
> Additionally, rename LOG_SECTOR_SIZE to LUKS_LOG_SECTOR_SIZE and
> CRYPT_LOG_SECTOR_SIZE to GRUB_CRYPTODISK_IV_LOG_SIZE and moved to
> cryptodisk.h.  Also a comment was reworded for clarity.
>=20
> Glenn

Now picked up and sent as part of v3 of the patch series, thanks a lot!

Patrick

--UugvWAfsgieZRqgk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl9WUZ8ACgkQVbJhu7ck
PpSe0w//eIjmDSA0DpkMfH0Lh7K1pVoVMdX7Piw8JGtwsW13D7A5/X9rxaehoByW
dpQulg1Ta474FtBGHpG7b1uacdPpc/rE5N1A5aKutoEd6mYTeDTDHQsu8CeBtNHq
DD6Ucrl88He92wf54rwaAQ+meB/6LBvsRuf5DxlCmLqWTik2bvFZJlO7Zba5avLr
Gl77LRcYUKyrga3Am6R14qTfHgt45245sgMxdeZV9Eod3xfTOdaOVTlXysXOkjYV
4iJoBAQO5pjGvFG594AeFNWPJpvh54W0k+vTDSbV+M/5zV2aaFSbQL3cVHdX7KSZ
5ZdmSJ+52aAYF4PuXGZm2H3A9ljvxURW2rdw4Yn3PWJIyjaOlHmZoN2xXhCY+oHw
QD2qeN5bqItQAZJUfUggi1yPFhYFte75HiXCNdnFDVnvJCg/Z9i0+myttHNebH84
+BY8EI6OhjdrqrCnHVy7M1defzekqVEPqdIEyddNtYMV3Dm5HrAmGqO/WLc7xgOq
wKvFA6Yi+0jaeAx5kni1XIgSkZFo8H9aen3iLhkC+QRTAbZ3Sw/wz0eVpPmtYNw9
oZKB/rqGKahfCxlnEVb9PsxkLGLOtjFgpEuzJdzFyOE3YtamIiePj433tGz7pER9
ZrHg6SlBgpKIngy0jfer5KtAisDGvvfYNEVSFmDr626oA5DEb7U=
=LMaB
-----END PGP SIGNATURE-----

--UugvWAfsgieZRqgk--


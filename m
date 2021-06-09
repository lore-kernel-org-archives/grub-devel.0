Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lqqWQ-0006tp-5C
	for mharc-grub-devel@gnu.org; Wed, 09 Jun 2021 01:12:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43892)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1lqqWO-0006tU-EU
 for grub-devel@gnu.org; Wed, 09 Jun 2021 01:12:56 -0400
Received: from out5-smtp.messagingengine.com ([66.111.4.29]:60561)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1lqqWM-0008Ma-GW
 for grub-devel@gnu.org; Wed, 09 Jun 2021 01:12:56 -0400
Received: from compute6.internal (unknown [10.202.2.46])
 by mailout.nyi.internal (Postfix) with ESMTP id 0222D5C1A18;
 Wed,  9 Jun 2021 00:56:50 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute6.internal (MEProxy); Wed, 09 Jun 2021 00:56:50 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=Te57n3FdbPyiqOS6qsxmpWEoJ4Y
 bwISR7fhcJf8KMVE=; b=CkD6DxzgUFOxH2MFsQ0rLRwltYTrUXTYlKctUZMqU3f
 SgJGeBvzqLUEBwrsN0L3N1mnq3or4RWc+kttxMaHb4piwX7Yf4sXxrPlAmAFZjtX
 uERVCfD1PglIyFlmFTAlrAZhYhj9UxenSYINhdAYd8QbDAwSAMLaKIKMzn0Z3m+t
 kZcE0VdTtV+NfKdOklLoNvkVLIPJnqecBc4HRS89wvT9XC4TR0B7qu/8UTo2rgHP
 csafuDKpazikeScD2h9/I/QJo7FJ/QB9+Kq2pnjZdZ97CG+l+8jdQQSq42/FqMtA
 JKBgV1CQOX5J9SbzOQglL8V18DI+L9litnup8FmPcNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=Te57n3
 FdbPyiqOS6qsxmpWEoJ4YbwISR7fhcJf8KMVE=; b=hz7rgMqSiP7ngc+D5lNbVd
 uChonjW/xI2ub+17IfzfSRtcHnCauIPUmNluglYVIbHh23nkQmh9dtQ2205hX8Kl
 tuU41BYfgQ7BjukUiZDVNCYOildlyER9IIl3/5xhd9RaRhKd+wLuM4VH1VO1q3KU
 aN9nPnwSNhYYYvxRJAJxPmDq4GcM8qhw9NQi9NvsDbc0b9h6mKswT3G4AexUFw21
 31dASTjAmfAY+2Kndy81wKgW9oj0r5R+5UCo1h0EWzJwGRVe4hc8Dl2aXNWDaE8U
 l8p0adS6iDe1Nl+gaeqiSaFAPDOTnNBC1tUHTcTHlW61i2gVaR8TK4lnCCUSjxxQ
 ==
X-ME-Sender: <xms:EUrAYJXAvtNiboEVf99TzzkhZftPMkIpQpxhgmB5cfG2GNx3XpZZiw>
 <xme:EUrAYJn5j5CzB8MT5BvVyWjUqUxnp10hiAPrirdNjrfBTti8cl2a-ltxhOH5qumUG
 A9GEhLTo83A8qeLZQ>
X-ME-Received: <xmr:EUrAYFYU-aVkTaJhUmoqnCcszHzd9z1QmXYUofmRrPMWCSZ_9TXYA6SCTDXMVN7Y-y4QbOE2HWtL-KeUywWAS_n5wdEZ5ApTJcLySXMU_1bs8Ya7B0qZRDh9>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduledrfedutddgkeduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtdorredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpedvfeefvdfhleehheelgeehtdevieeikeffudevvdduteefffejffejleelfeevhfen
 ucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhlfhhrohhmpehpshesph
 hkshdrihhm
X-ME-Proxy: <xmx:EUrAYMVYfgv13aDlA6tVFjSKgApjiwI0wFl-IpzOCVbLsy5knqvmJA>
 <xmx:EUrAYDmObFAgKB9Il3ItPKmfpl-io74OZb9Il17rD1PyqmNM7yzvIQ>
 <xmx:EUrAYJdgctGLZ1taOeW5jU-Ov1Es7wN2yzkohJcahFxCnzgATzvs2w>
 <xmx:EUrAYLvXOz_Kp_EST-RuWimRKG_Wm8JtuG8Q2kXNkvKJUMRhtksw6w>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Jun 2021 00:56:48 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id ddee310f
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 9 Jun 2021 04:56:41 +0000 (UTC)
Date: Wed, 9 Jun 2021 06:56:40 +0200
From: Patrick Steinhardt <ps@pks.im>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: Re: GRUB 2.06 is out - what next?
Message-ID: <YMBKCAjBofuLHjTc@ncase>
References: <20210608175818.dq4pwlpc2xpfwnzl@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="iqTRRID20+7WJ+7M"
Content-Disposition: inline
In-Reply-To: <20210608175818.dq4pwlpc2xpfwnzl@tomti.i.net-space.pl>
Received-SPF: pass client-ip=66.111.4.29; envelope-from=ps@pks.im;
 helo=out5-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Wed, 09 Jun 2021 05:12:56 -0000


--iqTRRID20+7WJ+7M
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Tue, Jun 08, 2021 at 07:58:18PM +0200, Daniel Kiper wrote:
> Hi all,
>=20
> As you may saw the GRUB 2.06 is out! This means, among others, code
> unfreeze... :-) I am going to start reviewing all the patches which are
> lingering in my mailbox since 2020 in July (yeah, this year if somebody
> wants to ask ;-) ). I will be going backwards. So, I will be looking at
> the latest patches first. If you think some patches are more important
> than others please reply to this email. I will try to take your voice
> into account. I hope I will be able to clear whole backlog by the end of
> this year. Of course your help is appreciated. Especially if you feel
> you are able to review a given set of patches. This should offload me
> a bit. In parallel I will be looking at the new patches which will be
> posted on the grub-devel. This way we should avoid new backlog in the
> future...
>=20
> Additionally, I will be working on improving the GRUB governance,
> testing, etc. This, of course, requires a lot of help from you too. So,
> expect I will be approaching you directly in the following months and
> asking for help in this and that...
>=20
> Last but not least, you may expect next release in first half of 2022.
>=20
> Stay tuned...

Good news! I'll be rerolling my three patch series in the following days
then which implement:

    - Argon2 support for LUKS2.

    - An extension of the EFI memory allocator to request additional
      areas on demand. This is mainly required for Argon2 support given
      that it requires huge chunks of memory.

    - osprober support for LUKS2.

Thanks a lot for your efforts.

Patrick

--iqTRRID20+7WJ+7M
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmDASgcACgkQVbJhu7ck
PpQ0GQ/9HmtlZooBAZmHSebmZEt+Fnp2QYH6U6w2Q8cno87f1GIe6z4U1VylzD7w
mtJxblKXSqKplSG7qzf8RgRjbENhI/p9B3UO7LlgqmadGOb3ucOX0nmma6ZJ3zHJ
Tj/919vvMsmnoSqHbo95QrOREG5AlbntHtQ27Zm9XipF6VZpzWlMWrFTg6DfbeCX
Z7wST8icmIinJIPlDBey5e8D0vswKVWIgKA0SdPhOdErISxTm3O7AKC2M/QPgERW
SvppHGWQSWodc5Uj596KFd9Gm/PwwGTPiTT+Cuu76gZgnuZwNdiqJjeGERAaYeQU
SvBHs+CLHxxj2/LrQ/+b1jljYqSGWtgaYezhQ0+kAX6IySYXFHpYDbLqNrUYqBvE
XdFJ1Z6cE6sX4npwdYqSDGfcspG4hSP6DHFBDUvDAtzd47pHdKzKpLUP4JkmurBh
bDq6n98T2tyOJZckWAEHxMm/zku5AQVDH4Bb6cDd4CKLkhp/aV1nEZ33JBZXKxqU
PhenPXMSdZYgICqUys4Lek3tWUNIARSjaaGP5n/Id1Y5w3fZ6jUPhC3amgi6IhEO
a4efMzkvXT88vFX6uXKIB0Sd5eq2Yq4GbNUDb5vCE4V7YVVND8tqJdNWJcl86M3L
LVYXbIaEW5JyzH1u4s7bW7dCLWmmyXSQJKLvLOcfnCrHzIIzn+I=
=7LXT
-----END PGP SIGNATURE-----

--iqTRRID20+7WJ+7M--


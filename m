Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j1mkl-0006hn-1K
	for mharc-grub-devel@gnu.org; Wed, 12 Feb 2020 02:48:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58738)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1j1mkj-0006hU-1V
 for grub-devel@gnu.org; Wed, 12 Feb 2020 02:48:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1j1mki-0007Bc-7G
 for grub-devel@gnu.org; Wed, 12 Feb 2020 02:48:08 -0500
Received: from wout3-smtp.messagingengine.com ([64.147.123.19]:47169)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1j1mkh-0007BQ-Vu
 for grub-devel@gnu.org; Wed, 12 Feb 2020 02:48:08 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id EE40D52A;
 Wed, 12 Feb 2020 02:48:06 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Wed, 12 Feb 2020 02:48:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=Dp4jfF1a3XbCyCCoKnh/A05k9Ia
 MQmtCdSu4beTpBwI=; b=aIFwgYUcDIOYTM33rSZc/K4f32LmOfQUTNUvnsniloV
 WDnDgC/KZhuvS7C350lZH1gq1LhQRr6jnfGONMFe67G+SvTAkrR+oc7Rtf6GEUnk
 a7zZluhnsaPFPtr9PFBFEI6C94DCtq9qpYZXZhIzWYebxW1Z3z4puerchygAbpBw
 PeZOpx/XjvKjYo6Z1/B8J8IEfwcv0hxe5F3RPQKOpWQ/8EkIkOVCNsvhk+rfHYIF
 NeGSoxGIPygVFDEIwB4ngcwesnHnyg6kov4gNrZa1/C777RonsILMFmhiUCE1Kfy
 +5RE7wurugyrCynm70eyqewCf0BRj5cV1YDjbBAI8mg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=Dp4jfF
 1a3XbCyCCoKnh/A05k9IaMQmtCdSu4beTpBwI=; b=BCbQiqQ9FY2/paPIHckaXT
 t21X4WVcBF2oh24xIMptJ+wHLFM2VvoF2KA75w6c02OisEmVTMlwyi8kYox0Kwvy
 0zVGpd4VPIG1uqHmq5hKrsZp9qrevJCke/cBPrxOFHejGIJWsgW5aELnX0N2rSXQ
 yO1MyrH2GMpBuc5Ck9lErj3SYE+1mEy3pFaBaNoQq7OVkNQdza/e/4Hdk4B5KJBY
 deVHtgyBU3gmO2WdEXd3QOrPV/Ga2Rkbt+JBYQ3QEadTk7Hw4MiiVPTiHiHo6tOE
 yzokB5I3MLC3iKGozLoxsKI+hAU53fu7uRPcFeIjiTetHoR4t0riF/tum4w4NefQ
 ==
X-ME-Sender: <xms:tq1DXqnp5uXOmce61rkflPw20i5rjGn6IzMpXjDRGqhqhi1N4ayevg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrieeggddutdejucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeejrdduke
 efrddutdelrdefgeenucevlhhushhtvghrufhiiigvpedunecurfgrrhgrmhepmhgrihhl
 fhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:tq1DXmFIMPAh6iYkfCPEvlXoukX6MOqyDJWLPGB3xp60ERswoiHAcA>
 <xmx:tq1DXjrkrD6Wgs6GzpZz0u5DzUmod2Ic5L_cx-jqJ5YBWnkIX7QMbQ>
 <xmx:tq1DXi5SIMUCC6huN7NUiDgtTxjxyLymxcQ2NMTzeUV7EayCCn_rYw>
 <xmx:tq1DXi7UliFAkZrBRsPKAO2EUgKZjzniO46AdL2WBv8uSnC9GJ677Q>
Received: from vm-mail (x4db76d22.dyn.telefonica.de [77.183.109.34])
 by mail.messagingengine.com (Postfix) with ESMTPA id E37E13280068;
 Wed, 12 Feb 2020 02:48:05 -0500 (EST)
Received: from localhost (<unknown> [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id c20ed94c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 12 Feb 2020 07:48:04 +0000 (UTC)
Date: Wed, 12 Feb 2020 08:48:29 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 3/5] disk: luks2: Add missing newline to debug message
Message-ID: <20200212074829.GB4330@ncase>
References: <cover.1580998938.git.ps@pks.im>
 <c17cd219785e947bdc9010a546d2aaf58b553f10.1580998938.git.ps@pks.im>
 <20200211213622.4zwhjm5gzcarls7b@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="E39vaYmALEf/7YXx"
Content-Disposition: inline
In-Reply-To: <20200211213622.4zwhjm5gzcarls7b@tomti.i.net-space.pl>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.19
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
X-List-Received-Date: Wed, 12 Feb 2020 07:48:10 -0000


--E39vaYmALEf/7YXx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Feb 11, 2020 at 10:36:22PM +0100, Daniel Kiper wrote:
> On Thu, Feb 06, 2020 at 03:27:31PM +0100, Patrick Steinhardt wrote:
> > The debug message printed when decryption with a keyslot fails is
> > missing its trailing newline. Add it to avoid mangling it with
> > subsequent output.
> >
> > Signed-off-by: Patrick Steinhardt <ps@pks.im>
>=20
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>=20
> I will take it as a separate patch.
>=20
> By the way, please use "luks2:" instead of "disk: luks2:" in the subject.

Will do!

Patrick

--E39vaYmALEf/7YXx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEtmscHsieVjl9VyNUEXxntp6r8SwFAl5DrcwACgkQEXxntp6r
8SzbFg/+OXCjLLVBTKGWm7ozPAdq/DOGSAo3juveQaUFM+glRtH5Qq4D4/Yho2ev
iQZttScQeNcVcAqmL03aqNa1x0wfLiXlDlBhB7d99tgZ05ipN8pFr+XVjDtUVzPB
j9QacvmBjZaI9xpBqDsWpqlbo+ZMhfflyOHCydbLcpiCiCKcoB8SXMeXYq86qM6P
4LwHrtodxD6OyBZSGVfPLI7kCidagxg5tzOOKrI3twcuFzgYvjsqDLQ3fGG5qq36
jbcJ7lXDPxIAceJ1tmkG2nuiHeyVGnPp81hz89eGAcykWohgduQig5rwNtEkD1/P
UGno1diIsEU8qcfofbtYc3VCrTfs7fG2Qu8txuv4MhVB+5lUY+3h2eCWQdXVKtnG
/KHoAq98ySv0gBJeIBWFWdwnN0p1gPCzCefPPfMzzwK0uMJdYTYGapZdYWPPx4Vk
RL3jz2gpf3wDiifbag1+RNedIy4yGzSdFC03qoJHicCrkav4E8zam918Z5kbMdLP
WGx3nqJ9ymXJ7YJAHEAP+YKpIkfDBeBdmTpkDSfCasVcOg8ps0a0cvbCvwD6rPc1
8EkugQyjaijbWii5nkezXNBrrgafsB3rS4sg5ZV9+21ccTUiQQsQN34t8Hmi0+tv
Bw7lejXM9bOHmaj7s9GV0Ga7cmSreKrSny/fpNuCVx6yZv0AhS8=
=neg/
-----END PGP SIGNATURE-----

--E39vaYmALEf/7YXx--


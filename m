Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jiMqs-0002FM-J0
	for mharc-grub-devel@gnu.org; Mon, 08 Jun 2020 14:50:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59132)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jiMqp-0002BX-Kq
 for grub-devel@gnu.org; Mon, 08 Jun 2020 14:50:28 -0400
Received: from out4-smtp.messagingengine.com ([66.111.4.28]:48071)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jiMqo-0003ma-H6
 for grub-devel@gnu.org; Mon, 08 Jun 2020 14:50:27 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id D89E45C0079;
 Mon,  8 Jun 2020 14:50:25 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Mon, 08 Jun 2020 14:50:25 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=11bWow2LPfjJ5TFr1VM66P2DgKV
 +na1g3AC1qscm6c8=; b=QtGczpb6/5UhE+0cCBDXz6QbiurAimRBFPk3OlmZUXy
 ZYlterfYsL0I2eFcqRYq8WKpdn8SjY0FeLPDgLpnDPoUz1iHg5ChUGucUS/bSgb9
 wmPvt6nCYV9lYDXXV0ik3MD36J8a9e6KXYDKI32qFXRVTfGd1EykNJW6g7Da8kRi
 xa3cwqINiIyfyMGiekm+3cIRQfXgO15m8TJhiaPoq9PYWZVjJkIA5iPP/5ynMeXk
 Q5bHYVVJtRI1pwDM1l/Wz+z1kj/F5ovbWUx1P7N+RnBwTtW4xaToYYNck8m9CXWk
 4kuoKXVLflRepIEHqLguhgdZkzkC8LKcD/IlcogswhQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=11bWow
 2LPfjJ5TFr1VM66P2DgKV+na1g3AC1qscm6c8=; b=C0TXzAgSbcfRHPw4R+YtRZ
 VDzxncjES1GKgZd7Slaq3uIvKJcqtpqkYzBAuLPug/VNqH3pQ9/FZaq5acAsloGk
 doQKhPmtC+sV8Rlr/gfpUEy0ZVKnzOuiQSsivi4wITpGNkRyrWKRI/3IYraACs/r
 ulcXEQOeLi35uTwYc+yZ74Nx9EHIavExQkj7/doqspAdHbjMH/CditXarrcSO8Au
 rf6i2wx0P5dHEf9O4a7NwtBQPYF1pTm6nQRnM849c776fFczIWN4fJPCq3WKkASs
 kzfp5asG1Qow7NWrmndXIxup3xNiCjPmvyrYVgr2YOi5GIWZFbIJYHc/yi0ahD6w
 ==
X-ME-Sender: <xms:cYjeXvFhT8n1PKbbVT1l9rp7Xa7vNulBE2rCARuUsxb0jXa9qZAhlg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrudehvddgjedtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepjeekrdehhedruddvtddrudeigeenucevlhhushhtvghrufhiiigvpedtnecurf
 grrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:cYjeXsVV7Zg_so-hajs8e6Qr0FMtxyQbyOU4IYkWa5HIKGvBGjgCZA>
 <xmx:cYjeXhLbGDdbM-mT27_yXorwypGkCrjhlaO_iiugkZFtuwGFHmEorQ>
 <xmx:cYjeXtHe4p9fg69A5jq-q52WPq46SwoVaMDHIajkvdTfrF_hU0At_Q>
 <xmx:cYjeXkCcGk-y1WqGqVVnHPkogblntwFTJAQAuDXg0CY4-MLUjgkX7g>
Received: from vm-mail.pks.im (x4e3778a4.dyn.telefonica.de [78.55.120.164])
 by mail.messagingengine.com (Postfix) with ESMTPA id D094F30614FA;
 Mon,  8 Jun 2020 14:50:24 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 710cae88
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 8 Jun 2020 18:50:19 +0000 (UTC)
Date: Mon, 8 Jun 2020 20:51:43 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: v4 for detached headers and key files
Message-ID: <20200608185143.GA26347@xps.pks.im>
References: <20200604034324.4565-1-GNUtoo@cyberdimension.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="X1bOJ3K7DJ5YkBrT"
Content-Disposition: inline
In-Reply-To: <20200604034324.4565-1-GNUtoo@cyberdimension.org>
Received-SPF: pass client-ip=66.111.4.28; envelope-from=ps@pks.im;
 helo=out4-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/08 14:48:59
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Mon, 08 Jun 2020 18:50:28 -0000


--X1bOJ3K7DJ5YkBrT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Jun 04, 2020 at 05:43:18AM +0200, Denis 'GNUtoo' Carikli wrote:
> Hi,
>=20
> I've now addressed the comment of the following patch:
> - [ 5/6] cryptodisk: enable the backends to implement key.
>=20
> As there weren't other comments, I hope that everything is
> fine and that I didn't send the v4 too soon.
>=20
> Denis.

I've only had some nits about formatting. Please feel free to add my
Reviewed-by to all patches after you fixed these.

Patrick

--X1bOJ3K7DJ5YkBrT
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl7eiL4ACgkQVbJhu7ck
PpTxKRAAj3vxSHU0Addgt2KESJHN4Eg1e3CHBmG3Ywopw57gov8DR/GCSjLV3Bqj
L8k0ldVbjQgnGU8huHo+aA7ofVs940xsj6kGALU3ZjN4RNfuOz8qTluV1c+wKhyN
7gh/Llp2yX1YD4p7c3X4PsrMmGNzv13lHKWxFG2KUY+IS6yc5BCZC3gIG9CSlPry
jxTIFUjtDu+Rk5sxrs3oTrhgSCUHsNJ+4m5OQjEla4LQsfjbmuUbXO3RjLLItBPX
GQMBTizv4tugR9qIe3nQ+bb1m1fwVyAlIxrQR68lccEnol4tXHA5LDwKPmubdAB7
qpV8blwexcWwHw8Q3JetBA8WLCVQmnzXygWIAJuc1sejguq0fqyDdmJxeeDLQy9v
0HoPhBdenxfYf95+EGHhAH1vRE3sGcefL/AlkzaNPQ3zYK4jm4hoyX522GT52/91
g31Qj4nTC+e/1wwndweFzMocvlYgTqlIHYyhD0L75qjiKutwSkTmTtV7XcM3/iiR
j4bTCHitvdbcN7fHskCiymxmVBNsgoZMUrFIv/t33G+CEc44MnRI6ZdTfu4Wzqvw
CIC/ErUabW5aqARI4mVry68wE7LUEl7cJi03vHAuWZqH3Iksad60/wGCNr7zhY/A
4rVnLi92eB7w294g0PSDe7d1iLf4aN/Ln9xwXJZsbQ3Q2CJ54Ak=
=7RDe
-----END PGP SIGNATURE-----

--X1bOJ3K7DJ5YkBrT--


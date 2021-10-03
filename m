Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mX8FP-0007Yh-Jg
	for mharc-grub-devel@gnu.org; Sun, 03 Oct 2021 16:38:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47958)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mX8FN-0007YG-Rc
 for grub-devel@gnu.org; Sun, 03 Oct 2021 16:38:09 -0400
Received: from out5-smtp.messagingengine.com ([66.111.4.29]:58407)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mX8FL-0006iG-LB
 for grub-devel@gnu.org; Sun, 03 Oct 2021 16:38:09 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 20E6F5C0126;
 Sun,  3 Oct 2021 16:38:04 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Sun, 03 Oct 2021 16:38:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm2; bh=WOqxRJUB2EoC8CmidsrgeOvjB5n
 jyXX5xvtujrhssB8=; b=WeGb3/u3boLljaWQ643mpRIT+IN/yCm+ZTDl6Ybjd/8
 2p7r7JzRTQTADPieEt3L9g0L87Dstuf1ywNMllQhUIOWefXbvTT/2FVRNLF7kaxE
 LHiQHtj907t7WTlz83f9nqJV8j47Zx7m5UbWPAcUtfB0znAgD5HCoQdPZ385EFMa
 RRl6LjsVdMqwTGcwNMjTeDdzIbns4Js9F6esBX/zyiZJoWgIGYoxanEflujiObxl
 Bw88gStezZxizJz8dRGxjNX5spttKGkSYDQ6Bc5gyuhvxL7UPRbbEXiEAlCtfTJo
 oV8Y6KECOwjfEmkRLUBVRzs8zY6fjdt7Il9osi8PAmw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; bh=WOqxRJ
 UB2EoC8CmidsrgeOvjB5njyXX5xvtujrhssB8=; b=B/emosJs6arojD5Ss7tPWu
 Gs3IGYF//O+sKWlAZv8erlTXoE88hpPC9Srvc1cTFKZF3ska2XfgoIHwwFlEW/cS
 0E4tk3vSfzpRJlCtWWFUcjFj0wleO82eJJxpPYfM7szhSm+8A5IuBzqEQTuhcM40
 NNLRZJYA/tmjI0A/2L+WQsMp95FFEOzN016Ulq4zxIuaE2SOmxEgL3CZ95WNhtaB
 f6PKetDmtRMstVCpJDMZSaB8uSNhbVflITW09mvu96HPp0d4oFv5Qj1sE915TNcQ
 BxzQe21hnnli9EojwAE7XqVSQ6LewzZpA/nx2MHhqwNWM447yiACqMTnYSGQ3agQ
 ==
X-ME-Sender: <xms:qxRaYZk-iTCYPYYcQzJBQB2kReMpuiYWsoUODOv3HANTUNx-hY2nAg>
 <xme:qxRaYU05r6PQ4VWflwwR5t8iVocooolrWYV5idLQQI43PfregY69pMoMQUZTyHgxw
 08mN8hz2oT88uMHOw>
X-ME-Received: <xmr:qxRaYfrrcq9Y9Bih4yBni-DeFjiOqbmvZ-JZMfMhn4KS1NiX0cUIx5NiEKW_vSTyDTrPgFUEpgNHCio0vMlaDydjR39L>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrudeltddgudeglecutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfh
 necuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhsse
 hpkhhsrdhimh
X-ME-Proxy: <xmx:qxRaYZmBTI9iesm0Y9UFuBw9H8yu6yjxlb_1MlU-FY0L0oTc5Zlxdg>
 <xmx:qxRaYX1oUiMsgW6jKz6OAOvQVLtdZyEyPZf0RcmlZfZK2Qwqg5jtCw>
 <xmx:qxRaYYtnGU5IvLgvmVPfW4SA2TNF6yB5OSJXdm8SDFL61nGX__7jtQ>
 <xmx:rBRaYQ_HztqdHHURngp0gBGoj4RRGS1iaBTHLR0nbXDBu4X0vwHvRA>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 3 Oct 2021 16:38:03 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id c2aa505a
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 3 Oct 2021 20:38:02 +0000 (UTC)
Date: Sun, 3 Oct 2021 22:41:28 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Glenn Washburn <development@efficientek.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: [PATCH] luks2: Fix decoding of digests and salts with escaped
 chars
Message-ID: <YVoVZqUwV9qJFxnk@tanuki>
References: <b3e53ade997e56fb7d611816d9d93bc0788d1e22.1628708038.git.ps@pks.im>
 <20210928151310.zundjcaeleek4o4t@tomti.i.net-space.pl>
 <20210928125524.01ff264a@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="xGWzYrGlKsyR2/kp"
Content-Disposition: inline
In-Reply-To: <20210928125524.01ff264a@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=66.111.4.29; envelope-from=ps@pks.im;
 helo=out5-smtp.messagingengine.com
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
X-List-Received-Date: Sun, 03 Oct 2021 20:38:10 -0000


--xGWzYrGlKsyR2/kp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Sep 28, 2021 at 12:55:24PM -0500, Glenn Washburn wrote:
> On Tue, 28 Sep 2021 17:13:10 +0200
> Daniel Kiper <dkiper@net-space.pl> wrote:
>=20
> > CC-ing Glenn...
>=20
> Thanks, I missed this
>=20
> > On Wed, Aug 11, 2021 at 08:55:32PM +0200, Patrick Steinhardt wrote:
> > > It was reported in the #grub IRC channel that decryption of LUKS2
> >=20
> > Which IRC network?

On Libera.

> > > partitions fails with errors about invalid digests and/or salts. In
> > > all of these cases, what failed was decoding the Base64
> > > representation of these, where the encoded data contained invalid
> > > characters.
> > >
> > > As it turns out, the root cause is that json-c, which is used by
> > > cryptsetup to read and write the JSON header, will escape some
> > > characters by prepending a backslash when writing JSON strings. Most
> > > importantly, this also includes the forward slash, which is part of
> > > the
> >=20
> > Wait, is not it jsmn lib bug? If it is should not we take updated
> > version of jsmn? Or if it is not fixed there propose jsmn upstream
> > patch?
>=20
> I had this same thought. It looks like its not a bug in upstream, but
> expected behaviour and a known and intentional limitation[1]. Based on
> a cursory look, it seems that a goal of jsmn is to do no memory copying
> (I suppose to be aimed at memory constrained environments). So the
> parsed json strings returned are basically pointers into the original
> json string passed to the parser.
>=20
> There has been some work to add unescaping[2], but nothing that has
> been accepted as far as I can tell.

Yeah, that's been my take as well here. It's surprising when you first
hit this, especially so given that the escaping is entirely optional.

> > > Base64 alphabet and which may optionally be escaped. Because GRUB
> > > doesn't know to unescape such characters, decoding this string will
> > > rightfully fail.
> > >
> > > Fix the issue by stripping the escape character for forward slashes.
> > > There is no need to do so for any other escaped character given that
> > > valid Base64 does not contain anything else.
> > >
> > > Signed-off-by: Patrick Steinhardt <ps@pks.im>
> > > Reported-by: Afdal
> >=20
> > Reported-by should go before SOB. And it would be nice if you could
> > get Afdal's email address...

He didn't want to provide any, so I can either switch this and keep it
without mail, or drop the line entirely. As you wish.

[snip]
> > > +  grub_memmove (unescaped, in, inlen);
> > > +
> > > +  /*
> > > +   * JSON strings can escape some characters. Given that we expect
> > > +   * Base64-encoded input here, the only character from the Base64
> > > alphabet
> > > +   * which may optionally be escaped is the forward slash. We thus
> > > strip away
> > > +   * the escape character if we see '\/' in the input.
>=20
> Not technically true[3], "Any character may be escaped". This is only
> true (I assume) when assuming that the current JSON lib that cryptsetup
> uses is used to create the json header.

Ah, fair. Thanks for the pointer.

> > > +   */
> > > +  for (i =3D j =3D 0; i < inlen; i++) {
> > > +    if (i + 1 < inlen && unescaped[i] =3D=3D '\\' && unescaped[i + 1]
> > > =3D=3D '/')
> > > +      continue;
> > > +    unescaped[j++] =3D unescaped[i];
> > > +  }
>=20
> Another edge case would be to check for unicode escaped characters in
> the base64 alphabet. This would allow us to parse all valid base64
> encoded strings. Admittedly, it probably academic at this point because
> there's probably no LUKS2 software encoding, for instance, "A" as
> "\u0065". But I don't think it would be that hard to use a switch
> checking for "\u" followed by 4 digits in the proper range and decoding
> that.

Hum. We _can_ do this, but as you say it's rather academic. I'm on the
edge on how complete we want this to be. How about we just live with
this known shortcoming for now, but document that it only unescapes a
subset of JSON-encoded strings?

The other comments all look sensible to me, will apply. Thanks!

Patrick

--xGWzYrGlKsyR2/kp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmFaFXcACgkQVbJhu7ck
PpT2fQ//fi002YRh1kxaKAiAjQQU0h4+23D2Kkbqo9ZBMQV6M4P2+PwsZZ/Ac3vv
LpK0Vxoa6vSEdYGGaJMUspfDV2m00X6xYQL3TRg2Ijs9t0uqGkKC5IAupltlmYU+
2w2AFIdUfvWNkMqJf+hKEUeI5HEx5/bEVFQOB6hKmb7UsQrkRW6aC/pfGiJ5w41f
bvRoaX6p+b0kGVPy0K0U19n/du7/1ci0F2pvW6QGxYMvTYV+ui8cdfF88L73Dp/n
qFQlI7UQ+7+KeQqrP+FGIamlsX5GW7O1ySpD5jq49JU1TSHczxd5Fjf2FZyqBLMQ
sPzayZjbj8mnELhLQH0kca+y5UL3KZWTnuH+Zh8vEomQyQ/DWp8OUEqGEEUAgIdW
R8JAjrk1zRdKag/YR17zoKAuNP5YIBynEah72hpdmF1qPSqJMsb4WykLJMLz8HcT
dPp+ostTfAaFmaBJmfHf1XKCmoAGUCM2IqgxpNoqmIQPgi9fCElCqBesV6rT9nWH
79Xck0TlanQPzN+0WEynMwNtlq0GPFdJVspWs9wnSSvdmtVuYMHy9wsIXeuT1mx5
B0F1iZgRU/hhPrr2nrWv9ZqOERTUlOfdzU7R5TXvW+WaHslj7C9GYPa8b6UN1Nj6
q0xDFzlRbRy9X4erBAyzswx1cSFaTywh3riZ7HNojm5M3IinFNw=
=ADZb
-----END PGP SIGNATURE-----

--xGWzYrGlKsyR2/kp--


Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oYhQp-0003Wr-Sr
	for mharc-grub-devel@gnu.org; Thu, 15 Sep 2022 01:28:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50986)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1oYhQn-0003Wg-Q6
 for grub-devel@gnu.org; Thu, 15 Sep 2022 01:28:58 -0400
Received: from mail-4317.proton.ch ([185.70.43.17]:48013)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1oYhQi-0007ZW-HC
 for grub-devel@gnu.org; Thu, 15 Sep 2022 01:28:57 -0400
Date: Thu, 15 Sep 2022 05:28:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail; t=1663219723; x=1663478923;
 bh=pvF1V4HfYx8C+qJ/toVNUxXFp5U8ERS4wsqxqKm6O88=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID;
 b=rtByTIW83fp4eX8FwnRTFWPuslw5mVOQzJen3ajUuvKmaTQr8Mee6OCeRUcUsHQB0
 8OMWnfC0+k3GS2MieiXP1Kz9kL0Gr+NwcfaCNDW8NzNH5ivnz/POQHtDF97LWtChzf
 wtTWZYHEL7D+kSrv7mFNXSxVxDKwdlUV1cPOpbL0xrt2/CCSN+uHV8JQtx7rZwg6Qr
 itM2AmmCX9AcFQkIRWLEmQ5B1WgolbbhoKZBBEJRrP56XR16d1I79O3Oi4KGFjzyeE
 UJszCXDTjmx3GW5gSdaojI063JKgcZqwViXlCf6XZkA8Xwzu1AcKg02LxXZ59Be5ll
 wMsKuU1g7HodA==
To: development@efficientek.com
From: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, "ps@pks.im" <ps@pks.im>
Subject: Re: [PATCH v6 1/1] plainmount: Support plain encryption mode
Message-ID: <u-ZTGOp8_8rJEjkOLSvnJtlvy_9xxVaPTxkxk8WVq1AZpvYwn1u3byTXegktcocdW81duulUbyQYX0z0NQMtbZM0L3MXss6vn0JNy3AGpsI=@fomin.one>
In-Reply-To: <20220914195457.0ccbc79f@crass-HP-ZBook-15-G2>
References: <A4xXyFnWk7olgGo4EprgiU_Vez1zS5a0qiEdkWAo6CV2U8h6SBjIW9EH7tcIbTr-He_9Iw03Mb_ePxgCSk_WpEZtl8PkcV_m3_wO90kBVuI=@fomin.one>
 <20220823011417.2598923f@crass-HP-ZBook-15-G2>
 <vyFkdznsl3u-NINLq9Jl0QyxDEc5bnkQNGhkD0yNzXZC_lMS4vxSXAOCey8O0aJ2pZEe5Q-y9PnFi74MUPqM7UwgWCxQN4Kjf5sPQlr613Q=@fomin.one>
 <20220914195457.0ccbc79f@crass-HP-ZBook-15-G2>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.17; envelope-from=maxim@fomin.one;
 helo=mail-4317.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 15 Sep 2022 05:28:58 -0000

------- Original Message -------
On Thursday, September 15th, 2022 at 12:54 AM, Glenn Washburn <development@=
efficientek.com> wrote:
>=20
> On Wed, 14 Sep 2022 16:15:56 +0000
> Maxim Fomin maxim@fomin.one wrote:
>=20
> > ------- Original Message -------
> > On Tuesday, August 23rd, 2022 at 6:14 AM, Glenn Washburn development@ef=
ficientek.com wrote:
> >=20
> > > Why does the return type changed from v5? I like it was better before=
,
> > > and I'm thinking the signature should be more like hash() in
> > > cryptsetup, that is have password and password_size arguments, to get
> > > rid of the non-NULL byte assumption. Moving the password asking code
> > > out of this function is fine though.
> > >=20
> > > > +{
> > > > + grub_uint8_t *derived_hash, *dh;
> > > > + char p;
> > > > + unsigned int round, i;
> > > > + unsigned int len, size;
> > > > +
> > > > + / Support none (plain) hash /
> > > > + if (grub_strcmp (hash, "plain") =3D=3D 0)
> > > > + {
> > > > + dev->hash =3D NULL;
> > > > + return key_data;
> > > > + }
> > > > +
> > > > + / Hash argument was checked at main func */
> > >=20
> > > This should password_size + (key_size / len). I forget what the 2 abo=
ve
> > > should be from (NULL byte and something else?), but I'm not sure its
> > > needed. The hash() function in cryptsetup allows for NULL bytes in th=
e
> > > password string. I think we should also, so p doesn't need to be NULL
> > > terminated.
> > >=20
> > > > + derived_hash =3D grub_zalloc (GRUB_CRYPTODISK_MAX_KEYLEN * 2);
> > > > + if (p =3D=3D NULL || derived_hash =3D=3D NULL)
> > > > + {
> > > > + grub_free (p);
> > > > + grub_free (derived_hash);
> > > > + grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
> > > > + return NULL;
> > > > + }
> > > > + dh =3D derived_hash;
> > > > +
> > > > + /*
> > > > + * Hash password. Adapted from cryptsetup.
> > > > + * https://gitlab.com/cryptsetup/cryptsetup/-/blob/main/lib/crypt_=
plain.c
> > > > + /
> > > > + for (round =3D 0, size =3D key_size; size; round++, dh +=3D len, =
size -=3D len)
> > > > + {
> > > > + for (i =3D 0; i < round; i++)
> > > > + p[i] =3D 'A';
> > > > +
> > > > + grub_strcpy (p + i, (char) key_data);
> > >=20
> > > This assumes that there are no NULL bytes in key_data.
> > >=20
> > > > +
> > > > + if (len > size)
> > > > + len =3D size;
> > > > +
> > > > + grub_crypto_hash (dev->hash, dh, p, grub_strlen (p));
> > >=20
> > > This also has a non-NULL byte assumption.
> >=20
> > Regarding NULL byte assumption. You mention it in the context of supply=
ing password
> > from grub terminal via interactive console or via '-p' option. How user=
 is supposed
> > to input NULL character? I couldn't find how to do it. If supplying NUL=
L byte is not
> > possible, then supporting this feature is useless. In cryptsetup 'passw=
ord size' is
>=20
>=20
> Yes, I don't think there is currently a way to add NULL bytes into the
> password string. This could change in the future (eg. patch to allow
> \xXX or \oOOO character escapes). Making this NULL byte agnostic will
> future proof this code. Do you think it will take much effort to make
> the change? If you are really against this, I can accept that, but in
> that case there should be at a minimum a comment above the function
> stating that it does not handle passwords containing NULL bytes.

I am not against this change, actually I already implemented it. I just wan=
ted to clatify
this issue - I was not sure that currently there is no way to type NULL byt=
e. I will make
the code NULL agnostic and write a big comment explaining current situation=
.

>=20
> > not used to support NULL byte in password, it is used for different pur=
pose: the key
> > size (-s in terms of plainmount syntax) parameter is optional, so 'pass=
word size'
> > parameter keeps password size. In plainmount key size is mandatory and =
should match
> > the actual password size, so 'password size' parameter is not needed.
>=20
>=20
> No, the 'password size' is not used to determine the 'key size' when
> key size is not given, nor is it to support NULL bytes in the password
> string. It is to support passwords that are a different size from the
> key size. What I was saying is that this allows the use of NULL bytes
> in the password hashing code (I've not tried sending a password with
> NULL bytes from the command line to see if there is a way for a user
> to put NULL bytes in the password string).
>=20
> Why should key size match password size? Why shouldn't I be able to
> have a password not equal to key size? The hash function should hash
> the password of any size to a string of bytes that is key size long.
> And that is what the cryptsetup code does.
>=20
> Glenn

I was incorrect when saying that key size must match password size. Current=
 plainmount
implementaion truncates hashed password if key size < len(hash(password)) a=
nd zero-padds
hash if key size > len(hash(password)). This happens if key size !=3D len(h=
ash()). This
behavior matches cryptsetup. However, I believe most users choose key size =
length that
matches len(hash_algorithm), so those 'corner cases' do not arise in practi=
ce.

Best regards,
Maxim


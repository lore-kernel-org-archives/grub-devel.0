Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oYV43-0004my-5r
	for mharc-grub-devel@gnu.org; Wed, 14 Sep 2022 12:16:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60054)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1oYV3o-0004iz-Me
 for grub-devel@gnu.org; Wed, 14 Sep 2022 12:16:35 -0400
Received: from mail-4323.proton.ch ([185.70.43.23]:25323)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1oYV3j-0005W2-5m
 for grub-devel@gnu.org; Wed, 14 Sep 2022 12:16:23 -0400
Date: Wed, 14 Sep 2022 16:15:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail; t=1663172165; x=1663431365;
 bh=+LgkvWH12oXum2n3nVQcBN0/BGPXQRWckSXEWqYguSQ=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID;
 b=IILNii4tS0YyqzAIk7QBgNnZ1RnBRO4IDkLz/a6tStZcJ0kV/1HGdbY+/Kjz3NP5y
 MpK8YG97a9yPyM+OpUlOUEFa7a0DxK0AepwQVZaEkBC/8T7ZUMI2y/gUx4d3MbuFQ8
 opPs/P9iDDAt7kwo8B6JAP641D1Ptmb/HmBhseulEQMgboJfBW5zD67ZAtzmI0YTXa
 wjqz1NtuPv4Vego4WpFdc3QQsrevXW0XZ1OmfLVlobuw+ifT51F8YgQhv50LMAE1YR
 P8We/9XzOkkGw2inhesS4rBMM5T8z7Shjswneffs1NjfzrmoL+azim/02OQi3HbkbD
 IpsWpSI5fHiuw==
To: development@efficientek.com
From: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, "ps@pks.im" <ps@pks.im>
Subject: Re: [PATCH v6 1/1] plainmount: Support plain encryption mode
Message-ID: <vyFkdznsl3u-NINLq9Jl0QyxDEc5bnkQNGhkD0yNzXZC_lMS4vxSXAOCey8O0aJ2pZEe5Q-y9PnFi74MUPqM7UwgWCxQN4Kjf5sPQlr613Q=@fomin.one>
In-Reply-To: <20220823011417.2598923f@crass-HP-ZBook-15-G2>
References: <A4xXyFnWk7olgGo4EprgiU_Vez1zS5a0qiEdkWAo6CV2U8h6SBjIW9EH7tcIbTr-He_9Iw03Mb_ePxgCSk_WpEZtl8PkcV_m3_wO90kBVuI=@fomin.one>
 <20220823011417.2598923f@crass-HP-ZBook-15-G2>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.23; envelope-from=maxim@fomin.one;
 helo=mail-4323.proton.ch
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
X-List-Received-Date: Wed, 14 Sep 2022 16:16:36 -0000

------- Original Message -------
On Tuesday, August 23rd, 2022 at 6:14 AM, Glenn Washburn <development@effic=
ientek.com> wrote:

> Why does the return type changed from v5? I like it was better before,
> and I'm thinking the signature should be more like hash() in
> cryptsetup, that is have password and password_size arguments, to get
> rid of the non-NULL byte assumption. Moving the password asking code
> out of this function is fine though.
>
> > +{
> > + grub_uint8_t *derived_hash, *dh;
> > + char p;
> > + unsigned int round, i;
> > + unsigned int len, size;
> > +
> > + / Support none (plain) hash /
> > + if (grub_strcmp (hash, "plain") =3D=3D 0)
> > + {
> > + dev->hash =3D NULL;
> > + return key_data;
> > + }
> > +
> > + / Hash argument was checked at main func */
>
> This should password_size + (key_size / len). I forget what the 2 above
> should be from (NULL byte and something else?), but I'm not sure its
> needed. The hash() function in cryptsetup allows for NULL bytes in the
> password string. I think we should also, so p doesn't need to be NULL
> terminated.
>
> > + derived_hash =3D grub_zalloc (GRUB_CRYPTODISK_MAX_KEYLEN * 2);
> > + if (p =3D=3D NULL || derived_hash =3D=3D NULL)
> > + {
> > + grub_free (p);
> > + grub_free (derived_hash);
> > + grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
> > + return NULL;
> > + }
> > + dh =3D derived_hash;
> > +
> > + /*
> > + * Hash password. Adapted from cryptsetup.
> > + * https://gitlab.com/cryptsetup/cryptsetup/-/blob/main/lib/crypt_plai=
n.c
> > + /
> > + for (round =3D 0, size =3D key_size; size; round++, dh +=3D len, size=
 -=3D len)
> > + {
> > + for (i =3D 0; i < round; i++)
> > + p[i] =3D 'A';
> > +
> > + grub_strcpy (p + i, (char) key_data);
>
>
> This assumes that there are no NULL bytes in key_data.
>
> > +
> > + if (len > size)
> > + len =3D size;
> > +
> > + grub_crypto_hash (dev->hash, dh, p, grub_strlen (p));
>
>
> This also has a non-NULL byte assumption.
>

Regarding NULL byte assumption. You mention it in the context of supplying =
password
from grub terminal via interactive console or via '-p' option. How user is =
supposed
to input NULL character? I couldn't find how to do it. If supplying NULL by=
te is not
possible, then supporting this feature is useless. In cryptsetup 'password =
size' is
not used to support NULL byte in password, it is used for different purpose=
: the key
size (-s in terms of plainmount syntax) parameter is optional, so 'password=
 size'
parameter keeps password size. In plainmount key size is mandatory and shou=
ld match
the actual password size, so 'password size' parameter is not needed.

Note that keyfile method of providing key material supports any character, =
including
NULL byte, and its current implementation does not depend on strcpy() funct=
ion.


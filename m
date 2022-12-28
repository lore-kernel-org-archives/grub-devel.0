Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pAaX8-0001Ib-Fl
	for mharc-grub-devel@gnu.org; Wed, 28 Dec 2022 12:48:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1pAaX5-0001GO-NA
 for grub-devel@gnu.org; Wed, 28 Dec 2022 12:48:03 -0500
Received: from mail-4323.proton.ch ([185.70.43.23])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1pAaWj-0006hy-NH
 for grub-devel@gnu.org; Wed, 28 Dec 2022 12:47:45 -0500
Date: Wed, 28 Dec 2022 17:47:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1672249658; x=1672508858;
 bh=UbTqjgK0l79cFTkIitTMSVSflGqQMnOI5RUVyfabjHQ=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=JVS4KxcB79FOhEk3Fh4vEKDEZIIjLXfdvNQrRd6e1SGnOuZOQtU8ZuhVMAisiSS5G
 INjHx7j8FSTJYV1Md6uZ4u5Xa4lGGc81b99xt5L4DnuCtM6Kmr6630MIBSg3rae9rt
 wB//TnEnemr1ehLax5g3vUPO5AvmHk8ZBDNSXfsPljLV01jGmZ9asJiKu/4p+uL7CL
 PI+PwZo2rvQbO2QbdvhwBmutwmCbFsPs7VG1xbeRsfdZ4j3we83mYFVtLU/hz4CpfY
 4gdlZoJVyvDG0k/3woB4Q/DdVnELAXuSGDVlXGxTq0bL6fwC+qKp+3Fu6gZieaUsN4
 pZ0QjWOmiQb2g==
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Cc: "dkiper@net-space.pl" <dkiper@net-space.pl>,
 "development@efficientek.com" <development@efficientek.com>,
 "ps@pks.im" <ps@pks.im>
Subject: Re: [PATCH v10] plainmount: Support plain encryption mode
Message-ID: <9LVQ5ute9BA-Y36g-rLr06EhBeDUHNJ6aYOf_i4EaHQvtQuOizXDdYcqAO84CbOZkQWHahxRkZ0LBeZItrbWw-LW2PgQ05ruiwkSIeM67hk=@fomin.one>
In-Reply-To: <PdpSaOivaW7NHjCqHLwWZnGl0rvfSouys9rD6PLz82_xDYPyeJOHQMLRWf9IztJz4qdCaJbTtaz3AHHBrLn7FmTg4zwTOO6dLcoLqnoNKUc=@fomin.one>
References: <PdpSaOivaW7NHjCqHLwWZnGl0rvfSouys9rD6PLz82_xDYPyeJOHQMLRWf9IztJz4qdCaJbTtaz3AHHBrLn7FmTg4zwTOO6dLcoLqnoNKUc=@fomin.one>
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
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 28 Dec 2022 17:48:04 -0000

------- Original Message -------
On Wednesday, December 28th, 2022 at 5:20 PM, Maxim Fomin <maxim@fomin.one>=
 wrote:

> From e7f54a0b78353c01bf4c966f871b3e3590222743 Mon Sep 17 00:00:00 2001
> From: Maxim Fomin maxim@fomin.one
>=20
> Date: Wed, 28 Dec 2022 13:19:36 +0000
> Subject: [PATCH v10] plainmount: Support plain encryption mode
>=20
> This patch adds support for plain encryption mode (plain dm-crypt) via
> new module/command named 'plainmount'.
>=20
> Signed-off-by: Maxim Fomin maxim@fomin.one
>=20
> ---
> Interdiff against v9:
> diff --git a/grub-core/disk/plainmount.c b/grub-core/disk/plainmount.c
> index eabedf4c3..47e64805f 100644
> --- a/grub-core/disk/plainmount.c
> +++ b/grub-core/disk/plainmount.c
> @@ -326,7 +326,7 @@ grub_cmd_plainmount (grub_extcmd_context_t ctxt, int =
argc, char *args)
> * Arbitrary data keys are supported via keyfiles.
> /
> password_size =3D grub_strlen (state[OPTION_PASSWORD].arg);
> - grub_memcpy (key_data, state[OPTION_PASSWORD].arg, password_size);
> + grub_strcpy ((char) key_data, state[OPTION_PASSWORD].arg);
> }
>=20
> / Set cipher mode (tested above) */
> @@ -334,9 +334,16 @@ grub_cmd_plainmount (grub_extcmd_context_t ctxt, int=
 argc, char **args)
> mode++ =3D '\0';
>=20
> / Check cipher */
> - if (grub_cryptodisk_setcipher (dev, cipher, mode) !=3D GRUB_ERR_NONE)
> + err =3D grub_cryptodisk_setcipher (dev, cipher, mode);
> + if (err !=3D GRUB_ERR_NONE)
> {
> - err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher %s"), cip=
her);
> + if (err =3D=3D GRUB_ERR_FILE_NOT_FOUND)
> + err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher %s"), cip=
her);
> + else if (err =3D=3D GRUB_ERR_BAD_ARGUMENT)
> + err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid mode %s"), mode)=
;
> + else
> + err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher %s or mod=
e %s"),
> + cipher, mode);
> goto fail;
> }
>=20

Hi, Daniel. Unfortunately I was very busy last time and could not get back =
to the patch earlier.=20

I have removed one instance of memcpy() where the function operates on C st=
ring. Other calls to
memcpy() operate on data buffers. Also, I improved error message where ciph=
er was correct, but
the mode was wrong. In previous version for input 'aes-xts-blah' error was =
'invalid cipher aes'.

Best regards,
Maxim Fomin


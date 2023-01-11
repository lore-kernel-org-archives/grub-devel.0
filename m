Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFi1G-0003Qh-2M
	for mharc-grub-devel@gnu.org; Wed, 11 Jan 2023 15:48:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1pFi1E-0003QD-B3
 for grub-devel@gnu.org; Wed, 11 Jan 2023 15:48:20 -0500
Received: from mail-4317.proton.ch ([185.70.43.17])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1pFi1A-0000Il-7S
 for grub-devel@gnu.org; Wed, 11 Jan 2023 15:48:19 -0500
Date: Wed, 11 Jan 2023 20:47:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1673470082; x=1673729282;
 bh=jHGFAREU3axtdIO41ikKdoSYVv4tgYH99GXrfnTsPZE=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=uySl86rcLQgV7suSecx7EjNvA8i1DJC3cX92/9QvSmOaZg1tT2fKc/zWGoIpuBLaD
 4pzgGXlsdDz/K/wbjgxuQKJQF2JR3Yf0Yl8D3Z+PeySJWRxagCtsB2sGpQqVVXmtBb
 ivUf2Il02p4LBivwWXVIYVFUbHr9XBkgfMVvgZbJezcHgtHEbyHuPkjdA13ykI+JqS
 aZzFjf2RIxkGZYHripyUbqFEMdCQQT3ZQc3MLR2C/Dy5JDHqLqKKkwM+4+hoZcWplB
 8KCB3a9dXXoYYzM+ONG35Rmdax/t+IYLBnHSJkwRLOm8TwXw+lZOtoji+ZM6BHdpD3
 hte1riN60hzag==
To: Daniel Kiper <dkiper@net-space.pl>
From: Maxim Fomin <maxim@fomin.one>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 "development@efficientek.com" <development@efficientek.com>,
 "ps@pks.im" <ps@pks.im>
Subject: Re: [PATCH v10] plainmount: Support plain encryption mode
Message-ID: <4Jdz1tR3zXavSL4ow1Ei2Ec-zZzj4WwnG_Yha_yNcmdIzOqAiCL4Rz46s-41uvosheRh1ClB0AI4FxpASPJEzStISvZESK0RJJ27y_1G2FQ=@fomin.one>
In-Reply-To: <20230110171757.fawrrwoaxdglrjb3@tomti.i.net-space.pl>
References: <PdpSaOivaW7NHjCqHLwWZnGl0rvfSouys9rD6PLz82_xDYPyeJOHQMLRWf9IztJz4qdCaJbTtaz3AHHBrLn7FmTg4zwTOO6dLcoLqnoNKUc=@fomin.one>
 <9LVQ5ute9BA-Y36g-rLr06EhBeDUHNJ6aYOf_i4EaHQvtQuOizXDdYcqAO84CbOZkQWHahxRkZ0LBeZItrbWw-LW2PgQ05ruiwkSIeM67hk=@fomin.one>
 <20230110171757.fawrrwoaxdglrjb3@tomti.i.net-space.pl>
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
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Wed, 11 Jan 2023 20:48:20 -0000

------- Original Message -------
On Tuesday, January 10th, 2023 at 5:17 PM, Daniel Kiper <dkiper@net-space.p=
l> wrote:
>=20
>=20
> On Wed, Dec 28, 2022 at 05:47:29PM +0000, Maxim Fomin wrote:
>=20
> > ------- Original Message -------
> > On Wednesday, December 28th, 2022 at 5:20 PM, Maxim Fomin maxim@fomin.o=
ne wrote:
> >=20
> > > From e7f54a0b78353c01bf4c966f871b3e3590222743 Mon Sep 17 00:00:00 200=
1
> > > From: Maxim Fomin maxim@fomin.one
> > >=20
> > > Date: Wed, 28 Dec 2022 13:19:36 +0000
> > > Subject: [PATCH v10] plainmount: Support plain encryption mode
> > >=20
> > > This patch adds support for plain encryption mode (plain dm-crypt) vi=
a
> > > new module/command named 'plainmount'.
> > >=20
> > > Signed-off-by: Maxim Fomin maxim@fomin.one
> > >=20
> > > ---
> > > Interdiff against v9:
> > > diff --git a/grub-core/disk/plainmount.c b/grub-core/disk/plainmount.=
c
> > > index eabedf4c3..47e64805f 100644
> > > --- a/grub-core/disk/plainmount.c
> > > +++ b/grub-core/disk/plainmount.c
> > > @@ -326,7 +326,7 @@ grub_cmd_plainmount (grub_extcmd_context_t ctxt, =
int argc, char *args)
> > > * Arbitrary data keys are supported via keyfiles.
> > > /
> > > password_size =3D grub_strlen (state[OPTION_PASSWORD].arg);
> > > - grub_memcpy (key_data, state[OPTION_PASSWORD].arg, password_size);
> > > + grub_strcpy ((char) key_data, state[OPTION_PASSWORD].arg);
> > > }
> > >=20
> > > / Set cipher mode (tested above) */
> > > @@ -334,9 +334,16 @@ grub_cmd_plainmount (grub_extcmd_context_t ctxt,=
 int argc, char **args)
> > > mode++ =3D '\0';
> > >=20
> > > / Check cipher */
> > > - if (grub_cryptodisk_setcipher (dev, cipher, mode) !=3D GRUB_ERR_NON=
E)
> > > + err =3D grub_cryptodisk_setcipher (dev, cipher, mode);
> > > + if (err !=3D GRUB_ERR_NONE)
> > > {
> > > - err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher %s"),=
 cipher);
> > > + if (err =3D=3D GRUB_ERR_FILE_NOT_FOUND)
> > > + err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher %s"),=
 cipher);
> > > + else if (err =3D=3D GRUB_ERR_BAD_ARGUMENT)
> > > + err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid mode %s"), m=
ode);
> > > + else
> > > + err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher %s or=
 mode %s"),
> > > + cipher, mode);
> > > goto fail;
> > > }
> >=20
> > Hi, Daniel. Unfortunately I was very busy last time and could not get b=
ack to the patch earlier.
>=20
>=20
> No problem...
>=20
> > I have removed one instance of memcpy() where the function operates on =
C string. Other calls to
> > memcpy() operate on data buffers. Also, I improved error message where =
cipher was correct, but
> > the mode was wrong. In previous version for input 'aes-xts-blah' error =
was 'invalid cipher aes'.
>=20
>=20
> Now your patch is in the upstream. Thank you for doing this work!
>=20
> Daniel

Thanks! I am glad to see this patch merged)

Best regards,
Maxim Fomin


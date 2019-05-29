Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVzNT-00087U-05
	for mharc-grub-devel@gnu.org; Wed, 29 May 2019 10:16:27 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55932)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hVzNQ-00084n-Cm
	for grub-devel@gnu.org; Wed, 29 May 2019 10:16:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hVzNP-0006r1-6K
	for grub-devel@gnu.org; Wed, 29 May 2019 10:16:24 -0400
Received: from mail-it1-x142.google.com ([2607:f8b0:4864:20::142]:51133)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <neil@nmacleod.com>) id 1hVzNO-0006qC-LM
	for grub-devel@gnu.org; Wed, 29 May 2019 10:16:23 -0400
Received: by mail-it1-x142.google.com with SMTP id a186so4109657itg.0
	for <grub-devel@gnu.org>; Wed, 29 May 2019 07:16:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=nmacleod-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=V/VR1bJD+0nML0Lar23xwjhKn9GHsnnCSW5wZp84Uto=;
	b=z1Ckj+rbebSGzWQ3zzxSfgK7CkIVTdQjc+CZFa48T76CQpYlytwnWhsXAtj7phebhF
	vZdDxmmQxxZHHQcQ4+PI4OqZp+xyuLZavayvRSGcECX38iZi1cLEzUmimWaZJgOMVQZe
	6dcdSBUhkM0xRM6onH1+DTjvZrTKV2Q/uYUYg83YRfOh8+j3yVu7o8JxOhBcoXULuM9a
	T2pMDRXXs8GVw9p/wSSl4nNATrN7Kb3JoErXB04M3keezBKrgq2W7ebNrbRyDhtK5bmL
	kVu/YV0U72H2PjIGFJCmSI2Gr24A+PPGEa7mz2urKvwi15n+YHrVmuyhJrb7E2KUdBlh
	pdlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=V/VR1bJD+0nML0Lar23xwjhKn9GHsnnCSW5wZp84Uto=;
	b=aeNjKTEM5A8peMqHj7t9gBAG5mJZ5XpSBtc85m6zLgPviatYP48xo8BenzzMD/qtF0
	84J+BMsHJtfcJ+DVBplsKPFPVJpRDoF8zff9DXCo+wpD1T3efq69KOiecNKpbBIdLPuv
	IfKZ5w64FgUfNuyGszVvJzZ2Mn7bLbxXvZFFoG2jUZ/a6/Rc+g3y7txGy4KFB172ZTcV
	GD4aolpUKk+WxCB2prlP3jiSaEy7S/sRlnvpRhTU98MiVy+jGUW5QEyQWIXEd0K2c8ch
	PX54rrm1FLXOyUK4Ed68iaKEmsXSjgd70avY+Xqf0KRweCvgSifYybEklGRBNOUzaLrU
	YoNA==
X-Gm-Message-State: APjAAAVO4Mk+NOsivXDdn2fDsSa6B0ev/ktUZci+hUF/4XvWwdHLF7xO
	B1X3289WW1ZqCDOwYITROHErxYf/n2714Io+Uk3YRrezPcA=
X-Google-Smtp-Source: APXvYqwqH33k9lydEkFy2AqPz/df0dHLZq2Joxi0m/LHbivhWhosxMS0dN8qrlUoBJtLD5LthhBAehTRV9/g4zxIqik=
X-Received: by 2002:a02:3506:: with SMTP id k6mr6803056jaa.41.1559139381231;
	Wed, 29 May 2019 07:16:21 -0700 (PDT)
MIME-Version: 1.0
References: <20190529063454.32016-1-glaubitz@physik.fu-berlin.de>
	<20190529111751.2kdragltox7dbzjw@tomti.i.net-space.pl>
In-Reply-To: <20190529111751.2kdragltox7dbzjw@tomti.i.net-space.pl>
From: Neil MacLeod <neil@nmacleod.com>
Date: Wed, 29 May 2019 15:16:02 +0100
Message-ID: <CAFbqK8mk4Mv+cAVggH97brnQwb3OLKG3SBeLfgmDomYx1o2aEQ@mail.gmail.com>
Subject: Re: [PATCH] f2fs: Disable gcc9 -Waddress-of-packed-member
To: Daniel Kiper <dkiper@net-space.pl>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
	The development of GNU GRUB <grub-devel@gnu.org>,
	Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::142
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 29 May 2019 14:16:25 -0000

Hi Daniel

I can confirm that grub (based on
53e70d30cf0d18e6c28bab0ab8d223a90d3e1b46) is building with gcc-9.1 and
this new patch.

I'm not in a position to run-time test the resulting grub binary, but
it does at least now build!

Many thanks
Neil

On Wed, 29 May 2019 at 12:18, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> Neil, could you test this patch?
>
> On Wed, May 29, 2019 at 08:34:55AM +0200, John Paul Adrian Glaubitz wrote=
:
> > Disable the -Wadress-of-packaed-member diagnostic for the grub_f2fs_lab=
el
> > function since the result is found to be false postive.
> >
> > A pointer to the 'volume_name' member of 'struct grub_f2fs_superblock' =
is
> > guaranteed to be aligned as the offset of 'volume_name' within the stru=
ct
> > is dividable by the natural alignment on both 32- and 64-bit targets.
> >
> > grub-core/fs/f2fs.c: In function =E2=80=98grub_f2fs_label=E2=80=99:
> > grub-core/fs/f2fs.c:1253:60: error: taking address of packed member of =
=E2=80=98struct grub_f2fs_superblock=E2=80=99 may result in an unaligned po=
inter value [-Werror=3Daddress-of-packed-member]
> >  1253 |     *label =3D (char *) grub_f2fs_utf16_to_utf8 (data->sblock.v=
olume_name);
> >       |                                                ~~~~~~~~~~~~^~~~=
~~~~~~~~
> > cc1: all warnings being treated as errors
> >
> > Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> > ---
> >  grub-core/fs/f2fs.c | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >
> > diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
> > index bb28b291b..8a9992ca9 100644
> > --- a/grub-core/fs/f2fs.c
> > +++ b/grub-core/fs/f2fs.c
> > @@ -1240,6 +1240,11 @@ grub_f2fs_utf16_to_utf8 (grub_uint16_t *in_buf_l=
e)
> >    return out_buf;
> >  }
> >
> > +#if __GNUC__ >=3D 9
> > +#pragma GCC diagnostic push
> > +#pragma GCC diagnostic ignored "-Waddress-of-packed-member"
> > +#endif
> > +
> >  static grub_err_t
> >  grub_f2fs_label (grub_device_t device, char **label)
> >  {
> > @@ -1260,6 +1265,10 @@ grub_f2fs_label (grub_device_t device, char **la=
bel)
> >    return grub_errno;
> >  }
> >
> > +#if __GNUC__ >=3D 9
> > +#pragma GCC diagnostic pop
> > +#endif
> > +
> >  static grub_err_t
> >  grub_f2fs_uuid (grub_device_t device, char **uuid)
> >  {
> > --
> > 2.20.1


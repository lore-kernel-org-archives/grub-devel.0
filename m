Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73B1DD10BFC
	for <grub-devel@archiver.kernel.org>; Sat, 26 Oct 2024 15:01:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t4iHE-00032W-Gb; Sat, 26 Oct 2024 11:00:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t4iHC-00032N-Vf
 for grub-devel@gnu.org; Sat, 26 Oct 2024 11:00:27 -0400
Received: from mail-yb1-xb29.google.com ([2607:f8b0:4864:20::b29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t4iHA-000138-Lq
 for grub-devel@gnu.org; Sat, 26 Oct 2024 11:00:26 -0400
Received: by mail-yb1-xb29.google.com with SMTP id
 3f1490d57ef6-e2e2d013f2dso3270765276.1
 for <grub-devel@gnu.org>; Sat, 26 Oct 2024 08:00:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729954821; x=1730559621; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=RBfPlJmwsG7ywWy80xBzqalJE1263XONjCcqc4RGq4E=;
 b=aMDRl9uid0wJrLk1XgmCIXGUBvCECqBOodK2ZkLcryuVFHvwVOcX3kptqx8nA0WZUr
 FxJmt1Mht7HNGR0YfU2IVjBMS40Mc8GgLQMrl88ZpPAmso3bdwjkbg355qqEvSTqnVnz
 kRbEbVKY9vb/9oGuhNNO+i8zC2RwlP5xQWlH2QRTogrMSBxnsZgXTitlhwrQ5rh08Xtp
 bu6b/7pHwON8MfKt3A91EkbJNBw1R9J+ZYv9TxzUIXWfI97LtWNjG/jYRy3D0+BeNpKN
 MCV1iB7Nkf8zH4UfI4iPHMD6WDzstd/9RVPqL4m/LupAnMuJxeAerD1URTTyGCwVu/eG
 +O7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729954821; x=1730559621;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=RBfPlJmwsG7ywWy80xBzqalJE1263XONjCcqc4RGq4E=;
 b=sWDZtT/CKoVJoP0yteExxBRWGcmK/ZRbILszISk7O2CtjNprpL5E01m+nkmrJCiS/h
 xQaEC11/51lbYj5EnEc4NscUdTh2EotuxAhtAZpJ8qGP3hnuPhEn3SQDGbVSuZKf5Mvu
 yIrPWtJGjH+JJrWoeDqqbYUlHWX7b7qfci9SkV2rvjLTmaqrxjSeytvdnxICE00g/qk+
 C7oh8dQFxKoRG/MZPJWAA4xs8hmimopKJK1IWKvOvfaSD81j9qXycTnBAmYCrQBIpvGL
 hJvJN6M+gS0Nvx2sbItzspiNof+Y2obO2BkfgXX0MKgy0L3gd5MpzLoKoEZZoCrn0G5X
 OyQA==
X-Gm-Message-State: AOJu0YyPFAXywTK+kkz8sLYe3p0lnSgt6Mj3rE/d2ScYAoeGH20awtrX
 ovFTxmW6Ue9uPnunvgOWJgbn7chW8mt3/8twni0jcgw8AcKoVzY42HhlxthNeeFkzjyFbeTivhf
 c9UXEuCkf4VHmU1yBZ3jUr6uIYWO8Hg==
X-Google-Smtp-Source: AGHT+IFZhXvvi+0dOheQA1N17r8QqAzmDGHePonOmStNx7OsjSNIoJ3qrb/VImr0RenPhNGoINl00s74ekVyRXrC818=
X-Received: by 2002:a05:690c:5:b0:6e3:3227:ec64 with SMTP id
 00721157ae682-6e9d8af9663mr26077527b3.35.1729954821394; Sat, 26 Oct 2024
 08:00:21 -0700 (PDT)
MIME-Version: 1.0
References: <20240817173023.3819-1-phcoder@gmail.com>
 <20240902161332.o752agqa6fryjswk@tomti.i.net-space.pl>
In-Reply-To: <20240902161332.o752agqa6fryjswk@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 26 Oct 2024 10:00:10 -0500
Message-ID: <CA+04=DYWvx40WgXUOPh3FMcM41Sag7x7JOtaZMweO3-KLTEM2Q@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] datetime: Support dates outside of 1901..2038 range
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::b29;
 envelope-from=adhamilt@gmail.com; helo=mail-yb1-xb29.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============0364776283055866976=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0364776283055866976==
Content-Type: multipart/alternative; boundary="0000000000009b5f180625627eca"

--0000000000009b5f180625627eca
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Just checking if this was still on the radar, seems mostly comment and type
changes so maybe a relatively minor update?

If any help is needed to make the adjustments let me know and I can help.

Thanks,
Andrew

On Mon, Sep 2, 2024 at 11:14=E2=80=AFAM Daniel Kiper <dkiper@net-space.pl> =
wrote:

> On Sat, Aug 17, 2024 at 08:30:22PM +0300, Vladimir Serbinenko wrote:
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
> > ---
> >  grub-core/lib/datetime.c | 31 ++++++++++++++++++++++++-------
> >  include/grub/datetime.h  | 15 +++++++--------
> >  2 files changed, 31 insertions(+), 15 deletions(-)
> >
> > diff --git a/grub-core/lib/datetime.c b/grub-core/lib/datetime.c
> > index 9120128ca..e4bdc5c4f 100644
> > --- a/grub-core/lib/datetime.c
> > +++ b/grub-core/lib/datetime.c
> > @@ -59,6 +59,8 @@ grub_get_weekday_name (struct grub_datetime *datetime=
)
> >  #define SECPERDAY (24*SECPERHOUR)
> >  #define DAYSPERYEAR 365
> >  #define DAYSPER4YEARS (4*DAYSPERYEAR+1)
> > +#define DAYSPER100YEARS (100*DAYSPERYEAR+24)
> > +#define DAYSPER400YEARS (400*DAYSPERYEAR+97)
> >
> >
> >  void
> > @@ -71,7 +73,7 @@ grub_unixtime2datetime (grub_int64_t nix, struct
> grub_datetime *datetime)
> >    /* Convenience: let's have 3 consecutive non-bissextile years
> >       at the beginning of the counting date. So count from 1901. */
> >    int days_epoch;
> > -  /* Number of days since 1st Januar, 1901.  */
> > +  /* Number of days since 1st January, 1 (proleptic).  */
> >    unsigned days;
> >    /* Seconds into current day.  */
> >    unsigned secs_in_day;
> > @@ -87,9 +89,25 @@ grub_unixtime2datetime (grub_int64_t nix, struct
> grub_datetime *datetime)
> >      days_epoch =3D grub_divmod64 (nix, SECPERDAY, NULL);
> >
> >    secs_in_day =3D nix - days_epoch * SECPERDAY;
> > -  days =3D days_epoch + 69 * DAYSPERYEAR + 17;
> > +  days =3D days_epoch + 369 * DAYSPERYEAR + 17 + 24 * 3 + 4 *
> DAYSPER400YEARS;
>
> I can imagine how this math was build but I would prefer if you add
> a comment where these numbers come from...
>
> > -  datetime->year =3D 1901 + 4 * (days / DAYSPER4YEARS);
> > +  datetime->year =3D 1 + 400 * (days / DAYSPER400YEARS);
> > +  days %=3D DAYSPER400YEARS;
> > +
> > +  /* On 31st December of bissextile years 365 days from the beginning
> > +     of the year elapsed but year isn't finished yet */
>
> I think the comment is not precise. It happens once per 400 years.
> Right? I think it should be clarified.
>
> > +  if (days / DAYSPER100YEARS =3D=3D 4)
> > +    {
> > +      datetime->year +=3D 396;
> > +      days -=3D 396*DAYSPERYEAR + 96;
>
> Where do these numbers come from? The math begs for comment.
>
> > +    }
> > +  else
> > +    {
> > +      datetime->year +=3D 100 * (days / DAYSPER100YEARS);
> > +      days %=3D DAYSPER100YEARS;
>
> Ditto.
>
> > +    }
> > +
> > +  datetime->year +=3D 4 * (days / DAYSPER4YEARS);
> >    days %=3D DAYSPER4YEARS;
> >    /* On 31st December of bissextile years 365 days from the beginning
> >       of the year elapsed but year isn't finished yet */
> > @@ -103,11 +121,10 @@ grub_unixtime2datetime (grub_int64_t nix, struct
> grub_datetime *datetime)
> >        datetime->year +=3D days / DAYSPERYEAR;
> >        days %=3D DAYSPERYEAR;
> >      }
> > +  int isbisextile =3D datetime->year % 4 =3D=3D 0 && (datetime->year %=
 100 !=3D
> 0 || datetime->year % 400 =3D=3D 0);
>
> Could you use bool instead? And define variable at the beginning of
> function?
>
> >    for (i =3D 0; i < 12
> > -      && days >=3D (i=3D=3D1 && datetime->year % 4 =3D=3D 0
> > -                   ? 29 : months[i]); i++)
> > -    days -=3D (i=3D=3D1 && datetime->year % 4 =3D=3D 0
> > -                         ? 29 : months[i]);
> > +      && days >=3D (i=3D=3D1 && isbisextile ? 29 : months[i]); i++)
> > +    days -=3D (i=3D=3D1 && isbisextile ? 29 : months[i]);
> >    datetime->month =3D i + 1;
> >    datetime->day =3D 1 + days;
> >    datetime->hour =3D (secs_in_day / SECPERHOUR);
> > diff --git a/include/grub/datetime.h b/include/grub/datetime.h
> > index bcec636f0..9289b0d00 100644
> > --- a/include/grub/datetime.h
> > +++ b/include/grub/datetime.h
> > @@ -54,7 +54,7 @@ void grub_unixtime2datetime (grub_int64_t nix,
> >  static inline int
> >  grub_datetime2unixtime (const struct grub_datetime *datetime,
> grub_int64_t *nix)
> >  {
> > -  grub_int32_t ret;
> > +  grub_int64_t ret;
> >    int y4, ay;
> >    const grub_uint16_t monthssum[12]
> >      =3D { 0,
> > @@ -75,15 +75,11 @@ grub_datetime2unixtime (const struct grub_datetime
> *datetime, grub_int64_t *nix)
> >    const int SECPERHOUR =3D 60 * SECPERMIN;
> >    const int SECPERDAY =3D 24 * SECPERHOUR;
> >    const int SECPERYEAR =3D 365 * SECPERDAY;
> > -  const int SECPER4YEARS =3D 4 * SECPERYEAR + SECPERDAY;
> > +  const grub_int64_t SECPER4YEARS =3D 4 * SECPERYEAR + SECPERDAY;
> >
> > -  if (datetime->year > 2038 || datetime->year < 1901)
> > -    return 0;
> >    if (datetime->month > 12 || datetime->month < 1)
> >      return 0;
> >
> > -  /* In the period of validity of unixtime all years divisible by 4
> > -     are bissextile*/
> >    /* Convenience: let's have 3 consecutive non-bissextile years
> >       at the beginning of the epoch. So count from 1973 instead of 1970
> */
> >    ret =3D 3 * SECPERYEAR + SECPERDAY;
> > @@ -94,13 +90,16 @@ grub_datetime2unixtime (const struct grub_datetime
> *datetime, grub_int64_t *nix)
> >    ret +=3D y4 * SECPER4YEARS;
> >    ret +=3D ay * SECPERYEAR;
> >
> > +  ret -=3D ((datetime->year - 1) / 100 - (datetime->year - 1) / 400 - =
15)
> * SECPERDAY;
>
> Again, please comment this math...
>
> >    ret +=3D monthssum[datetime->month - 1] * SECPERDAY;
> > -  if (ay =3D=3D 3 && datetime->month >=3D 3)
> > +  int isbisextile =3D ay =3D=3D 3 && (datetime->year % 100 !=3D 0 ||
> datetime->year % 400 =3D=3D 0);
>
> Ditto.
>
> And could you use bool instead of int?
>
> > +  if (isbisextile && datetime->month >=3D 3)
> >      ret +=3D SECPERDAY;
> >
> >    ret +=3D (datetime->day - 1) * SECPERDAY;
> >    if ((datetime->day > months[datetime->month - 1]
> > -       && (!ay || datetime->month !=3D 2 || datetime->day !=3D 29))
> > +       && !(isbisextile && datetime->month =3D=3D 2 && datetime->day =
=3D=3D 29))
>
> It would be nice to add a comment here too.
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000009b5f180625627eca
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Just checking if this was still on the radar, seems mostl=
y comment and type changes so maybe a relatively minor update?</div><div di=
r=3D"auto"><br></div><div dir=3D"auto">If any help is needed to make the ad=
justments let me know and I can help.</div><div dir=3D"auto"><br></div><div=
 dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew</div><div><br><div clas=
s=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Sep 2, 2024=
 at 11:14=E2=80=AFAM Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl=
">dkiper@net-space.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">On Sat, Aug 17, 2024 at 08:30:22PM +0300, Vladimir Serbinenko wrote:<br>
&gt; Signed-off-by: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" target=3D"_blank">phcoder@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/lib/datetime.c | 31 ++++++++++++++++++++++++-------<br=
>
&gt;=C2=A0 include/grub/datetime.h=C2=A0 | 15 +++++++--------<br>
&gt;=C2=A0 2 files changed, 31 insertions(+), 15 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/lib/datetime.c b/grub-core/lib/datetime.c<br>
&gt; index 9120128ca..e4bdc5c4f 100644<br>
&gt; --- a/grub-core/lib/datetime.c<br>
&gt; +++ b/grub-core/lib/datetime.c<br>
&gt; @@ -59,6 +59,8 @@ grub_get_weekday_name (struct grub_datetime *datetim=
e)<br>
&gt;=C2=A0 #define SECPERDAY (24*SECPERHOUR)<br>
&gt;=C2=A0 #define DAYSPERYEAR 365<br>
&gt;=C2=A0 #define DAYSPER4YEARS (4*DAYSPERYEAR+1)<br>
&gt; +#define DAYSPER100YEARS (100*DAYSPERYEAR+24)<br>
&gt; +#define DAYSPER400YEARS (400*DAYSPERYEAR+97)<br>
&gt;<br>
&gt;<br>
&gt;=C2=A0 void<br>
&gt; @@ -71,7 +73,7 @@ grub_unixtime2datetime (grub_int64_t nix, struct gru=
b_datetime *datetime)<br>
&gt;=C2=A0 =C2=A0 /* Convenience: let&#39;s have 3 consecutive non-bissexti=
le years<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0at the beginning of the counting date. So co=
unt from 1901. */<br>
&gt;=C2=A0 =C2=A0 int days_epoch;<br>
&gt; -=C2=A0 /* Number of days since 1st Januar, 1901.=C2=A0 */<br>
&gt; +=C2=A0 /* Number of days since 1st January, 1 (proleptic).=C2=A0 */<b=
r>
&gt;=C2=A0 =C2=A0 unsigned days;<br>
&gt;=C2=A0 =C2=A0 /* Seconds into current day.=C2=A0 */<br>
&gt;=C2=A0 =C2=A0 unsigned secs_in_day;<br>
&gt; @@ -87,9 +89,25 @@ grub_unixtime2datetime (grub_int64_t nix, struct gr=
ub_datetime *datetime)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 days_epoch =3D grub_divmod64 (nix, SECPERDAY, NULL=
);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 secs_in_day =3D nix - days_epoch * SECPERDAY;<br>
&gt; -=C2=A0 days =3D days_epoch + 69 * DAYSPERYEAR + 17;<br>
&gt; +=C2=A0 days =3D days_epoch + 369 * DAYSPERYEAR + 17 + 24 * 3 + 4 * DA=
YSPER400YEARS;<br>
<br>
I can imagine how this math was build but I would prefer if you add<br>
a comment where these numbers come from...<br>
<br>
&gt; -=C2=A0 datetime-&gt;year =3D 1901 + 4 * (days / DAYSPER4YEARS);<br>
&gt; +=C2=A0 datetime-&gt;year =3D 1 + 400 * (days / DAYSPER400YEARS);<br>
&gt; +=C2=A0 days %=3D DAYSPER400YEARS;<br>
&gt; +<br>
&gt; +=C2=A0 /* On 31st December of bissextile years 365 days from the begi=
nning<br>
&gt; +=C2=A0 =C2=A0 =C2=A0of the year elapsed but year isn&#39;t finished y=
et */<br>
<br>
I think the comment is not precise. It happens once per 400 years.<br>
Right? I think it should be clarified.<br>
<br>
&gt; +=C2=A0 if (days / DAYSPER100YEARS =3D=3D 4)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 datetime-&gt;year +=3D 396;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 days -=3D 396*DAYSPERYEAR + 96;<br>
<br>
Where do these numbers come from? The math begs for comment.<br>
<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 datetime-&gt;year +=3D 100 * (days / DAYSPER100Y=
EARS);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 days %=3D DAYSPER100YEARS;<br>
<br>
Ditto.<br>
<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 datetime-&gt;year +=3D 4 * (days / DAYSPER4YEARS);<br>
&gt;=C2=A0 =C2=A0 days %=3D DAYSPER4YEARS;<br>
&gt;=C2=A0 =C2=A0 /* On 31st December of bissextile years 365 days from the=
 beginning<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0of the year elapsed but year isn&#39;t finis=
hed yet */<br>
&gt; @@ -103,11 +121,10 @@ grub_unixtime2datetime (grub_int64_t nix, struct=
 grub_datetime *datetime)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 datetime-&gt;year +=3D days / DAYSPERYEAR;<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 days %=3D DAYSPERYEAR;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 int isbisextile =3D datetime-&gt;year % 4 =3D=3D 0 &amp;&amp; =
(datetime-&gt;year % 100 !=3D 0 || datetime-&gt;year % 400 =3D=3D 0);<br>
<br>
Could you use bool instead? And define variable at the beginning of functio=
n?<br>
<br>
&gt;=C2=A0 =C2=A0 for (i =3D 0; i &lt; 12<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 &amp;&amp; days &gt;=3D (i=3D=3D1 &amp;&amp; dat=
etime-&gt;year % 4 =3D=3D 0<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
? 29 : months[i]); i++)<br>
&gt; -=C2=A0 =C2=A0 days -=3D (i=3D=3D1 &amp;&amp; datetime-&gt;year % 4 =
=3D=3D 0<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0? 29 : months[i]);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 &amp;&amp; days &gt;=3D (i=3D=3D1 &amp;&amp; isb=
isextile ? 29 : months[i]); i++)<br>
&gt; +=C2=A0 =C2=A0 days -=3D (i=3D=3D1 &amp;&amp; isbisextile ? 29 : month=
s[i]);<br>
&gt;=C2=A0 =C2=A0 datetime-&gt;month =3D i + 1;<br>
&gt;=C2=A0 =C2=A0 datetime-&gt;day =3D 1 + days;<br>
&gt;=C2=A0 =C2=A0 datetime-&gt;hour =3D (secs_in_day / SECPERHOUR);<br>
&gt; diff --git a/include/grub/datetime.h b/include/grub/datetime.h<br>
&gt; index bcec636f0..9289b0d00 100644<br>
&gt; --- a/include/grub/datetime.h<br>
&gt; +++ b/include/grub/datetime.h<br>
&gt; @@ -54,7 +54,7 @@ void grub_unixtime2datetime (grub_int64_t nix,<br>
&gt;=C2=A0 static inline int<br>
&gt;=C2=A0 grub_datetime2unixtime (const struct grub_datetime *datetime, gr=
ub_int64_t *nix)<br>
&gt;=C2=A0 {<br>
&gt; -=C2=A0 grub_int32_t ret;<br>
&gt; +=C2=A0 grub_int64_t ret;<br>
&gt;=C2=A0 =C2=A0 int y4, ay;<br>
&gt;=C2=A0 =C2=A0 const grub_uint16_t monthssum[12]<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =3D { 0,<br>
&gt; @@ -75,15 +75,11 @@ grub_datetime2unixtime (const struct grub_datetime=
 *datetime, grub_int64_t *nix)<br>
&gt;=C2=A0 =C2=A0 const int SECPERHOUR =3D 60 * SECPERMIN;<br>
&gt;=C2=A0 =C2=A0 const int SECPERDAY =3D 24 * SECPERHOUR;<br>
&gt;=C2=A0 =C2=A0 const int SECPERYEAR =3D 365 * SECPERDAY;<br>
&gt; -=C2=A0 const int SECPER4YEARS =3D 4 * SECPERYEAR + SECPERDAY;<br>
&gt; +=C2=A0 const grub_int64_t SECPER4YEARS =3D 4 * SECPERYEAR + SECPERDAY=
;<br>
&gt;<br>
&gt; -=C2=A0 if (datetime-&gt;year &gt; 2038 || datetime-&gt;year &lt; 1901=
)<br>
&gt; -=C2=A0 =C2=A0 return 0;<br>
&gt;=C2=A0 =C2=A0 if (datetime-&gt;month &gt; 12 || datetime-&gt;month &lt;=
 1)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return 0;<br>
&gt;<br>
&gt; -=C2=A0 /* In the period of validity of unixtime all years divisible b=
y 4<br>
&gt; -=C2=A0 =C2=A0 =C2=A0are bissextile*/<br>
&gt;=C2=A0 =C2=A0 /* Convenience: let&#39;s have 3 consecutive non-bissexti=
le years<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0at the beginning of the epoch. So count from=
 1973 instead of 1970 */<br>
&gt;=C2=A0 =C2=A0 ret =3D 3 * SECPERYEAR + SECPERDAY;<br>
&gt; @@ -94,13 +90,16 @@ grub_datetime2unixtime (const struct grub_datetime=
 *datetime, grub_int64_t *nix)<br>
&gt;=C2=A0 =C2=A0 ret +=3D y4 * SECPER4YEARS;<br>
&gt;=C2=A0 =C2=A0 ret +=3D ay * SECPERYEAR;<br>
&gt;<br>
&gt; +=C2=A0 ret -=3D ((datetime-&gt;year - 1) / 100 - (datetime-&gt;year -=
 1) / 400 - 15) * SECPERDAY;<br>
<br>
Again, please comment this math...<br>
<br>
&gt;=C2=A0 =C2=A0 ret +=3D monthssum[datetime-&gt;month - 1] * SECPERDAY;<b=
r>
&gt; -=C2=A0 if (ay =3D=3D 3 &amp;&amp; datetime-&gt;month &gt;=3D 3)<br>
&gt; +=C2=A0 int isbisextile =3D ay =3D=3D 3 &amp;&amp; (datetime-&gt;year =
% 100 !=3D 0 || datetime-&gt;year % 400 =3D=3D 0);<br>
<br>
Ditto.<br>
<br>
And could you use bool instead of int?<br>
<br>
&gt; +=C2=A0 if (isbisextile &amp;&amp; datetime-&gt;month &gt;=3D 3)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 ret +=3D SECPERDAY;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 ret +=3D (datetime-&gt;day - 1) * SECPERDAY;<br>
&gt;=C2=A0 =C2=A0 if ((datetime-&gt;day &gt; months[datetime-&gt;month - 1]=
<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; (!ay || datetime-&gt;month !=3D=
 2 || datetime-&gt;day !=3D 29))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; !(isbisextile &amp;&amp; dateti=
me-&gt;month =3D=3D 2 &amp;&amp; datetime-&gt;day =3D=3D 29))<br>
<br>
It would be nice to add a comment here too.<br>
<br>
Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--0000000000009b5f180625627eca--


--===============0364776283055866976==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0364776283055866976==--


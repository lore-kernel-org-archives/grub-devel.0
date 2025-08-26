Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B2083CA0EFA
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 15:29:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqvbJ-000432-8z; Tue, 26 Aug 2025 11:28:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqvbD-00041t-BF
 for grub-devel@gnu.org; Tue, 26 Aug 2025 11:28:40 -0400
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqvb5-0007UZ-K4
 for grub-devel@gnu.org; Tue, 26 Aug 2025 11:28:38 -0400
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-afcb7a0550cso1002783266b.2
 for <grub-devel@gnu.org>; Tue, 26 Aug 2025 08:28:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756222101; x=1756826901; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=JpHy20NZVnKhP1AeWTHnhXIYzEpS8C6A7orCNzcebjw=;
 b=FK23+Sc3na3uNO0kNXUhTlX3b5VvzmRq/h5rY/+96a6x26k8jHjLEWFnNTWMuG0h2l
 F1miOidhvS+Z7YiLsx7xq2/+lFlsRUS7wOG3r+kMtCz492ja+MmoI1QHwpQpOAL+cvsr
 BrP1M70RXIreyekiyPP/JdK0CIDBHMmb70GAkD2m8oCj2mauIyAh8sgik2EPOcv8fyv1
 gnl0TWGPNTeiK6J4EcsBYrr1c6Erx0V0x18P7iQVT+LWlj4pHBXRI2/MVfbM+fZooaFx
 rpAll8oJFYeFYZgtBM8G2nCXzn7FxTcIeABrrxVDdCmeznfPD26Pf27IC+Osg3hYOwr4
 JOJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756222101; x=1756826901;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=JpHy20NZVnKhP1AeWTHnhXIYzEpS8C6A7orCNzcebjw=;
 b=sn8FTuYUWj/sRPMUrCGE+2PhHdbk0vj5s6toJJZ4DVxG90pGHulbl9zM7lVnWxVy2l
 is8Se1HY1XwYQwmDJnOGT1f+a/GtX7ln2O5/eEUgsr/aouNm/q77AwAS/ujWE6xgXnVm
 Fa8j03Wig6W7Fx2tTC43aIwyaxpE+it3dgN0mM7fp7+bCk7MW4l9Bog+Nq5z3mL5D4db
 /luS13aGw/6qnF3dK7NpwnsbmNiVMcR1x5BkLwCvHymTCQg0mutEM1Njvk354d9qoGYz
 bsM+wUstuEdJvJ33mqKg7Ns+J8/qZGLZkZ60iPExDqW41Y6YMwyW4SJO6UUVBwQr3ijC
 TZUQ==
X-Gm-Message-State: AOJu0YyHHwTTZk7erEeXJSXZ4GbCoDoa5M8BBjG0d1DwsbaCUePCblSf
 rdGAI9PjOiTOPbpbqGplt0syPNc2DJ7/GHvTg7ne9yO86frQWJEDNul4jmsrrrWv+DxxI+t6yMS
 mOUeO90Z1NT3ckEgl4oX+j2cp4EWs9WKboe8+
X-Gm-Gg: ASbGncufdI8oE7rqh+6puXbpr9UyaDB8A4pg3OMjBkxT0tcSlJ4LthKftTtsRVroBoE
 cyZaSndRFP90qJk0kcWukX9FU43SOe2tbNh1aZpJsIYgKS26sfLmnoU+4qifYrJ44AXJyGXtXrr
 fuydJuj0KPWB+Xk4QXnde1/BOClMdcG85dDBoVxaNtCZssqpxCJZhlnbo1rXujBnOByY9taJr6V
 7uDQUHRzB9ypxtaug==
X-Google-Smtp-Source: AGHT+IFvOE1cgYsR5n5U5NiUwL0gdF1+lKfQ4lnoX3zXpYqQ42j74ktrbroYxy0xsBkVjnCNZ1XpkURbMX5YDk9/IyU=
X-Received: by 2002:a17:907:86a3:b0:afe:8b53:449c with SMTP id
 a640c23a62f3a-afe8b535789mr595552266b.34.1756222101158; Tue, 26 Aug 2025
 08:28:21 -0700 (PDT)
MIME-Version: 1.0
References: <20250826031738.86977-1-adhamilt@gmail.com>
 <20250826031738.86977-2-adhamilt@gmail.com>
 <aK3NXSnGNzsbY0PG@tomti.i.net-space.pl>
In-Reply-To: <aK3NXSnGNzsbY0PG@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Tue, 26 Aug 2025 10:28:08 -0500
X-Gm-Features: Ac12FXyWSMPzV9PAPkGH6jTRicJ_Ir8wxjcid3ID50lTcP7ULMTXGXoFDYwP-34
Message-ID: <CA+04=DaXfXQc3wWN1oxrHqZ_oCH_ZPh+QtYWivuwofH5S20rAw@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] datetime: Support dates outside of 1901..2038 range
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, masayuki.moriyama@miraclelinux.com, 
 andrea.biardi@viavisolutions.com, phcoder@gmail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x636.google.com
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
Content-Type: multipart/mixed; boundary="===============4209367889758609628=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4209367889758609628==
Content-Type: multipart/alternative; boundary="0000000000007c81eb063d46523e"

--0000000000007c81eb063d46523e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I will make the requested changes tonight in a v5.

Just so I understand, is there some coding standard for preferring ternary
operators and comparing bools to true?

Thanks,
Andrew

On Tue, Aug 26, 2025 at 10:06=E2=80=AFAM Daniel Kiper <daniel.kiper@oracle.=
com>
wrote:

> On Mon, Aug 25, 2025 at 10:17:37PM -0500, Andrew Hamilton wrote:
> > Support dates outside of 1901..2038.
> >
> > Fixes: https://savannah.gnu.org/bugs/?63894
> > Fixes: https://savannah.gnu.org/bugs/?66301
> >
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
> > Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> > ---
> >  grub-core/lib/datetime.c | 64 ++++++++++++++++++++++++++++++++--------
> >  include/grub/datetime.h  | 27 ++++++++++++-----
> >  2 files changed, 71 insertions(+), 20 deletions(-)
> >
> > diff --git a/grub-core/lib/datetime.c b/grub-core/lib/datetime.c
> > index 8f0922fb0..a0f84d989 100644
> > --- a/grub-core/lib/datetime.c
> > +++ b/grub-core/lib/datetime.c
> > @@ -64,7 +64,10 @@ grub_get_weekday_name (struct grub_datetime *datetim=
e)
> >  #define SECPERDAY (24*SECPERHOUR)
> >  #define DAYSPERYEAR 365
> >  #define DAYSPER4YEARS (4*DAYSPERYEAR+1)
> > -
> > +/* 24 leap years in 100 years */
> > +#define DAYSPER100YEARS (100 * DAYSPERYEAR + 24)
> > +/* 97 leap years in 400 years */
> > +#define DAYSPER400YEARS (400 * DAYSPERYEAR + 97)
> >
> >  void
> >  grub_unixtime2datetime (grub_int64_t nix, struct grub_datetime
> *datetime)
> > @@ -76,10 +79,12 @@ grub_unixtime2datetime (grub_int64_t nix, struct
> grub_datetime *datetime)
> >    /* Convenience: let's have 3 consecutive non-bissextile years
> >       at the beginning of the counting date. So count from 1901. */
> >    int days_epoch;
> > -  /* Number of days since 1st Januar, 1901.  */
> > +  /* Number of days since 1st January, 1 (proleptic). */
> >    unsigned days;
> >    /* Seconds into current day.  */
> >    unsigned secs_in_day;
> > +  /* Tracks whether this is a leap year. */
> > +  bool is_bisextile;
> >
> >    /* Transform C divisions and modulos to mathematical ones */
> >    if (nix < 0)
> > @@ -92,27 +97,62 @@ grub_unixtime2datetime (grub_int64_t nix, struct
> grub_datetime *datetime)
> >      days_epoch =3D grub_divmod64 (nix, SECPERDAY, NULL);
> >
> >    secs_in_day =3D nix - days_epoch * SECPERDAY;
> > -  days =3D days_epoch + 69 * DAYSPERYEAR + 17;
> > +  /*
> > +   * 1970 is Unix Epoch. Adjust to a year 1 epoch:
> > +   *  Leap year logic:
> > +   *   - Years evenly divisible by 400 are leap years
> > +   *   - Otherwise, if divisible by 100 are not leap years
> > +   *   - Otherwise, if divisible by 4 are leap years
> > +   *  There are four 400-year periods (1600 years worth of days with
> leap days)
> > +   *  There are three 100-year periods worth of leap days (3*24)
> > +   *  There are 369 years in addition to the four 400 year periods
> > +   *  There are 17 leap days in 69 years (beyond the three 100 year
> periods)
> > +   */
> > +  days =3D days_epoch + 369 * DAYSPERYEAR + 17 + 24 * 3 + 4 *
> DAYSPER400YEARS;
> > +
> > +  datetime->year =3D 1 + 400 * (days / DAYSPER400YEARS);
> > +  days %=3D DAYSPER400YEARS;
> >
> > -  datetime->year =3D 1901 + 4 * (days / DAYSPER4YEARS);
> > +  /*
> > +   * On 31st December of bissextile (leap) years 365 days from the
> beginning
> > +   * of the year elapsed but year isn't finished yet - every 400 years
> > +   * 396 is 4 years less than 400 year leap cycle
> > +   * 96 is 1 day less than number of leap days in 400 years
> > +   */
> > +  if (days / DAYSPER100YEARS =3D=3D 4)
> > +    {
> > +      datetime->year +=3D 396;
> > +      days -=3D 396 * DAYSPERYEAR + 96;
> > +    }
> > +  else
> > +    {
> > +      datetime->year +=3D 100 * (days / DAYSPER100YEARS);
> > +      days %=3D DAYSPER100YEARS;
> > +    }
> > +
> > +  datetime->year +=3D 4 * (days / DAYSPER4YEARS);
> >    days %=3D DAYSPER4YEARS;
> > -  /* On 31st December of bissextile years 365 days from the beginning
> > -     of the year elapsed but year isn't finished yet */
> > +  /*
> > +   * On 31st December of bissextile (leap) years 365 days from the
> beginning
> > +   * of the year elapsed but year isn't finished yet - every 4 years
> > +   */
> >    if (days / DAYSPERYEAR =3D=3D 4)
> >      {
> >        datetime->year +=3D 3;
> > -      days -=3D 3*DAYSPERYEAR;
> > +      days -=3D 3 * DAYSPERYEAR;
> >      }
> >    else
> >      {
> >        datetime->year +=3D days / DAYSPERYEAR;
> >        days %=3D DAYSPERYEAR;
> >      }
> > -  for (i =3D 0; i < 12
> > -      && days >=3D (i=3D=3D1 && datetime->year % 4 =3D=3D 0
> > -                   ? 29 : months[i]); i++)
> > -    days -=3D (i=3D=3D1 && datetime->year % 4 =3D=3D 0
> > -                         ? 29 : months[i]);
> > +
> > +  is_bisextile =3D datetime->year % 4 =3D=3D 0
> > +                 && (datetime->year % 100 !=3D 0 || datetime->year % 4=
00
> =3D=3D 0);
>
> Even if it works it is not fully correct...
>
> is_bisextile =3D (datetime->year % 4 =3D=3D 0 &&
>                 (datetime->year % 100 !=3D 0 || datetime->year % 400 =3D=
=3D 0))
> ? true : false;
>
> > +  for (i =3D 0;
> > +       i < 12 && days >=3D ((i =3D=3D 1 && is_bisextile =3D=3D true) ?=
 29 :
> months[i]);
> > +       i++)
> > +    days -=3D ((i =3D=3D 1 && is_bisextile =3D=3D true) ? 29 : months[=
i]);
> >    datetime->month =3D i + 1;
> >    datetime->day =3D 1 + days;
> >    datetime->hour =3D (secs_in_day / SECPERHOUR);
> > diff --git a/include/grub/datetime.h b/include/grub/datetime.h
> > index bcec636f0..ff847e847 100644
> > --- a/include/grub/datetime.h
> > +++ b/include/grub/datetime.h
> > @@ -54,8 +54,9 @@ void grub_unixtime2datetime (grub_int64_t nix,
> >  static inline int
> >  grub_datetime2unixtime (const struct grub_datetime *datetime,
> grub_int64_t *nix)
> >  {
> > -  grub_int32_t ret;
> > +  grub_int64_t ret;
> >    int y4, ay;
> > +  bool is_bisextile;
> >    const grub_uint16_t monthssum[12]
> >      =3D { 0,
> >       31,
> > @@ -75,15 +76,11 @@ grub_datetime2unixtime (const struct grub_datetime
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
> > @@ -94,13 +91,27 @@ grub_datetime2unixtime (const struct grub_datetime
> *datetime, grub_int64_t *nix)
> >    ret +=3D y4 * SECPER4YEARS;
> >    ret +=3D ay * SECPERYEAR;
> >
> > +  /*
> > +   * Correct above calculation (which assumes every 4 years is a leap
> year)
> > +   * to remove those "false leap years" that are divisible by 100 but
> not 400.
> > +   * Since this logic starts with seconds since 1973, 15 is used
> because:
> > +   *  - (1973 - 1) / 100 =3D 19 (floor due to integer math)
> > +   *  - (1973 - 1) / 400 =3D 4 (floor due to integer math)
> > +   *  - 19 - 4 - 15 =3D 0 (we want to start with no "false leap years"=
 at
> time
> > +   *     zero of 1973)
> > +   */
> > +  ret -=3D ((datetime->year - 1) / 100 - (datetime->year - 1) / 400 - =
15)
> > +         * SECPERDAY;
> > +
> >    ret +=3D monthssum[datetime->month - 1] * SECPERDAY;
> > -  if (ay =3D=3D 3 && datetime->month >=3D 3)
> > +  is_bisextile =3D ay =3D=3D 3
> > +                 && (datetime->year % 100 !=3D 0 || datetime->year % 4=
00
> =3D=3D 0);
>
> Again...
>
> is_bisextile =3D (ay =3D=3D 3 && (datetime->year % 100 !=3D 0 || datetime=
->year %
> 400 =3D=3D 0)) ? true : false;
>
> > +  if (is_bisextile && datetime->month >=3D 3)
>
> is_bisextile =3D=3D true && ...
>
> >      ret +=3D SECPERDAY;
> >
> >    ret +=3D (datetime->day - 1) * SECPERDAY;
> >    if ((datetime->day > months[datetime->month - 1]
> > -       && (!ay || datetime->month !=3D 2 || datetime->day !=3D 29))
> > +       && !(is_bisextile && datetime->month =3D=3D 2 && datetime->day =
=3D=3D
> 29))
>
> is_bisextile =3D=3D true && ...
>
> ... and I would drop "is_" from variable name...
>
> Daniel
>

--0000000000007c81eb063d46523e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I will make the requested changes tonight in a v5.</div><=
div dir=3D"auto"><br></div><div dir=3D"auto">Just so I understand, is there=
 some coding standard for preferring ternary operators and comparing bools =
to true?</div><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks,</div><d=
iv dir=3D"auto">Andrew</div><div><br><div class=3D"gmail_quote gmail_quote_=
container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Aug 26, 2025 at 10=
:06=E2=80=AFAM Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com">=
daniel.kiper@oracle.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex">On Mon, Aug 25, 2025 at 10:17:37PM -0500, Andrew Hamilton wrote:<br>
&gt; Support dates outside of 1901..2038.<br>
&gt;<br>
&gt; Fixes: <a href=3D"https://savannah.gnu.org/bugs/?63894" rel=3D"norefer=
rer" target=3D"_blank">https://savannah.gnu.org/bugs/?63894</a><br>
&gt; Fixes: <a href=3D"https://savannah.gnu.org/bugs/?66301" rel=3D"norefer=
rer" target=3D"_blank">https://savannah.gnu.org/bugs/?66301</a><br>
&gt;<br>
&gt; Signed-off-by: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" target=3D"_blank">phcoder@gmail.com</a>&gt;<br>
&gt; Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.co=
m" target=3D"_blank">adhamilt@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/lib/datetime.c | 64 ++++++++++++++++++++++++++++++++--=
------<br>
&gt;=C2=A0 include/grub/datetime.h=C2=A0 | 27 ++++++++++++-----<br>
&gt;=C2=A0 2 files changed, 71 insertions(+), 20 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/lib/datetime.c b/grub-core/lib/datetime.c<br>
&gt; index 8f0922fb0..a0f84d989 100644<br>
&gt; --- a/grub-core/lib/datetime.c<br>
&gt; +++ b/grub-core/lib/datetime.c<br>
&gt; @@ -64,7 +64,10 @@ grub_get_weekday_name (struct grub_datetime *dateti=
me)<br>
&gt;=C2=A0 #define SECPERDAY (24*SECPERHOUR)<br>
&gt;=C2=A0 #define DAYSPERYEAR 365<br>
&gt;=C2=A0 #define DAYSPER4YEARS (4*DAYSPERYEAR+1)<br>
&gt; -<br>
&gt; +/* 24 leap years in 100 years */<br>
&gt; +#define DAYSPER100YEARS (100 * DAYSPERYEAR + 24)<br>
&gt; +/* 97 leap years in 400 years */<br>
&gt; +#define DAYSPER400YEARS (400 * DAYSPERYEAR + 97)<br>
&gt;<br>
&gt;=C2=A0 void<br>
&gt;=C2=A0 grub_unixtime2datetime (grub_int64_t nix, struct grub_datetime *=
datetime)<br>
&gt; @@ -76,10 +79,12 @@ grub_unixtime2datetime (grub_int64_t nix, struct g=
rub_datetime *datetime)<br>
&gt;=C2=A0 =C2=A0 /* Convenience: let&#39;s have 3 consecutive non-bissexti=
le years<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0at the beginning of the counting date. So co=
unt from 1901. */<br>
&gt;=C2=A0 =C2=A0 int days_epoch;<br>
&gt; -=C2=A0 /* Number of days since 1st Januar, 1901.=C2=A0 */<br>
&gt; +=C2=A0 /* Number of days since 1st January, 1 (proleptic). */<br>
&gt;=C2=A0 =C2=A0 unsigned days;<br>
&gt;=C2=A0 =C2=A0 /* Seconds into current day.=C2=A0 */<br>
&gt;=C2=A0 =C2=A0 unsigned secs_in_day;<br>
&gt; +=C2=A0 /* Tracks whether this is a leap year. */<br>
&gt; +=C2=A0 bool is_bisextile;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 /* Transform C divisions and modulos to mathematical ones=
 */<br>
&gt;=C2=A0 =C2=A0 if (nix &lt; 0)<br>
&gt; @@ -92,27 +97,62 @@ grub_unixtime2datetime (grub_int64_t nix, struct g=
rub_datetime *datetime)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 days_epoch =3D grub_divmod64 (nix, SECPERDAY, NULL=
);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 secs_in_day =3D nix - days_epoch * SECPERDAY;<br>
&gt; -=C2=A0 days =3D days_epoch + 69 * DAYSPERYEAR + 17;<br>
&gt; +=C2=A0 /*<br>
&gt; +=C2=A0 =C2=A0* 1970 is Unix Epoch. Adjust to a year 1 epoch:<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 Leap year logic:<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A0- Years evenly divisible by 400 are leap y=
ears<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A0- Otherwise, if divisible by 100 are not l=
eap years<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A0- Otherwise, if divisible by 4 are leap ye=
ars<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 There are four 400-year periods (1600 years wort=
h of days with leap days)<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 There are three 100-year periods worth of leap d=
ays (3*24)<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 There are 369 years in addition to the four 400 =
year periods<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 There are 17 leap days in 69 years (beyond the t=
hree 100 year periods)<br>
&gt; +=C2=A0 =C2=A0*/<br>
&gt; +=C2=A0 days =3D days_epoch + 369 * DAYSPERYEAR + 17 + 24 * 3 + 4 * DA=
YSPER400YEARS;<br>
&gt; +<br>
&gt; +=C2=A0 datetime-&gt;year =3D 1 + 400 * (days / DAYSPER400YEARS);<br>
&gt; +=C2=A0 days %=3D DAYSPER400YEARS;<br>
&gt;<br>
&gt; -=C2=A0 datetime-&gt;year =3D 1901 + 4 * (days / DAYSPER4YEARS);<br>
&gt; +=C2=A0 /*<br>
&gt; +=C2=A0 =C2=A0* On 31st December of bissextile (leap) years 365 days f=
rom the beginning<br>
&gt; +=C2=A0 =C2=A0* of the year elapsed but year isn&#39;t finished yet - =
every 400 years<br>
&gt; +=C2=A0 =C2=A0* 396 is 4 years less than 400 year leap cycle<br>
&gt; +=C2=A0 =C2=A0* 96 is 1 day less than number of leap days in 400 years=
<br>
&gt; +=C2=A0 =C2=A0*/<br>
&gt; +=C2=A0 if (days / DAYSPER100YEARS =3D=3D 4)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 datetime-&gt;year +=3D 396;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 days -=3D 396 * DAYSPERYEAR + 96;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 datetime-&gt;year +=3D 100 * (days / DAYSPER100Y=
EARS);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 days %=3D DAYSPER100YEARS;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 datetime-&gt;year +=3D 4 * (days / DAYSPER4YEARS);<br>
&gt;=C2=A0 =C2=A0 days %=3D DAYSPER4YEARS;<br>
&gt; -=C2=A0 /* On 31st December of bissextile years 365 days from the begi=
nning<br>
&gt; -=C2=A0 =C2=A0 =C2=A0of the year elapsed but year isn&#39;t finished y=
et */<br>
&gt; +=C2=A0 /*<br>
&gt; +=C2=A0 =C2=A0* On 31st December of bissextile (leap) years 365 days f=
rom the beginning<br>
&gt; +=C2=A0 =C2=A0* of the year elapsed but year isn&#39;t finished yet - =
every 4 years<br>
&gt; +=C2=A0 =C2=A0*/<br>
&gt;=C2=A0 =C2=A0 if (days / DAYSPERYEAR =3D=3D 4)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 datetime-&gt;year +=3D 3;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 days -=3D 3*DAYSPERYEAR;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 days -=3D 3 * DAYSPERYEAR;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 =C2=A0 else<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 datetime-&gt;year +=3D days / DAYSPERYEAR;<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 days %=3D DAYSPERYEAR;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; -=C2=A0 for (i =3D 0; i &lt; 12<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 &amp;&amp; days &gt;=3D (i=3D=3D1 &amp;&amp; dat=
etime-&gt;year % 4 =3D=3D 0<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
? 29 : months[i]); i++)<br>
&gt; -=C2=A0 =C2=A0 days -=3D (i=3D=3D1 &amp;&amp; datetime-&gt;year % 4 =
=3D=3D 0<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0? 29 : months[i]);<br>
&gt; +<br>
&gt; +=C2=A0 is_bisextile =3D datetime-&gt;year % 4 =3D=3D 0<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&a=
mp; (datetime-&gt;year % 100 !=3D 0 || datetime-&gt;year % 400 =3D=3D 0);<b=
r>
<br>
Even if it works it is not fully correct...<br>
<br>
is_bisextile =3D (datetime-&gt;year % 4 =3D=3D 0 &amp;&amp;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (datetime-&gt;year =
% 100 !=3D 0 || datetime-&gt;year % 400 =3D=3D 0)) ? true : false;<br>
<br>
&gt; +=C2=A0 for (i =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0i &lt; 12 &amp;&amp; days &gt;=3D ((i =3D=
=3D 1 &amp;&amp; is_bisextile =3D=3D true) ? 29 : months[i]);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0i++)<br>
&gt; +=C2=A0 =C2=A0 days -=3D ((i =3D=3D 1 &amp;&amp; is_bisextile =3D=3D t=
rue) ? 29 : months[i]);<br>
&gt;=C2=A0 =C2=A0 datetime-&gt;month =3D i + 1;<br>
&gt;=C2=A0 =C2=A0 datetime-&gt;day =3D 1 + days;<br>
&gt;=C2=A0 =C2=A0 datetime-&gt;hour =3D (secs_in_day / SECPERHOUR);<br>
&gt; diff --git a/include/grub/datetime.h b/include/grub/datetime.h<br>
&gt; index bcec636f0..ff847e847 100644<br>
&gt; --- a/include/grub/datetime.h<br>
&gt; +++ b/include/grub/datetime.h<br>
&gt; @@ -54,8 +54,9 @@ void grub_unixtime2datetime (grub_int64_t nix,<br>
&gt;=C2=A0 static inline int<br>
&gt;=C2=A0 grub_datetime2unixtime (const struct grub_datetime *datetime, gr=
ub_int64_t *nix)<br>
&gt;=C2=A0 {<br>
&gt; -=C2=A0 grub_int32_t ret;<br>
&gt; +=C2=A0 grub_int64_t ret;<br>
&gt;=C2=A0 =C2=A0 int y4, ay;<br>
&gt; +=C2=A0 bool is_bisextile;<br>
&gt;=C2=A0 =C2=A0 const grub_uint16_t monthssum[12]<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =3D { 0,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A031,<br>
&gt; @@ -75,15 +76,11 @@ grub_datetime2unixtime (const struct grub_datetime=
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
&gt; @@ -94,13 +91,27 @@ grub_datetime2unixtime (const struct grub_datetime=
 *datetime, grub_int64_t *nix)<br>
&gt;=C2=A0 =C2=A0 ret +=3D y4 * SECPER4YEARS;<br>
&gt;=C2=A0 =C2=A0 ret +=3D ay * SECPERYEAR;<br>
&gt;<br>
&gt; +=C2=A0 /*<br>
&gt; +=C2=A0 =C2=A0* Correct above calculation (which assumes every 4 years=
 is a leap year)<br>
&gt; +=C2=A0 =C2=A0* to remove those &quot;false leap years&quot; that are =
divisible by 100 but not 400.<br>
&gt; +=C2=A0 =C2=A0* Since this logic starts with seconds since 1973, 15 is=
 used because:<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 - (1973 - 1) / 100 =3D 19 (floor due to integer =
math)<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 - (1973 - 1) / 400 =3D 4 (floor due to integer m=
ath)<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 - 19 - 4 - 15 =3D 0 (we want to start with no &q=
uot;false leap years&quot; at time<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A0 =C2=A0zero of 1973)<br>
&gt; +=C2=A0 =C2=A0*/<br>
&gt; +=C2=A0 ret -=3D ((datetime-&gt;year - 1) / 100 - (datetime-&gt;year -=
 1) / 400 - 15)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* SECPERDAY;<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 ret +=3D monthssum[datetime-&gt;month - 1] * SECPERDAY;<b=
r>
&gt; -=C2=A0 if (ay =3D=3D 3 &amp;&amp; datetime-&gt;month &gt;=3D 3)<br>
&gt; +=C2=A0 is_bisextile =3D ay =3D=3D 3<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&a=
mp; (datetime-&gt;year % 100 !=3D 0 || datetime-&gt;year % 400 =3D=3D 0);<b=
r>
<br>
Again...<br>
<br>
is_bisextile =3D (ay =3D=3D 3 &amp;&amp; (datetime-&gt;year % 100 !=3D 0 ||=
 datetime-&gt;year % 400 =3D=3D 0)) ? true : false;<br>
<br>
&gt; +=C2=A0 if (is_bisextile &amp;&amp; datetime-&gt;month &gt;=3D 3)<br>
<br>
is_bisextile =3D=3D true &amp;&amp; ...<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 ret +=3D SECPERDAY;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 ret +=3D (datetime-&gt;day - 1) * SECPERDAY;<br>
&gt;=C2=A0 =C2=A0 if ((datetime-&gt;day &gt; months[datetime-&gt;month - 1]=
<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; (!ay || datetime-&gt;month !=3D=
 2 || datetime-&gt;day !=3D 29))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; !(is_bisextile &amp;&amp; datet=
ime-&gt;month =3D=3D 2 &amp;&amp; datetime-&gt;day =3D=3D 29))<br>
<br>
is_bisextile =3D=3D true &amp;&amp; ...<br>
<br>
... and I would drop &quot;is_&quot; from variable name...<br>
<br>
Daniel<br>
</blockquote></div></div>

--0000000000007c81eb063d46523e--


--===============4209367889758609628==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4209367889758609628==--


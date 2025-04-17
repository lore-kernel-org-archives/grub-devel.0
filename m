Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2AA82C369CA
	for <grub-devel@archiver.kernel.org>; Thu, 17 Apr 2025 21:32:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5WqH-0007mu-Rj; Thu, 17 Apr 2025 17:32:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1u5WqB-0007e8-6f
 for grub-devel@gnu.org; Thu, 17 Apr 2025 17:32:12 -0400
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1u5Wq8-0000c8-Iu
 for grub-devel@gnu.org; Thu, 17 Apr 2025 17:32:10 -0400
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-5e6194e9d2cso2447813a12.2
 for <grub-devel@gnu.org>; Thu, 17 Apr 2025 14:32:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744925524; x=1745530324; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=AkId1mllyttMVYadXmXMDTbnf98wco3fy+egS6y9Jdo=;
 b=TJhtpGnKDNWtJJ3/3LPG7r5uKFd+l5/5YaI9q7YZlc6rtC3XRPJuhYw0398e32O4QG
 NE5yfONpXAqFxviffuL+TYtDx3Qs7UnmS9puOnzy+J+9tHlcAEBJmypcR5u7H46EYYAE
 LOv4siTo30Foatq2gJgUXLqLYX73UHdIP9tJjDLTkqNIAGEXlqyLFIrooAO1retYbcKq
 z97PzuvnGFvw8Mxk7EeL6MVR8lRX2Q/h1hQcusO3XDJxgnkzNlskUKN4te73dfo9vvDq
 z1ARDcVVNW2Ya7K/Ufr2iCkt824mLi7L/WDIRHeoQ802x+LXTH0Src1rqr8z2ZRsN2Rt
 kAtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744925524; x=1745530324;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=AkId1mllyttMVYadXmXMDTbnf98wco3fy+egS6y9Jdo=;
 b=jbod/YpKjJkpnIBTLYNApZhAaFWr9QEQUmYEyXsBK2p5GmVeoAzNADoyMY9/VRyv8K
 FZYMY0BigoJcLcNH7jp7HOlCZ2P74ZuuXCLl2TpozTSln0aQv/nG000LSQWlhK03bQZv
 oZwnUu3cVTQNlUqlVELh/ivwmLB2Gh3I7Cg7ivxwwOA9rpPSvoNGYWklmRntREJJPy/+
 PR6jMnq2nv/2chJ2tqaZuYnRh3IZI74YHTKZIXZnsl8SwrEPy8bfFb0wjuE3lfcC+3mS
 usH5H9fGmEC33cRhmGPGmsugSY4US9bFAhIJ1hVPspMcu0JaXPfuy5DJKciLZ53FxBhb
 Y5xQ==
X-Gm-Message-State: AOJu0YyPRNFkOtQAete6ZwZe6HFQ3gyUffDi0uhsxTwPjL2E+Nx8STOB
 MCn15nmtwoLyxjpKExTrYWYGsyC7tdoh19y7mQj/fsfOMZXmY4rEVfetVVSEcnN9HTY6ol3uJhj
 EdSYAyNSViHHCE8VUZWdxhdgxgDRY2w==
X-Gm-Gg: ASbGnctyC/IVAwrr5oB0gQo1xHyBuk/4KnT+PPKz7IMYeKfRavq0Ds8Od6M2QXN8iif
 mQSKrfRWjFCCNG0s6UZwr+271GEr/p4RuNPmcmed+xSIggkOt+mlRgfIwQSMejQyoASuei+yJFT
 yqvr2K9xPtFRoQrAiSXD51w9qn
X-Google-Smtp-Source: AGHT+IEs7ET6j5yk2zFKOW2PMO8MhBDhqzMDbxWNF6IyhdZ7VGx/orna8kjWpoi7+gPF6LYbRMr2GFuhz93lI4OEYb8=
X-Received: by 2002:a17:907:3d0b:b0:abf:3cb2:1c04 with SMTP id
 a640c23a62f3a-acb74ad7331mr24641966b.9.1744925523376; Thu, 17 Apr 2025
 14:32:03 -0700 (PDT)
MIME-Version: 1.0
References: <20240817173023.3819-1-phcoder@gmail.com>
 <20240902161332.o752agqa6fryjswk@tomti.i.net-space.pl>
 <CA+04=DYWvx40WgXUOPh3FMcM41Sag7x7JOtaZMweO3-KLTEM2Q@mail.gmail.com>
 <CA+04=DbshHi758dX0UpKSxgG=9TgiPPg7PnMN4W5mujZi_C2EA@mail.gmail.com>
In-Reply-To: <CA+04=DbshHi758dX0UpKSxgG=9TgiPPg7PnMN4W5mujZi_C2EA@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 17 Apr 2025 16:31:51 -0500
X-Gm-Features: ATxdqUF5VFsdDYCq8vVBMIbi8ZHddpVeWxn0rlFUbnD4MopjGL_5hH3vK6ObFK8
Message-ID: <CA+04=Da9XduqQByedS3OeRvzbv+aqm3reeHkQ6qDsnaYe4pGYQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] datetime: Support dates outside of 1901..2038 range
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::52f;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x52f.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_XBL=0.375,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============3344239889913178763=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3344239889913178763==
Content-Type: multipart/alternative; boundary="000000000000fb040806330021a7"

--000000000000fb040806330021a7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Vladimir,

I can make an attempt at addressing Daniel's comments if that's okay - any
objections?

Thanks,
Andrew

On Thu, Dec 19, 2024 at 11:34=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.co=
m> wrote:

> Just checking on this again. I know people are busy so understand.
>
> Thanks,
> Andrew
>
> On Sat, Oct 26, 2024 at 10:00=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.=
com>
> wrote:
>
>> Just checking if this was still on the radar, seems mostly comment and
>> type changes so maybe a relatively minor update?
>>
>> If any help is needed to make the adjustments let me know and I can help=
.
>>
>> Thanks,
>> Andrew
>>
>> On Mon, Sep 2, 2024 at 11:14=E2=80=AFAM Daniel Kiper <dkiper@net-space.p=
l> wrote:
>>
>>> On Sat, Aug 17, 2024 at 08:30:22PM +0300, Vladimir Serbinenko wrote:
>>> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
>>> > ---
>>> >  grub-core/lib/datetime.c | 31 ++++++++++++++++++++++++-------
>>> >  include/grub/datetime.h  | 15 +++++++--------
>>> >  2 files changed, 31 insertions(+), 15 deletions(-)
>>> >
>>> > diff --git a/grub-core/lib/datetime.c b/grub-core/lib/datetime.c
>>> > index 9120128ca..e4bdc5c4f 100644
>>> > --- a/grub-core/lib/datetime.c
>>> > +++ b/grub-core/lib/datetime.c
>>> > @@ -59,6 +59,8 @@ grub_get_weekday_name (struct grub_datetime
>>> *datetime)
>>> >  #define SECPERDAY (24*SECPERHOUR)
>>> >  #define DAYSPERYEAR 365
>>> >  #define DAYSPER4YEARS (4*DAYSPERYEAR+1)
>>> > +#define DAYSPER100YEARS (100*DAYSPERYEAR+24)
>>> > +#define DAYSPER400YEARS (400*DAYSPERYEAR+97)
>>> >
>>> >
>>> >  void
>>> > @@ -71,7 +73,7 @@ grub_unixtime2datetime (grub_int64_t nix, struct
>>> grub_datetime *datetime)
>>> >    /* Convenience: let's have 3 consecutive non-bissextile years
>>> >       at the beginning of the counting date. So count from 1901. */
>>> >    int days_epoch;
>>> > -  /* Number of days since 1st Januar, 1901.  */
>>> > +  /* Number of days since 1st January, 1 (proleptic).  */
>>> >    unsigned days;
>>> >    /* Seconds into current day.  */
>>> >    unsigned secs_in_day;
>>> > @@ -87,9 +89,25 @@ grub_unixtime2datetime (grub_int64_t nix, struct
>>> grub_datetime *datetime)
>>> >      days_epoch =3D grub_divmod64 (nix, SECPERDAY, NULL);
>>> >
>>> >    secs_in_day =3D nix - days_epoch * SECPERDAY;
>>> > -  days =3D days_epoch + 69 * DAYSPERYEAR + 17;
>>> > +  days =3D days_epoch + 369 * DAYSPERYEAR + 17 + 24 * 3 + 4 *
>>> DAYSPER400YEARS;
>>>
>>> I can imagine how this math was build but I would prefer if you add
>>> a comment where these numbers come from...
>>>
>>> > -  datetime->year =3D 1901 + 4 * (days / DAYSPER4YEARS);
>>> > +  datetime->year =3D 1 + 400 * (days / DAYSPER400YEARS);
>>> > +  days %=3D DAYSPER400YEARS;
>>> > +
>>> > +  /* On 31st December of bissextile years 365 days from the beginnin=
g
>>> > +     of the year elapsed but year isn't finished yet */
>>>
>>> I think the comment is not precise. It happens once per 400 years.
>>> Right? I think it should be clarified.
>>>
>>> > +  if (days / DAYSPER100YEARS =3D=3D 4)
>>> > +    {
>>> > +      datetime->year +=3D 396;
>>> > +      days -=3D 396*DAYSPERYEAR + 96;
>>>
>>> Where do these numbers come from? The math begs for comment.
>>>
>>> > +    }
>>> > +  else
>>> > +    {
>>> > +      datetime->year +=3D 100 * (days / DAYSPER100YEARS);
>>> > +      days %=3D DAYSPER100YEARS;
>>>
>>> Ditto.
>>>
>>> > +    }
>>> > +
>>> > +  datetime->year +=3D 4 * (days / DAYSPER4YEARS);
>>> >    days %=3D DAYSPER4YEARS;
>>> >    /* On 31st December of bissextile years 365 days from the beginnin=
g
>>> >       of the year elapsed but year isn't finished yet */
>>> > @@ -103,11 +121,10 @@ grub_unixtime2datetime (grub_int64_t nix, struc=
t
>>> grub_datetime *datetime)
>>> >        datetime->year +=3D days / DAYSPERYEAR;
>>> >        days %=3D DAYSPERYEAR;
>>> >      }
>>> > +  int isbisextile =3D datetime->year % 4 =3D=3D 0 && (datetime->year=
 % 100
>>> !=3D 0 || datetime->year % 400 =3D=3D 0);
>>>
>>> Could you use bool instead? And define variable at the beginning of
>>> function?
>>>
>>> >    for (i =3D 0; i < 12
>>> > -      && days >=3D (i=3D=3D1 && datetime->year % 4 =3D=3D 0
>>> > -                   ? 29 : months[i]); i++)
>>> > -    days -=3D (i=3D=3D1 && datetime->year % 4 =3D=3D 0
>>> > -                         ? 29 : months[i]);
>>> > +      && days >=3D (i=3D=3D1 && isbisextile ? 29 : months[i]); i++)
>>> > +    days -=3D (i=3D=3D1 && isbisextile ? 29 : months[i]);
>>> >    datetime->month =3D i + 1;
>>> >    datetime->day =3D 1 + days;
>>> >    datetime->hour =3D (secs_in_day / SECPERHOUR);
>>> > diff --git a/include/grub/datetime.h b/include/grub/datetime.h
>>> > index bcec636f0..9289b0d00 100644
>>> > --- a/include/grub/datetime.h
>>> > +++ b/include/grub/datetime.h
>>> > @@ -54,7 +54,7 @@ void grub_unixtime2datetime (grub_int64_t nix,
>>> >  static inline int
>>> >  grub_datetime2unixtime (const struct grub_datetime *datetime,
>>> grub_int64_t *nix)
>>> >  {
>>> > -  grub_int32_t ret;
>>> > +  grub_int64_t ret;
>>> >    int y4, ay;
>>> >    const grub_uint16_t monthssum[12]
>>> >      =3D { 0,
>>> > @@ -75,15 +75,11 @@ grub_datetime2unixtime (const struct grub_datetim=
e
>>> *datetime, grub_int64_t *nix)
>>> >    const int SECPERHOUR =3D 60 * SECPERMIN;
>>> >    const int SECPERDAY =3D 24 * SECPERHOUR;
>>> >    const int SECPERYEAR =3D 365 * SECPERDAY;
>>> > -  const int SECPER4YEARS =3D 4 * SECPERYEAR + SECPERDAY;
>>> > +  const grub_int64_t SECPER4YEARS =3D 4 * SECPERYEAR + SECPERDAY;
>>> >
>>> > -  if (datetime->year > 2038 || datetime->year < 1901)
>>> > -    return 0;
>>> >    if (datetime->month > 12 || datetime->month < 1)
>>> >      return 0;
>>> >
>>> > -  /* In the period of validity of unixtime all years divisible by 4
>>> > -     are bissextile*/
>>> >    /* Convenience: let's have 3 consecutive non-bissextile years
>>> >       at the beginning of the epoch. So count from 1973 instead of
>>> 1970 */
>>> >    ret =3D 3 * SECPERYEAR + SECPERDAY;
>>> > @@ -94,13 +90,16 @@ grub_datetime2unixtime (const struct grub_datetim=
e
>>> *datetime, grub_int64_t *nix)
>>> >    ret +=3D y4 * SECPER4YEARS;
>>> >    ret +=3D ay * SECPERYEAR;
>>> >
>>> > +  ret -=3D ((datetime->year - 1) / 100 - (datetime->year - 1) / 400 =
-
>>> 15) * SECPERDAY;
>>>
>>> Again, please comment this math...
>>>
>>> >    ret +=3D monthssum[datetime->month - 1] * SECPERDAY;
>>> > -  if (ay =3D=3D 3 && datetime->month >=3D 3)
>>> > +  int isbisextile =3D ay =3D=3D 3 && (datetime->year % 100 !=3D 0 ||
>>> datetime->year % 400 =3D=3D 0);
>>>
>>> Ditto.
>>>
>>> And could you use bool instead of int?
>>>
>>> > +  if (isbisextile && datetime->month >=3D 3)
>>> >      ret +=3D SECPERDAY;
>>> >
>>> >    ret +=3D (datetime->day - 1) * SECPERDAY;
>>> >    if ((datetime->day > months[datetime->month - 1]
>>> > -       && (!ay || datetime->month !=3D 2 || datetime->day !=3D 29))
>>> > +       && !(isbisextile && datetime->month =3D=3D 2 && datetime->day=
 =3D=3D
>>> 29))
>>>
>>> It would be nice to add a comment here too.
>>>
>>> Daniel
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>

--000000000000fb040806330021a7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Vladimir,<br><div><br></div><div>I can make an attempt =
at addressing Daniel&#39;s comments if that&#39;s okay - any objections?</d=
iv><div><br></div><div>Thanks,</div><div>Andrew</div></div><br><div class=
=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr=
">On Thu, Dec 19, 2024 at 11:34=E2=80=AFAM Andrew Hamilton &lt;<a href=3D"m=
ailto:adhamilt@gmail.com">adhamilt@gmail.com</a>&gt; wrote:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto">Just checking=
 on this again. I know people are busy so understand.</div><div dir=3D"auto=
"><br></div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew</div><d=
iv><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On =
Sat, Oct 26, 2024 at 10:00=E2=80=AFAM Andrew Hamilton &lt;<a href=3D"mailto=
:adhamilt@gmail.com" target=3D"_blank">adhamilt@gmail.com</a>&gt; wrote:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;=
border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto">=
Just checking if this was still on the radar, seems mostly comment and type=
 changes so maybe a relatively minor update?</div><div dir=3D"auto"><br></d=
iv><div dir=3D"auto">If any help is needed to make the adjustments let me k=
now and I can help.</div><div dir=3D"auto"><br></div><div dir=3D"auto">Than=
ks,</div><div dir=3D"auto">Andrew</div><div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Mon, Sep 2, 2024 at 11:14=E2=80=AF=
AM Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl" target=3D"_blank=
">dkiper@net-space.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,20=
4);padding-left:1ex">On Sat, Aug 17, 2024 at 08:30:22PM +0300, Vladimir Ser=
binenko wrote:<br>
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
</blockquote></div></div>
</blockquote></div>

--000000000000fb040806330021a7--


--===============3344239889913178763==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3344239889913178763==--


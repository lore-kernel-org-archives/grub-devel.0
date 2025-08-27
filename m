Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 32F33CA0EFF
	for <grub-devel@archiver.kernel.org>; Wed, 27 Aug 2025 14:25:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1urH4m-0004Zv-5q; Wed, 27 Aug 2025 10:24:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1urH4j-0004Uz-FG
 for grub-devel@gnu.org; Wed, 27 Aug 2025 10:24:33 -0400
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1urH4g-0006dj-VN
 for grub-devel@gnu.org; Wed, 27 Aug 2025 10:24:33 -0400
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-61c68525abbso6520874a12.3
 for <grub-devel@gnu.org>; Wed, 27 Aug 2025 07:24:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756304667; x=1756909467; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=5ZJZ3x7Bu54fIuaKM9x5/xRSwx7flS5lTg3ixGg6OOo=;
 b=DhTMvX0mD+DWJ6AjByR92U9FCj1hBltjfl+1XOTfrPGfmvzuwkn8zNFnabQmOIMKTF
 X55i60VHJMJK5on6H+pQ0Os2OLDGV8sQCAqjdG0/WJmaeyCJiHcCB/Tbh7URLzcxSBL7
 c9X/lv/20UGbUpfyz8qh71IqaHhbDlIHTRQDB2sosSE9Iw/qjF5MnhHm5G+60IC9uwKR
 qq1GvU+DZidA65rtbBAF5xnX9n30CoJUT+WaUHbpfFQqh+8VvoYmeKSY9hQW2NtUA0Oh
 Yvn2cWTSqNCGejdwEz+fVw7ZsEsIslTimeXbmcKERrKPz5wXzRDYXajGFbBbrF0uGdvo
 9E8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756304667; x=1756909467;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=5ZJZ3x7Bu54fIuaKM9x5/xRSwx7flS5lTg3ixGg6OOo=;
 b=IS/j6ZiwpDtxnNSm6GQLhenRMs/X3WaSI2JwsOVg5tUzJ1bziQNwDbOF+RG0KeTUmG
 cimObRCmDWes/62W7smhv6rYnT5fXDDHrWz8pF4P0CfOXAGmhaqQsjAt2UDO157EH3jU
 0Ij/mhzTRucmQ3BfQkI7rVx7+HVQwEOumvBDjWpuhzUH/umnGarr1arbb8lt1bD2OzmT
 roUuiWZ9kPbruQUl0S70dcPf/6MnP9UfBImFdjthmd+wTferX7BKggUKZEP5eoPjhp9A
 /+ItLu0G+yWsMt2Kdq6mzmaptNELBU9jwhncgNJEGNrG+GnMlhIM12CJjuWR+2iLHg/1
 78WQ==
X-Gm-Message-State: AOJu0Yxw4QKzJSj/5m+2zgU57bioLqZJipnq6BCHArQJy2tLwcI2Ur+t
 CC5Iwxhvww3XVdlFpSwBgGPisWFSJS+WD8N32tJ4em65qfI0+yOuvr3Btheo9hQiy3gpDTz6+O3
 Z6+ItF/YEN+56edILaO8V58qh79FWy0w=
X-Gm-Gg: ASbGncsE4v7NA4tKPFBAlYZhOVugG1yvH2ByfYMgtVrPMGae8gR1ZzU8oD0CVxubLB3
 hO4IpecWnDM0ubhXel4E6dtqARnsBAz7A8hSkweM/6SGpp0x1HCEs0CWPS0/nFz3ds1FPZmesUF
 gYrRE8C/emRssqm3whzq5sH4hxCDgssIlcbAALhyMqopeh0X1wZ6toMJXwwXvf+3SqDbOTlepBM
 rjrhk8=
X-Google-Smtp-Source: AGHT+IEgPVXKInRisg1vFo6Lte3df3ixM5CjlsV041/3XnbPZIYtHd7DA/gbyir6qeL5xxpdWrWKhhEbPG2J6+l5hHw=
X-Received: by 2002:a17:907:720c:b0:ae3:bb0a:1cc6 with SMTP id
 a640c23a62f3a-afe294b471dmr1952321166b.16.1756304666388; Wed, 27 Aug 2025
 07:24:26 -0700 (PDT)
MIME-Version: 1.0
References: <20250827021110.39065-1-adhamilt@gmail.com>
 <20250827021110.39065-2-adhamilt@gmail.com>
 <aK8MGSNV04a5X1RK@tomti.i.net-space.pl>
In-Reply-To: <aK8MGSNV04a5X1RK@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Wed, 27 Aug 2025 09:24:13 -0500
X-Gm-Features: Ac12FXw9izDc6EwN9t11GBZi-Ph2Osx7kmkehnfTDK7nGBYOB3sqnpaDyUsnMUM
Message-ID: <CA+04=Da-uPktSYGJ0Q2a-3WPnkxJ0imywowoeJzrQP+JOD6OTA@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] datetime: Support dates outside of 1901..2038 range
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, masayuki.moriyama@miraclelinux.com, 
 andrea.biardi@viavisolutions.com, phcoder@gmail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::535;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x535.google.com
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
Content-Type: multipart/mixed; boundary="===============5959506591484210471=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5959506591484210471==
Content-Type: multipart/alternative; boundary="000000000000c1f02b063d598be8"

--000000000000c1f02b063d598be8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Will do, I=E2=80=99ll send out a v6 this evening, thank you!

Andrew

On Wed, Aug 27, 2025 at 8:46=E2=80=AFAM Daniel Kiper <daniel.kiper@oracle.c=
om>
wrote:

> On Tue, Aug 26, 2025 at 09:11:09PM -0500, Andrew Hamilton wrote:
> > Support dates outside of 1901..2038.
> >
> > Fixes: https://savannah.gnu.org/bugs/?63894
> > Fixes: https://savannah.gnu.org/bugs/?66301
> >
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
> > Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> > ---
> >  grub-core/lib/datetime.c | 65 ++++++++++++++++++++++++++++++++--------
> >  include/grub/datetime.h  | 28 ++++++++++++-----
> >  2 files changed, 73 insertions(+), 20 deletions(-)
> >
> > diff --git a/grub-core/lib/datetime.c b/grub-core/lib/datetime.c
> > index 8f0922fb0..eb9a8d9c9 100644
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
> > +  bool bisextile;
> >
> >    /* Transform C divisions and modulos to mathematical ones */
> >    if (nix < 0)
> > @@ -92,27 +97,63 @@ grub_unixtime2datetime (grub_int64_t nix, struct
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
>
> Please move this line one line below...
>
> > +   *  There are 369 years in addition to the four 400 year periods
> > +   *  There are 17 leap days in 69 years (beyond the three 100 year
> periods)
> > +   */
> > +  days =3D days_epoch + 369 * DAYSPERYEAR + 17 + 24 * 3 + 4 *
> DAYSPER400YEARS;
>
> days =3D 4 * DAYSPER400YEARS + 369 * DAYSPERYEAR + 3 * 24 + 17 + days_epo=
ch;
>
> Then it is more readable...
>
> If you fix all these minor issues you can add my RB...
>
> Daniel
>

--000000000000c1f02b063d598be8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Will do, I=E2=80=99ll send out a v6 this evening, thank y=
ou!</div><div dir=3D"auto"><br></div><div dir=3D"auto">Andrew</div><div><br=
><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D=
"gmail_attr">On Wed, Aug 27, 2025 at 8:46=E2=80=AFAM Daniel Kiper &lt;<a hr=
ef=3D"mailto:daniel.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote=
:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex">On Tue, Aug 26, 2025 at 09:11:09P=
M -0500, Andrew Hamilton wrote:<br>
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
&gt;=C2=A0 grub-core/lib/datetime.c | 65 ++++++++++++++++++++++++++++++++--=
------<br>
&gt;=C2=A0 include/grub/datetime.h=C2=A0 | 28 ++++++++++++-----<br>
&gt;=C2=A0 2 files changed, 73 insertions(+), 20 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/lib/datetime.c b/grub-core/lib/datetime.c<br>
&gt; index 8f0922fb0..eb9a8d9c9 100644<br>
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
&gt; +=C2=A0 bool bisextile;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 /* Transform C divisions and modulos to mathematical ones=
 */<br>
&gt;=C2=A0 =C2=A0 if (nix &lt; 0)<br>
&gt; @@ -92,27 +97,63 @@ grub_unixtime2datetime (grub_int64_t nix, struct g=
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
<br>
Please move this line one line below...<br>
<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 There are 369 years in addition to the four 400 =
year periods<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 There are 17 leap days in 69 years (beyond the t=
hree 100 year periods)<br>
&gt; +=C2=A0 =C2=A0*/<br>
&gt; +=C2=A0 days =3D days_epoch + 369 * DAYSPERYEAR + 17 + 24 * 3 + 4 * DA=
YSPER400YEARS;<br>
<br>
days =3D 4 * DAYSPER400YEARS + 369 * DAYSPERYEAR + 3 * 24 + 17 + days_epoch=
;<br>
<br>
Then it is more readable...<br>
<br>
If you fix all these minor issues you can add my RB...<br>
<br>
Daniel<br>
</blockquote></div></div>

--000000000000c1f02b063d598be8--


--===============5959506591484210471==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5959506591484210471==--


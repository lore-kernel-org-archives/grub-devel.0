Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5081ECA0FED
	for <grub-devel@archiver.kernel.org>; Wed, 27 Aug 2025 14:25:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1urH4y-00053C-Df; Wed, 27 Aug 2025 10:24:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1urH4w-00051T-0q
 for grub-devel@gnu.org; Wed, 27 Aug 2025 10:24:46 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1urH4r-0006fO-TI
 for grub-devel@gnu.org; Wed, 27 Aug 2025 10:24:45 -0400
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-afcb7ae6ed0so917379566b.3
 for <grub-devel@gnu.org>; Wed, 27 Aug 2025 07:24:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756304679; x=1756909479; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=tgwcbmiKkHMLSPRlOwmKspfu+HppZue5LHQASzA2U04=;
 b=gFtl1X7XgH+E8kciNwq5JCcGxN1e5l7+TrXBPEPL8cN2YZu1OzVBi61YAzMp6320tD
 cN/pG4HrCY0umLTs4eT1lYnEsQ1Bsf6LE3lc4gPNkZfrhnjnmALavpcFWViTPSQbEY8F
 6uvc0l6H6xsfRsE+owSQiJNL2b4dWjVCUkfAb8deb5515odiGaOGllsNqWG9O3iG+UUj
 P58tlQoUUrjlSNmi7drVnGRs26TZr5w0LxuEex6O5rIhIFyvSeiuU4TlyfO83ykvMQUM
 0pQzwwRiJz8DoN/ayLTqOWMqks2/sacHRXUKZj2p8xb7OA4hRkhj4/pCw/qJY8jW6inm
 9VCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756304679; x=1756909479;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=tgwcbmiKkHMLSPRlOwmKspfu+HppZue5LHQASzA2U04=;
 b=Manl5UlZ5TK9vXnjfuqPtVsOLfRiUtKzNYrqZPSdDBdgdiQjVUHGJzTiBPiZsgaBXB
 BmyCDpwkWxGVM3agxdEnDQ+4cWw+xWhqwBFLgWklH97dt76kzKpXauLHdDSS63VfeJpC
 8L72mtwOeywCaZVPlpmKY9ETXeQNcUchfy7O/4+jWr0gWSsc52mgQp+0tXGR4eKQqZ1/
 DmgnhSKdv4F0aQpi2F0ibW1ufLQjUJgYKuPAneIPBXXz/U6v5y4EgpIN6KVUvJEy3LjL
 dXv6ALTRE1JN2K6FcaR966Y1yBVJ/JKIpaEfcBz6Bqfr4jfWmrxHvYBk0Tnd9YKm/r5y
 yciw==
X-Gm-Message-State: AOJu0YziIdH6GMlIiCVkcI1rxk5F9OUnJ+NakcgjCA2Mb/EWo7UMC4Bo
 XSjNE9sea3LYAPqIZq0fDt9+1ZU4LO3ZC2jcEgcqTfB72HJxSWcNGE7/anJoyEQXIBjDDOg3PL1
 5ZBeWC4UgFtwIH/DXFRagf83Cs785y3V8w5T4
X-Gm-Gg: ASbGncujnO8GehpSSomLPFLqgZRtKefxLq2X9k5PehIKSAdgMBQ11qdfSGl2oBLQ5GL
 wF2iLFMmw8MhWS3QQ6KA9Rb36wj8i5bDotQyUfYAz9Q00MHwPOMAp9XCBfojYebbd1cCE70/94y
 E45NRgc9GFqsAoLwFhvsjXE6ko1GXcI110bI8ys7k5Pd3oxtjVkVKG7SpVDpZRXWWVH8D1pADJl
 6ixy2I=
X-Google-Smtp-Source: AGHT+IEpfG6anuAhXM/F4hG+b7XjV9nV5btGB+e+BglZJX5sGQ1d1vaeFXbgCqdfndbqsoxRUnyXEqC/Ge7m/E1B6WA=
X-Received: by 2002:a17:906:e0c9:b0:afe:8d39:41e4 with SMTP id
 a640c23a62f3a-afe8d3945d2mr674541966b.21.1756304679262; Wed, 27 Aug 2025
 07:24:39 -0700 (PDT)
MIME-Version: 1.0
References: <20250827021110.39065-1-adhamilt@gmail.com>
 <20250827021110.39065-3-adhamilt@gmail.com>
 <aK8NabDnZjqX4KRg@tomti.i.net-space.pl>
In-Reply-To: <aK8NabDnZjqX4KRg@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Wed, 27 Aug 2025 09:24:26 -0500
X-Gm-Features: Ac12FXzaC5--oBQ7HIETcozYgpLd5TjZIbPbtMNZ5ttYEqoySQUZVwsyIRH1iZc
Message-ID: <CA+04=Da4tPwk2MwdKzd+PYycA4V_rOYh9p7eowC4w8=9pb3Zgw@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] date_unit_test: test dates outside of 32-bit unix
 range
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, masayuki.moriyama@miraclelinux.com, 
 andrea.biardi@viavisolutions.com, phcoder@gmail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x631.google.com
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
Content-Type: multipart/mixed; boundary="===============8985516701978357881=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8985516701978357881==
Content-Type: multipart/alternative; boundary="000000000000865f29063d598c38"

--000000000000865f29063d598c38
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Will do, I=E2=80=99ll send out a v6 this evening, thank you!

Andrew


On Wed, Aug 27, 2025 at 8:51=E2=80=AFAM Daniel Kiper <daniel.kiper@oracle.c=
om>
wrote:

> On Tue, Aug 26, 2025 at 09:11:10PM -0500, Andrew Hamilton wrote:
> > Add tests outside the date range possible with 32-bit time
> > calculation. Also add a few more nominal date/time test values
> > to the 32-bit "tests" array. Add min / max tests for years 0001
> > and 9999.
> >
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
> > Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> > ---
> >  tests/date_unit_test.c | 75 +++++++++++++++++++++++++++++++++++++-----
> >  1 file changed, 66 insertions(+), 9 deletions(-)
> >
> > diff --git a/tests/date_unit_test.c b/tests/date_unit_test.c
> > index 99774f199..d3bf5a712 100644
> > --- a/tests/date_unit_test.c
> > +++ b/tests/date_unit_test.c
> > @@ -25,12 +25,13 @@
> >  #include <grub/test.h>
> >
> >  static void
> > -date_test (grub_int32_t v)
> > +date_test (grub_int64_t v)
> >  {
> >    struct grub_datetime dt;
> >    time_t t =3D v;
> >    struct tm *g;
> >    int w;
> > +  grub_int64_t back =3D 0;
> >
> >    g =3D gmtime (&t);
> >
> > @@ -38,28 +39,56 @@ date_test (grub_int32_t v)
> >
> >    w =3D grub_get_weekday (&dt);
> >
> > -  grub_test_assert (g->tm_sec =3D=3D dt.second, "time %d bad second: %=
d vs
> %d", v,
> > +  grub_datetime2unixtime (&dt, &back);
> > +
> > +  grub_test_assert (g->tm_sec =3D=3D dt.second, "time %lld bad second:=
 %d
> vs %d", (long long) v,
> >                   g->tm_sec, dt.second);
> > -  grub_test_assert (g->tm_min =3D=3D dt.minute, "time %d bad minute: %=
d vs
> %d", v,
> > +  grub_test_assert (g->tm_min =3D=3D dt.minute, "time %lld bad minute:=
 %d
> vs %d", (long long) v,
> >                   g->tm_min, dt.minute);
> > -  grub_test_assert (g->tm_hour =3D=3D dt.hour, "time %d bad hour: %d v=
s
> %d", v,
> > +  grub_test_assert (g->tm_hour =3D=3D dt.hour, "time %lld bad hour: %d=
 vs
> %d", (long long) v,
> >                   g->tm_hour, dt.hour);
> > -  grub_test_assert (g->tm_mday =3D=3D dt.day, "time %d bad day: %d vs =
%d",
> v,
> > +  grub_test_assert (g->tm_mday =3D=3D dt.day, "time %lld bad day: %d v=
s
> %d", (long long) v,
> >                   g->tm_mday, dt.day);
> > -  grub_test_assert (g->tm_mon + 1 =3D=3D dt.month, "time %d bad month:=
 %d
> vs %d", v,
> > +  grub_test_assert (g->tm_mon + 1 =3D=3D dt.month, "time %lld bad mont=
h: %d
> vs %d",(long long) v,
> >                   g->tm_mon + 1, dt.month);
> >    grub_test_assert (g->tm_year + 1900 =3D=3D dt.year,
> > -                 "time %d bad year: %d vs %d", v,
> > +                   "time %lld bad year: %d vs %d", (long long) v,
> >                   g->tm_year + 1900, dt.year);
> > -  grub_test_assert (g->tm_wday =3D=3D w, "time %d bad week day: %d vs =
%d",
> v,
> > +  grub_test_assert (g->tm_wday =3D=3D w, "time %lld bad week day: %d v=
s
> %d", (long long) v,
> >                   g->tm_wday, w);
> > +  grub_test_assert (back =3D=3D v, "time %lld bad back transform: %lld=
",
> (long long) v,
> > +                   (long long) back);
> >  }
> >
> >  static void
> >  date_test_iter (void)
> >  {
> > -  grub_int32_t tests[] =3D { -1, 0, +1, -2133156255, GRUB_INT32_MIN,
> > +  /*
> > +   * Test several interesting UNIX timestamps in 32-bit time:
> > +   *   1.             -1: 1969-12-31 23:59:59 - Just before EPOCH
> > +   *   2.              0: 1970-01-01 00:00:00 - EPOCH
> > +   *   3.             +1: 1970-01-01 00:00:01 - Just after EPOCH
> > +   *   4.      978224552: 2000-12-31 01:02:32 - Leap year, prior to Fe=
b
>
> s/prior/after/?
>
> > +   *   5.    -2133156255: 1902-05-28 16:35:45 - Nominal value
> > +   *   6.    -2110094321: 1903-02-19 14:41:19 - Nominal value
> > +   *   7. GRUB_INT32_MIN: 1901-12-13 20:45:52 - 32-bit Min value
> > +   *   8. GRUB_INT32_MAX: 2038-01-19 03:14:07 - 32-bit Max value
> > +   */
> > +  grub_int32_t tests[] =3D { -1, 0, +1, 978224552, -2133156255,
> -2110094321, GRUB_INT32_MIN,
> >                          GRUB_INT32_MAX };
>
> Otherwise LGTM...
>
> When you fix the issue above you can add my RB...
>
> Daniel
>

--000000000000865f29063d598c38
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><div><div dir=3D"auto" style=3D"color:rgb(0,0,0);font-family:&#39;-app=
le-system&#39;,sans-serif;font-size:16px;font-style:normal;font-weight:400;=
letter-spacing:normal;text-indent:0px;text-transform:none;white-space:norma=
l;word-spacing:0px;text-decoration:none">Will do, I=E2=80=99ll send out a v=
6 this evening, thank you!</div><div dir=3D"auto" style=3D"color:rgb(0,0,0)=
;font-family:&#39;-apple-system&#39;,sans-serif;font-size:16px;font-style:n=
ormal;font-weight:400;letter-spacing:normal;text-indent:0px;text-transform:=
none;white-space:normal;word-spacing:0px;text-decoration:none"><br></div><d=
iv dir=3D"auto" style=3D"color:rgb(0,0,0);font-family:&#39;-apple-system&#3=
9;,sans-serif;font-size:16px;font-style:normal;font-weight:400;letter-spaci=
ng:normal;text-indent:0px;text-transform:none;white-space:normal;word-spaci=
ng:0px;text-decoration:none">Andrew</div></div><br></div><div><br><div clas=
s=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_att=
r">On Wed, Aug 27, 2025 at 8:51=E2=80=AFAM Daniel Kiper &lt;<a href=3D"mail=
to:daniel.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">On Tue, Aug 26, 2025 at 09:11:10PM -0500, A=
ndrew Hamilton wrote:<br>
&gt; Add tests outside the date range possible with 32-bit time<br>
&gt; calculation. Also add a few more nominal date/time test values<br>
&gt; to the 32-bit &quot;tests&quot; array. Add min / max tests for years 0=
001<br>
&gt; and 9999.<br>
&gt;<br>
&gt; Signed-off-by: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" target=3D"_blank">phcoder@gmail.com</a>&gt;<br>
&gt; Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.co=
m" target=3D"_blank">adhamilt@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 tests/date_unit_test.c | 75 ++++++++++++++++++++++++++++++++++++=
+-----<br>
&gt;=C2=A0 1 file changed, 66 insertions(+), 9 deletions(-)<br>
&gt;<br>
&gt; diff --git a/tests/date_unit_test.c b/tests/date_unit_test.c<br>
&gt; index 99774f199..d3bf5a712 100644<br>
&gt; --- a/tests/date_unit_test.c<br>
&gt; +++ b/tests/date_unit_test.c<br>
&gt; @@ -25,12 +25,13 @@<br>
&gt;=C2=A0 #include &lt;grub/test.h&gt;<br>
&gt;<br>
&gt;=C2=A0 static void<br>
&gt; -date_test (grub_int32_t v)<br>
&gt; +date_test (grub_int64_t v)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 struct grub_datetime dt;<br>
&gt;=C2=A0 =C2=A0 time_t t =3D v;<br>
&gt;=C2=A0 =C2=A0 struct tm *g;<br>
&gt;=C2=A0 =C2=A0 int w;<br>
&gt; +=C2=A0 grub_int64_t back =3D 0;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 g =3D gmtime (&amp;t);<br>
&gt;<br>
&gt; @@ -38,28 +39,56 @@ date_test (grub_int32_t v)<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 w =3D grub_get_weekday (&amp;dt);<br>
&gt;<br>
&gt; -=C2=A0 grub_test_assert (g-&gt;tm_sec =3D=3D dt.second, &quot;time %d=
 bad second: %d vs %d&quot;, v,<br>
&gt; +=C2=A0 grub_datetime2unixtime (&amp;dt, &amp;back);<br>
&gt; +<br>
&gt; +=C2=A0 grub_test_assert (g-&gt;tm_sec =3D=3D dt.second, &quot;time %l=
ld bad second: %d vs %d&quot;, (long long) v,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0g-=
&gt;tm_sec, dt.second);<br>
&gt; -=C2=A0 grub_test_assert (g-&gt;tm_min =3D=3D dt.minute, &quot;time %d=
 bad minute: %d vs %d&quot;, v,<br>
&gt; +=C2=A0 grub_test_assert (g-&gt;tm_min =3D=3D dt.minute, &quot;time %l=
ld bad minute: %d vs %d&quot;, (long long) v,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0g-=
&gt;tm_min, dt.minute);<br>
&gt; -=C2=A0 grub_test_assert (g-&gt;tm_hour =3D=3D dt.hour, &quot;time %d =
bad hour: %d vs %d&quot;, v,<br>
&gt; +=C2=A0 grub_test_assert (g-&gt;tm_hour =3D=3D dt.hour, &quot;time %ll=
d bad hour: %d vs %d&quot;, (long long) v,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0g-=
&gt;tm_hour, dt.hour);<br>
&gt; -=C2=A0 grub_test_assert (g-&gt;tm_mday =3D=3D dt.day, &quot;time %d b=
ad day: %d vs %d&quot;, v,<br>
&gt; +=C2=A0 grub_test_assert (g-&gt;tm_mday =3D=3D dt.day, &quot;time %lld=
 bad day: %d vs %d&quot;, (long long) v,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0g-=
&gt;tm_mday, dt.day);<br>
&gt; -=C2=A0 grub_test_assert (g-&gt;tm_mon + 1 =3D=3D dt.month, &quot;time=
 %d bad month: %d vs %d&quot;, v,<br>
&gt; +=C2=A0 grub_test_assert (g-&gt;tm_mon + 1 =3D=3D dt.month, &quot;time=
 %lld bad month: %d vs %d&quot;,(long long) v,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0g-=
&gt;tm_mon + 1, dt.month);<br>
&gt;=C2=A0 =C2=A0 grub_test_assert (g-&gt;tm_year + 1900 =3D=3D dt.year,<br=
>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;t=
ime %d bad year: %d vs %d&quot;, v,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
&quot;time %lld bad year: %d vs %d&quot;, (long long) v,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0g-=
&gt;tm_year + 1900, dt.year);<br>
&gt; -=C2=A0 grub_test_assert (g-&gt;tm_wday =3D=3D w, &quot;time %d bad we=
ek day: %d vs %d&quot;, v,<br>
&gt; +=C2=A0 grub_test_assert (g-&gt;tm_wday =3D=3D w, &quot;time %lld bad =
week day: %d vs %d&quot;, (long long) v,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0g-=
&gt;tm_wday, w);<br>
&gt; +=C2=A0 grub_test_assert (back =3D=3D v, &quot;time %lld bad back tran=
sform: %lld&quot;, (long long) v,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
(long long) back);<br>
&gt;=C2=A0 }<br>
&gt;<br>
&gt;=C2=A0 static void<br>
&gt;=C2=A0 date_test_iter (void)<br>
&gt;=C2=A0 {<br>
&gt; -=C2=A0 grub_int32_t tests[] =3D { -1, 0, +1, -2133156255, GRUB_INT32_=
MIN,<br>
&gt; +=C2=A0 /*<br>
&gt; +=C2=A0 =C2=A0* Test several interesting UNIX timestamps in 32-bit tim=
e:<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A01.=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0-1: 1969-12-31 23:59:59 - Just before EPOCH<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A02.=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 0: 1970-01-01 00:00:00 - EPOCH<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A03.=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0+1: 1970-01-01 00:00:01 - Just after EPOCH<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A04.=C2=A0 =C2=A0 =C2=A0 978224552: 2000-12-=
31 01:02:32 - Leap year, prior to Feb<br>
<br>
s/prior/after/?<br>
<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A05.=C2=A0 =C2=A0 -2133156255: 1902-05-28 16=
:35:45 - Nominal value<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A06.=C2=A0 =C2=A0 -2110094321: 1903-02-19 14=
:41:19 - Nominal value<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A07. GRUB_INT32_MIN: 1901-12-13 20:45:52 - 3=
2-bit Min value<br>
&gt; +=C2=A0 =C2=A0*=C2=A0 =C2=A08. GRUB_INT32_MAX: 2038-01-19 03:14:07 - 3=
2-bit Max value<br>
&gt; +=C2=A0 =C2=A0*/<br>
&gt; +=C2=A0 grub_int32_t tests[] =3D { -1, 0, +1, 978224552, -2133156255, =
-2110094321, GRUB_INT32_MIN,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 GRUB_INT32_MAX };<br>
<br>
Otherwise LGTM...<br>
<br>
When you fix the issue above you can add my RB...<br>
<br>
Daniel<br>
</blockquote></div></div>

--000000000000865f29063d598c38--


--===============8985516701978357881==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8985516701978357881==--


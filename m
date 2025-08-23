Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0592ACA0EFA
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 22:02:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upwJM-0003pk-CL; Sat, 23 Aug 2025 18:02:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upwJK-0003pA-7J
 for grub-devel@gnu.org; Sat, 23 Aug 2025 18:02:06 -0400
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upwJI-0007IU-2Q
 for grub-devel@gnu.org; Sat, 23 Aug 2025 18:02:05 -0400
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-afcb7abfc5cso511062266b.3
 for <grub-devel@gnu.org>; Sat, 23 Aug 2025 15:02:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755986522; x=1756591322; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=zCWBJe8CgYGNjH8ee8bWkwg5FVm8U3BpyjdhKdbQ2jc=;
 b=lwt/qT5wX6cYEMPnomvHBGDBqQpQktUxQFM5Vef8UJg1bLDQvEChSTM+yeFR3PdrEW
 3hC1cxZqJKQEMjnC5m1pohik5uDSh1qvHvSJpJX1/yEi1Gn/kTuWV6PwnEQ+kyURERmH
 T5Wq6qDGIW23pCBjojLU4wW8NIEF6r7rnSdGsiztRU6n7wt98BqcULEMDXv+cJ4bmpqa
 c+c2xo0Wwu4zokV6mMEWb9S5fg2GypfbPq3DfCCdVcONqfPle0LfrA5WFc3H6/zt94SN
 /AiwhxJF++5zy5Ef2H2tnvfEn9ifjZHDyqt+cX2dFVYu1oIt1v6HzB/rP/lfOzU0hT7L
 tGyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755986522; x=1756591322;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=zCWBJe8CgYGNjH8ee8bWkwg5FVm8U3BpyjdhKdbQ2jc=;
 b=OnW+IJv66fIIuGMISi8zoX1NZmSvwkkF1iNahKlbNDuM5NkYE91R9wRseoqqjndh5H
 WnE4rIcH1oJsddVPMiHyhOplk9jGxMUiebG2TcDmh8R2uBxQcbLyW7CvvEsBL0FMBEzu
 1rmP6Y7lMhRc4tlD30r2RBkswoh1LrI/fKEbXiF5MHgDWOSekFALQbo46JiH1E6TTG0u
 wVwREi++RJ0ej36PQZX4J0JRmg6ZQ8OjKb6APPxBzqiavEyAz2Ke7fV4hg4nPpNAeS/2
 kohjlJ8lrYu9o+Vst+/K55WLfLIhewtr3mJsbJqZoJ3hldL1J5YpT+yXWeQ0dbOu7LtG
 OU2w==
X-Gm-Message-State: AOJu0YxytxSJvkU6WelXXfUlddNHqeFXrGYfIk/01LmMrb+IJ/6MI+R0
 b2zaU5jbVi7PDVQZVYnVAghrBQvOdO2gD4ArLTChKzI8y3hpJwE+Xvnwrs2wMXfeCGKpW3Ar7HG
 slaBlHptZjf8Capju4mCJ0aa5o3qdFDK1jdbj
X-Gm-Gg: ASbGnctmWIgBzOlBdcG0UhTbda5Hio/dFkGC/p6ZALO+zv7eHPBBYdi5U2Kad+OREPl
 Wlk0G/tLjVr+oePxP8PjpfketrJr/E/B//lyQeUaQjiCn0IMLExoysPDQno4kUvwsJ2YEzEuB6D
 epeIiEnCSdprs+FqUqDMQiFKvDFa6UOZHmj2QQNH4ogRC4xq91BaMwgOhthOpSD6dTI4rT21ujK
 jTsqxY=
X-Google-Smtp-Source: AGHT+IFJyT8IanoavN/MtV80JL30gcoKoLBGHGzz+orEZzPMtoVAR1+erAejohgiV41KnYRZ9gthja7Ftm3YUQ/4p9Q=
X-Received: by 2002:a17:907:94cf:b0:ae1:c79f:2b2e with SMTP id
 a640c23a62f3a-afe295ce820mr712127266b.40.1755986521836; Sat, 23 Aug 2025
 15:02:01 -0700 (PDT)
MIME-Version: 1.0
References: <20250823212221.61966-1-adhamilt@gmail.com>
 <20250823212221.61966-2-adhamilt@gmail.com>
 <87o6s5k90q.fsf@gmail.com>
In-Reply-To: <87o6s5k90q.fsf@gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 23 Aug 2025 17:01:49 -0500
X-Gm-Features: Ac12FXwln3TZxXlKqk9W4OVLL3_FjtDBvStZYnGBfO6I-AN5mbksuP1Gx9Ktidg
Message-ID: <CA+04=DaFCpYNHn0RGLOSHhUTXa2AfBqAhNSJ=TkvctcSRwrZPw@mail.gmail.com>
Subject: Re: [PATCH 1/1] bootstrap: Ensure shallow GNULIB clone Works on Newer
 GIT
To: Collin Funk <collin.funk1@gmail.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, ghetman@gmail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62b.google.com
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
Content-Type: multipart/mixed; boundary="===============0899602568050224581=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0899602568050224581==
Content-Type: multipart/alternative; boundary="000000000000dd5383063d0f78b5"

--000000000000dd5383063d0f78b5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for the input, I considered updating the bootstrap script from
GNULIB to latest but decided it may be considered a higher risk change for
the upcoming 2.14 release.  Maybe I should investigate this further.

Do you happen to know if there is any dependency between the newer
bootstrap script and the latest GNULIB version? If not, I can give it a
shot to pull in the latest bootstrap script if Daniel thinks that is still
within scope for 2.14.

Thanks,
Andrew

On Sat, Aug 23, 2025 at 4:44=E2=80=AFPM Collin Funk <collin.funk1@gmail.com=
> wrote:

> Andrew Hamilton <adhamilt@gmail.com> writes:
>
> > Update the bootstrap script to be compatible with newer versions
> > of GIT that changed the git clone -h output from containing:
> > "--depth"
> > to:
> > "--[no-]depth"
> > Use a regular expression that will support either.
> > In the future, when GNULIB version is bumped, this bootstrap
> > change can be replaced by the latest GNULIB bootstrap script
> > as it appears GNULIB bootstrap now assumes GIT supports the
> > depth option. This change avoids a full clone on GNULIB, saving
> > something like 50 MB.
> >
> > Fixes: https://savannah.gnu.org/bugs/?66357
> >
> > Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> > ---
> >  bootstrap | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/bootstrap b/bootstrap
> > index dc2238f4a..be8d3582e 100755
> > --- a/bootstrap
> > +++ b/bootstrap
> > @@ -762,11 +762,11 @@ if $use_gnulib; then
> >
> >        shallow=3D
> >        if test -z "$GNULIB_REVISION"; then
> > -        git clone -h 2>&1 | grep -- --depth > /dev/null &&
> shallow=3D'--depth 2'
> > +        git clone -h 2>&1 | grep -E -- '--(\[no-\])?depth' > /dev/null
> && shallow=3D'--depth 2'
> >          git clone $shallow ${GNULIB_URL:-$default_gnulib_url}
> "$gnulib_path" \
> >            || cleanup_gnulib
> >        else
> > -        git fetch -h 2>&1 | grep -- --depth > /dev/null &&
> shallow=3D'--depth 2'
> > +        git fetch -h 2>&1 | grep -E -- '--(\[no-\])?depth' > /dev/null
> && shallow=3D'--depth 2'
> >          mkdir -p "$gnulib_path"
> >          # Only want a shallow checkout of $GNULIB_REVISION, but git
> does not
> >          # support cloning by commit hash. So attempt a shallow fetch b=
y
> commit
>
> Hi, thank for you the patch. But I think it is better to just update the
> file from Gnulib. The version used by Grub is old and missing many
> improvements/fixes:
>
>     $ grep '^scriptversion=3D' bootstrap
>     scriptversion=3D2022-01-26.05; # UTC
>
> Here is the updated version:
>
>     $ cp $GNULIB_SRCDIR/build-aux/bootstrap .
>     $ grep '^scriptversion=3D' bootstrap
>     scriptversion=3D2025-06-10.02; # UTC
>
> The issue this patch addresses is fixed in Gnulib with this commit:
>
>     commit e319c0feea5088fe7774f44919756a54e963d1ac
>     Author:     Bruno Haible <bruno@clisp.org>
>     AuthorDate: Sun Feb 16 13:43:40 2025 +0100
>     Commit:     Bruno Haible <bruno@clisp.org>
>     CommitDate: Sun Feb 16 13:45:35 2025 +0100
>
>         bootstrap: Fix recognition of --depth option with recent git
> releases.
>
>         Reported by Benno Schulenberg <bensberg@telfort.nl> in
>         <
> https://lists.gnu.org/archive/html/bug-gnulib/2025-02/msg00106.html>.
>
>         * top/bootstrap-funclib.sh (prepare_GNULIB_SRCDIR): Assume that
>         'git clone' and 'git fetch' support the --depth option.
>         * build-aux/bootstrap: Regenerated.
>
> Thanks,
> Collin
>

--000000000000dd5383063d0f78b5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thank you for the input, I considered updating the bootstr=
ap script from GNULIB to latest but decided it may be considered a higher r=
isk change for the upcoming 2.14 release.=C2=A0 Maybe I should investigate =
this further.<div><br></div><div>Do you happen to know if there is any depe=
ndency between the newer bootstrap script and the latest GNULIB version? If=
 not, I can give it a shot to pull in the latest bootstrap script if Daniel=
 thinks that is still within scope for 2.14.<div><br></div><div>Thanks,</di=
v><div>Andrew</div></div></div><br><div class=3D"gmail_quote gmail_quote_co=
ntainer"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Aug 23, 2025 at 4:44=
=E2=80=AFPM Collin Funk &lt;<a href=3D"mailto:collin.funk1@gmail.com">colli=
n.funk1@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex">Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" =
target=3D"_blank">adhamilt@gmail.com</a>&gt; writes:<br>
<br>
&gt; Update the bootstrap script to be compatible with newer versions<br>
&gt; of GIT that changed the git clone -h output from containing:<br>
&gt; &quot;--depth&quot;<br>
&gt; to:<br>
&gt; &quot;--[no-]depth&quot;<br>
&gt; Use a regular expression that will support either.<br>
&gt; In the future, when GNULIB version is bumped, this bootstrap<br>
&gt; change can be replaced by the latest GNULIB bootstrap script<br>
&gt; as it appears GNULIB bootstrap now assumes GIT supports the<br>
&gt; depth option. This change avoids a full clone on GNULIB, saving<br>
&gt; something like 50 MB.<br>
&gt;<br>
&gt; Fixes: <a href=3D"https://savannah.gnu.org/bugs/?66357" rel=3D"norefer=
rer" target=3D"_blank">https://savannah.gnu.org/bugs/?66357</a><br>
&gt;<br>
&gt; Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.co=
m" target=3D"_blank">adhamilt@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 bootstrap | 4 ++--<br>
&gt;=C2=A0 1 file changed, 2 insertions(+), 2 deletions(-)<br>
&gt;<br>
&gt; diff --git a/bootstrap b/bootstrap<br>
&gt; index dc2238f4a..be8d3582e 100755<br>
&gt; --- a/bootstrap<br>
&gt; +++ b/bootstrap<br>
&gt; @@ -762,11 +762,11 @@ if $use_gnulib; then<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 shallow=3D<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if test -z &quot;$GNULIB_REVISION&quot;; th=
en<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 git clone -h 2&gt;&amp;1 | grep -- --dept=
h &gt; /dev/null &amp;&amp; shallow=3D&#39;--depth 2&#39;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 git clone -h 2&gt;&amp;1 | grep -E -- &#3=
9;--(\[no-\])?depth&#39; &gt; /dev/null &amp;&amp; shallow=3D&#39;--depth 2=
&#39;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 git clone $shallow ${GNULIB_URL:-$de=
fault_gnulib_url} &quot;$gnulib_path&quot; \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 || cleanup_gnulib<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 git fetch -h 2&gt;&amp;1 | grep -- --dept=
h &gt; /dev/null &amp;&amp; shallow=3D&#39;--depth 2&#39;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 git fetch -h 2&gt;&amp;1 | grep -E -- &#3=
9;--(\[no-\])?depth&#39; &gt; /dev/null &amp;&amp; shallow=3D&#39;--depth 2=
&#39;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mkdir -p &quot;$gnulib_path&quot;<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # Only want a shallow checkout of $G=
NULIB_REVISION, but git does not<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # support cloning by commit hash. So=
 attempt a shallow fetch by commit<br>
<br>
Hi, thank for you the patch. But I think it is better to just update the<br=
>
file from Gnulib. The version used by Grub is old and missing many<br>
improvements/fixes:<br>
<br>
=C2=A0 =C2=A0 $ grep &#39;^scriptversion=3D&#39; bootstrap<br>
=C2=A0 =C2=A0 scriptversion=3D2022-01-26.05; # UTC<br>
<br>
Here is the updated version:<br>
<br>
=C2=A0 =C2=A0 $ cp $GNULIB_SRCDIR/build-aux/bootstrap .<br>
=C2=A0 =C2=A0 $ grep &#39;^scriptversion=3D&#39; bootstrap<br>
=C2=A0 =C2=A0 scriptversion=3D2025-06-10.02; # UTC<br>
<br>
The issue this patch addresses is fixed in Gnulib with this commit:<br>
<br>
=C2=A0 =C2=A0 commit e319c0feea5088fe7774f44919756a54e963d1ac<br>
=C2=A0 =C2=A0 Author:=C2=A0 =C2=A0 =C2=A0Bruno Haible &lt;<a href=3D"mailto=
:bruno@clisp.org" target=3D"_blank">bruno@clisp.org</a>&gt;<br>
=C2=A0 =C2=A0 AuthorDate: Sun Feb 16 13:43:40 2025 +0100<br>
=C2=A0 =C2=A0 Commit:=C2=A0 =C2=A0 =C2=A0Bruno Haible &lt;<a href=3D"mailto=
:bruno@clisp.org" target=3D"_blank">bruno@clisp.org</a>&gt;<br>
=C2=A0 =C2=A0 CommitDate: Sun Feb 16 13:45:35 2025 +0100<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 bootstrap: Fix recognition of --depth option wi=
th recent git releases.<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Reported by Benno Schulenberg &lt;<a href=3D"ma=
ilto:bensberg@telfort.nl" target=3D"_blank">bensberg@telfort.nl</a>&gt; in<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 &lt;<a href=3D"https://lists.gnu.org/archive/ht=
ml/bug-gnulib/2025-02/msg00106.html" rel=3D"noreferrer" target=3D"_blank">h=
ttps://lists.gnu.org/archive/html/bug-gnulib/2025-02/msg00106.html</a>&gt;.=
<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 * top/bootstrap-funclib.sh (prepare_GNULIB_SRCD=
IR): Assume that<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 &#39;git clone&#39; and &#39;git fetch&#39; sup=
port the --depth option.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 * build-aux/bootstrap: Regenerated.<br>
<br>
Thanks,<br>
Collin<br>
</blockquote></div>

--000000000000dd5383063d0f78b5--


--===============0899602568050224581==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0899602568050224581==--


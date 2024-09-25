Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3E457CCFA05
	for <grub-devel@archiver.kernel.org>; Wed, 25 Sep 2024 23:04:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1stb2n-0001EM-GQ; Wed, 25 Sep 2024 19:03:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gabriel.barros@gmail.com>)
 id 1stb2l-0001Dv-T9
 for grub-devel@gnu.org; Wed, 25 Sep 2024 19:03:35 -0400
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gabriel.barros@gmail.com>)
 id 1stb2j-0003en-UG
 for grub-devel@gnu.org; Wed, 25 Sep 2024 19:03:35 -0400
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-6dbb24ee34dso4153527b3.2
 for <grub-devel@gnu.org>; Wed, 25 Sep 2024 16:03:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727305412; x=1727910212; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=cg2+1Vp2bW3OJHAX9OBFKGsjI0W4WVDmTR+vKDIUYeY=;
 b=GxApoA7R3irhRldjCgq3Ws57I4QsxQxHcr4xgcOaE5vYSzqTzb3zNQ2g4XsiYSOgOj
 QJJLrWG8f5p/msrhGXOgffTKrUlcRqlcXnPmyubrgMa2WwEHznO7v4lukd4AhdPVcDrv
 lrOfLJpINJecUD6mDylqDB8Fffq2Ndb/BksGm1pkV7EICyEo13q6RHwBQeE0NMUPdxOL
 xtAwIC612jBCDlMkmbz1jTxCj2PiYV158wSP9jKL3WyA4eQc+cYX2y1ZWkLu4PtF24i1
 d+ggk4uPbyXXdFk1YERMMoACjlLuvNBEsTiYAy8rFm8Ox4FSDg4L1fImOUKAjFb4znWD
 uENg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727305412; x=1727910212;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=cg2+1Vp2bW3OJHAX9OBFKGsjI0W4WVDmTR+vKDIUYeY=;
 b=nPplVV6gh4k/3FWGSWg7vbBOc0+6KNjyDxsvg+8F/poScRnxrHbBswzTz1kaKRqr6J
 R4YGUkr7jX+83eancq5jqgXgDTr1tIf4guARxnz5grE2h9kVruWib8jvtNdZ9l/FAs36
 RzXhOliMY+g1IzFcEaQY9dyBcUbZLz4aX59stosEs9gX7seroUIS+VvUFUBARDwlP1py
 co+JNw/m1eeKXcna7LFizfzwKy5yoCiX4dKXzmnZjtjJdFyGdOR8gA7UfAzJIKdSoJ6g
 lJu1MF5QbEsRvotVuel/+bUH1F+Ob/xEGNOWcEydwcENHLv5KyCTqd26DI+QIgCJoVwU
 imVA==
X-Gm-Message-State: AOJu0YxzG5M7fRGGpeOd2iVEvYRvwrqIUfari4PND1+RJcBjAr0PY/N1
 iJrEPg+h2DUnaR/xbP/Lp0NdoV4MhSWCsk+kskMej/t7H22/68385APqGpy0hGZEQRqC9LF+Sf4
 eqW2QpLouSpVyNn4HqND/ZZttW0U=
X-Google-Smtp-Source: AGHT+IGwJPzOXfRVfQPk44BZxkE7rZgtDmWcGxyjSoXwdvzmdnvTQuaADloczqc88NvyO+4/1dIKFRM/tyMSX9/3etY=
X-Received: by 2002:a05:690c:6508:b0:65f:dfd9:b672 with SMTP id
 00721157ae682-6e21d6ed584mr48865917b3.11.1727305412630; Wed, 25 Sep 2024
 16:03:32 -0700 (PDT)
MIME-Version: 1.0
References: <CAPUGrJHniaiw3WH9v1q9ets375R_3gqUTd8=eA+NXgkAazOkag@mail.gmail.com>
 <39399c3a-fac8-4fe5-9742-234a13692f03@oracle.com>
In-Reply-To: <39399c3a-fac8-4fe5-9742-234a13692f03@oracle.com>
From: "gabriel.barros" <gabriel.barros@gmail.com>
Date: Wed, 25 Sep 2024 20:03:22 -0300
Message-ID: <CAPUGrJGa8=GnFofpjMXxdksG343sPJfXw45pZ1zU+paaEhKRzw@mail.gmail.com>
Subject: Re: small mkconfig patch
To: ross.philipson@oracle.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1131;
 envelope-from=gabriel.barros@gmail.com; helo=mail-yw1-x1131.google.com
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 URI_NOVOWEL=0.5 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============2108492555651425480=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2108492555651425480==
Content-Type: multipart/alternative; boundary="00000000000089e53d0622f9a10a"

--00000000000089e53d0622f9a10a
Content-Type: text/plain; charset="UTF-8"

(apologies for reply on top. limited to mobile phone today and tomorrow)

good point. I am not sure. I migrated to bootd by pure defeatism long ago,
during the great systemd push. Only went back to grub now when I needed to
handle devices with coreboot/seaBios which don't have EFI support, which is
a requirement for bootd.

I did look at arch and gentoo wiki pages on grub, to see if other locations
where mentioned. Only saw the path i added to the patch, but yes, I'm far
from expert and and was a limited research.

thank you,
-- gabriel


On Wed, Sep 25, 2024, 18:53 <ross.philipson@oracle.com> wrote:

> On 9/25/24 11:45 AM, gabriel.barros wrote:
> > Hi. With most every project using .conf nowadays, i happened to waste
> > some time when I had to install grub without my automation scripts
> > yesterday. I think this would help new users coming from the new-conf
> world.
> >
> > --- util/grub-mkconfig.in
> > <
> https://urldefense.com/v3/__http://grub-mkconfig.in__;!!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl9OKUQzl7xlSSvx5NQ1tQG54m7Pa0t3-eOJV$
> >
> > +++ util/grub-mkconfig.in
> > <
> https://urldefense.com/v3/__http://grub-mkconfig.in__;!!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl9OKUQzl7xlSSvx5NQ1tQG54m7Pa0t3-eOJV$
> >
> > @@ -56,6 +56,7 @@ export TEXTDOMAINDIR="@localedir@"
> >   usage () {
> >       gettext_printf "Usage: %s [OPTION]\n" "$self"
> >       gettext "Generate a grub config file"; echo
> > +    gettext "Usually expected as /boot/grub/grub.cfg"; echo
>
> On recent installations of GRUB2 the config file is usually found in
> /boot/grub2 or /boot/efi/EFI/<vendor>/
>
> Does this tool usually generate it in /boot/grub when run?
>
> Thanks
> Ross
>
> >       echo
> >       print_option_help "-o, --output=$(gettext FILE)" "$(gettext
> > "output generated config to FILE [default=stdout]")"
> >       print_option_help "-h, --help" "$(gettext "print this message and
> > exit")"
> >
> >
> > cheers,
> > -- gabriel
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> >
> https://urldefense.com/v3/__https://lists.gnu.org/mailman/listinfo/grub-devel__;!!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl9OKUQzl7xlSSvx5NQ1tQG54m7Pa0iX676Qg$
>
>

--00000000000089e53d0622f9a10a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto">(apologies for reply on top. limited to=
 mobile phone today and tomorrow)</div><div dir=3D"auto"><br></div><div>goo=
d point. I am not sure. I migrated to bootd by pure defeatism long ago, dur=
ing the great systemd push. Only went back to grub now when I needed to han=
dle devices with coreboot/seaBios which don&#39;t have EFI support, which i=
s a requirement for bootd.<div dir=3D"auto"><div dir=3D"auto"><br></div><di=
v dir=3D"auto">I did look at arch and gentoo wiki pages on grub, to see if =
other locations where mentioned. Only saw the path i added to the patch, bu=
t yes, I&#39;m far from expert and and was a limited research.</div><div di=
r=3D"auto"><br></div><div dir=3D"auto">thank you,</div><div dir=3D"auto">--=
 gabriel</div></div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">On Wed, Sep 25, 2024, 18:53  &lt;<a href=3D"mailto:ross.p=
hilipson@oracle.com" target=3D"_blank" rel=3D"noreferrer">ross.philipson@or=
acle.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-le=
ft:1ex">On 9/25/24 11:45 AM, gabriel.barros wrote:<br>
&gt; Hi. With most every project using .conf nowadays, i happened to waste =
<br>
&gt; some time when I had to install grub without my automation scripts <br=
>
&gt; yesterday. I think this would help new users coming from the new-conf =
world.<br>
&gt; <br>
&gt; --- util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer norefer=
rer noreferrer" target=3D"_blank">grub-mkconfig.in</a> <br>
&gt; &lt;<a href=3D"https://urldefense.com/v3/__http://grub-mkconfig.in__;!=
!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl9=
OKUQzl7xlSSvx5NQ1tQG54m7Pa0t3-eOJV$" rel=3D"noreferrer noreferrer noreferre=
r" target=3D"_blank">https://urldefense.com/v3/__http://grub-mkconfig.in__;=
!!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl=
9OKUQzl7xlSSvx5NQ1tQG54m7Pa0t3-eOJV$</a>&gt;<br>
&gt; +++ util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer norefer=
rer noreferrer" target=3D"_blank">grub-mkconfig.in</a> <br>
&gt; &lt;<a href=3D"https://urldefense.com/v3/__http://grub-mkconfig.in__;!=
!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl9=
OKUQzl7xlSSvx5NQ1tQG54m7Pa0t3-eOJV$" rel=3D"noreferrer noreferrer noreferre=
r" target=3D"_blank">https://urldefense.com/v3/__http://grub-mkconfig.in__;=
!!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl=
9OKUQzl7xlSSvx5NQ1tQG54m7Pa0t3-eOJV$</a>&gt;<br>
&gt; @@ -56,6 +56,7 @@ export TEXTDOMAINDIR=3D&quot;@localedir@&quot;<br>
&gt;=C2=A0 =C2=A0usage () {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0gettext_printf &quot;Usage: %s [OPTION]\n&qu=
ot; &quot;$self&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0gettext &quot;Generate a grub config file&qu=
ot;; echo<br>
&gt; + =C2=A0 =C2=A0gettext &quot;Usually expected as /boot/grub/grub.cfg&q=
uot;; echo<br>
<br>
On recent installations of GRUB2 the config file is usually found in <br>
/boot/grub2 or /boot/efi/EFI/&lt;vendor&gt;/<br>
<br>
Does this tool usually generate it in /boot/grub when run?<br>
<br>
Thanks<br>
Ross<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0echo<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0print_option_help &quot;-o, --output=3D$(get=
text FILE)&quot; &quot;$(gettext <br>
&gt; &quot;output generated config to FILE [default=3Dstdout]&quot;)&quot;<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0print_option_help &quot;-h, --help&quot; &qu=
ot;$(gettext &quot;print this message and <br>
&gt; exit&quot;)&quot;<br>
&gt; <br>
&gt; <br>
&gt; cheers,<br>
&gt; -- gabriel<br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://urldefense.com/v3/__https://lists.gnu.org/mailman/l=
istinfo/grub-devel__;!!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPY=
xwwBcVT1o4zS5kzFI9Hzl9OKUQzl7xlSSvx5NQ1tQG54m7Pa0iX676Qg$" rel=3D"noreferre=
r noreferrer noreferrer" target=3D"_blank">https://urldefense.com/v3/__http=
s://lists.gnu.org/mailman/listinfo/grub-devel__;!!ACWV5N9M2RV99hQ!J5IO70BVZ=
HaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl9OKUQzl7xlSSvx5NQ1tQG54m7Pa=
0iX676Qg$</a><br>
<br>
</blockquote></div></div></div>

--00000000000089e53d0622f9a10a--


--===============2108492555651425480==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2108492555651425480==--


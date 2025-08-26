Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 767A3CA0FF2
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 17:01:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqx2D-00012W-7X; Tue, 26 Aug 2025 13:00:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqx2A-00011w-2r
 for grub-devel@gnu.org; Tue, 26 Aug 2025 13:00:34 -0400
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqx22-0007gj-UJ
 for grub-devel@gnu.org; Tue, 26 Aug 2025 13:00:33 -0400
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-afe84202bb6so288222366b.2
 for <grub-devel@gnu.org>; Tue, 26 Aug 2025 10:00:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756227620; x=1756832420; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=X+Vc0RAu/NaTNafpOPjOIcEBsYA7ngKl0nRkg9hYZWw=;
 b=gHGNuW4NxH6b0UenqPShh4suGRe5+9UQBR2m2wn/IYoI87CLppGWYnM/ui7mZaltLW
 IuNo2QLTxHCucjsKD/C8295RHAY9bWn8bFrul5MNGYxgwshwFPSRpyc0Hm8Ww9AI6rpx
 gW5XwHcFsqSpuJUjL/Wva4nKNxewkungQiQc3IAUlhEtwtaRAvTRdkNQEams0+RoarVL
 SV46YSV8Mamq7a7UwtrQ8cEa0715vN1WFZXekVhwf070wXa1TjMl5XK509dSnyS2BeNC
 3TZVS4LHmobmSvLAVPImFHGxhclZabx8gBH39/ck3bYyo8lMYRzPeszh/24CCagbv3kg
 s17A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756227620; x=1756832420;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=X+Vc0RAu/NaTNafpOPjOIcEBsYA7ngKl0nRkg9hYZWw=;
 b=H6xF4uZgxvO1RO+BURJYOoLeKiFSjW8rSewpjQoCnOKgzJbFKsiUAsbvjTT/EEy3YG
 D3nBNuM8/leMze63SbENjou5kxd1BQh87sTW9/Z+S4a1dCsWqMH2KSIVXhRF1S0IdCBR
 SvYtoAAkcbKSCVuH6aym/3E/Vfb+k6I5FktRJxP5YpXcGQnS9UVAn7OXzHmE8k6id4AW
 s57uWjqhxoVq3T3fHWkb27DiMVN1xVwkbX5vQ9D0AqmQI4GpinIglHf/+X78AYjkHgC+
 PubZNTe63cUDolhqDrzWt8jTViUeZL6Lrwua9Rs2S0BtcWqx+Ie/VcZV2vcDa012Flv0
 4o9w==
X-Gm-Message-State: AOJu0YwxuRAGlR8wTXyk0uHGRQHShWpTJLrHJmK0l54KQYIHJiO5X5df
 2U9IoWyoFAo5vEow6NZQGVfdIUEDAsdUJVrLNCvDZ+GeG0/L3mhpWZ6pPeFWvmQnSCvsZF7+/2a
 AjwFUuu15IN6bhzgpgjWYbWD6W7bnmwg=
X-Gm-Gg: ASbGncu54MFNBc3IHSknmdyWj0JuTVBjBI7Me8plw18fd5hmf+nJkk3ShF5NF0GwCiD
 zfkaS3aW9bETIXfDPF6CsnSdhOOZTS6dMs4EicXiKnF9ey9qD8bT9meMBZ+LZrxaDXTZT/4HMF1
 gDNxaYK5gX8DYhTy6Rpngb0+azxlfpDs60fiRehTEeUM+CpDkp16bXhA5fhXP0zrO4LtMbo/AbG
 Dqdnf4=
X-Google-Smtp-Source: AGHT+IGDuOudunAVc5LXrlWGajtiH5GfdS9DukmtZOX5EcAuWS4oEBuFzUmFGCnnriY2ODtpxgSCjo6tRw5nDcuJAg8=
X-Received: by 2002:a17:907:940b:b0:afe:6238:b8a2 with SMTP id
 a640c23a62f3a-afe6238d2demr1129081666b.14.1756227619971; Tue, 26 Aug 2025
 10:00:19 -0700 (PDT)
MIME-Version: 1.0
References: <20250826031738.86977-1-adhamilt@gmail.com>
 <20250826031738.86977-2-adhamilt@gmail.com>
 <aK3NXSnGNzsbY0PG@tomti.i.net-space.pl>
 <CA+04=DaXfXQc3wWN1oxrHqZ_oCH_ZPh+QtYWivuwofH5S20rAw@mail.gmail.com>
 <aK3mmoOm7WSpths7@tomti.i.net-space.pl>
In-Reply-To: <aK3mmoOm7WSpths7@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Tue, 26 Aug 2025 12:00:08 -0500
X-Gm-Features: Ac12FXyrRWJxpD5t__2cb2JhQhQdMVEWNZ7Ej5JXqtu7c0nhWucfTkU2pzK9DT8
Message-ID: <CA+04=Db=FLZNjEXLdLYOwO+vUH6Ni6T=xW7HVZ5=Rfc_qC74Ew@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] datetime: Support dates outside of 1901..2038 range
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, masayuki.moriyama@miraclelinux.com, 
 andrea.biardi@viavisolutions.com, phcoder@gmail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62d.google.com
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
Content-Type: multipart/mixed; boundary="===============6336796983165542253=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6336796983165542253==
Content-Type: multipart/alternative; boundary="0000000000006eea41063d479b29"

--0000000000006eea41063d479b29
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Got it thank you, I=E2=80=99ll put taking a look at the dev manual for pote=
ntial
updates on my mental todo list.

Thanks!
Andrew

On Tue, Aug 26, 2025 at 11:54=E2=80=AFAM Daniel Kiper <daniel.kiper@oracle.=
com>
wrote:

> On Tue, Aug 26, 2025 at 10:28:08AM -0500, Andrew Hamilton wrote:
> > I will make the requested changes tonight in a v5.
> >
> > Just so I understand, is there some coding standard for preferring
> ternary
> > operators and comparing bools to true?
>
> No, I have not seen one but I think if we have defined consts/enums/.. we
> should use them instead of assuming that various operators/functions/...
> will return what we expect. Though I am not against putting this into
> GRUB Developers Manual.
>
> Daniel
>

--0000000000006eea41063d479b29
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Got it thank you, I=E2=80=99ll put taking a look at the d=
ev manual for potential updates on my mental todo list.</div><div dir=3D"au=
to"><br></div><div dir=3D"auto">Thanks!</div><div dir=3D"auto">Andrew</div>=
<div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" =
class=3D"gmail_attr">On Tue, Aug 26, 2025 at 11:54=E2=80=AFAM Daniel Kiper =
&lt;<a href=3D"mailto:daniel.kiper@oracle.com">daniel.kiper@oracle.com</a>&=
gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Tue, Aug 26, 2025 at =
10:28:08AM -0500, Andrew Hamilton wrote:<br>
&gt; I will make the requested changes tonight in a v5.<br>
&gt;<br>
&gt; Just so I understand, is there some coding standard for preferring ter=
nary<br>
&gt; operators and comparing bools to true?<br>
<br>
No, I have not seen one but I think if we have defined consts/enums/.. we<b=
r>
should use them instead of assuming that various operators/functions/...<br=
>
will return what we expect. Though I am not against putting this into<br>
GRUB Developers Manual.<br>
<br>
Daniel<br>
</blockquote></div></div>

--0000000000006eea41063d479b29--


--===============6336796983165542253==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6336796983165542253==--


Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EA84DC369DC
	for <grub-devel@archiver.kernel.org>; Tue, 22 Apr 2025 04:26:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u75CE-00019f-TO; Tue, 22 Apr 2025 00:25:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adriano.cordova@canonical.com>)
 id 1u75Bv-00018g-Ci
 for grub-devel@gnu.org; Tue, 22 Apr 2025 00:25:04 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adriano.cordova@canonical.com>)
 id 1u75Bs-0001DM-Dk
 for grub-devel@gnu.org; Tue, 22 Apr 2025 00:25:03 -0400
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 6F1D43FB68
 for <grub-devel@gnu.org>; Tue, 22 Apr 2025 04:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1745295897;
 bh=Dk+QkzIfULkItzvoHieirbVXHHtjZIunutUWEvUlZOE=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=u5nnKlD11qZw90CltT0MSpG/+QpfzYN4WQdS6Oi1cybFDmZ4+MtxSORVIpNeueuoP
 oTTPGQO2wIWLkPjcXPWm//5cfVEi209rYO4mEvs09wV/1bYTkfpe11/8DuisrdNtBl
 DnYAaocabl/fdbIkZgFeB51PFj19h+9OlqsXOCXP1Y7nBG2urNy4zJaTACL0863GcB
 Jj1rc16vtwOBr9zlkqTg6Px/ElOHz3sND2nvx/SUQmJzini4strPwDaxr/7nDfoHPc
 NxbgA/9c8fQfaPQDCCIcgu2xyElUv92TGXmqJwkPH/Oy6orhMFSUktuFG2bLQpgEBV
 LmaCJxMFXl1Qw==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-39ee54d5a00so1495783f8f.1
 for <grub-devel@gnu.org>; Mon, 21 Apr 2025 21:24:57 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745295896; x=1745900696;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Dk+QkzIfULkItzvoHieirbVXHHtjZIunutUWEvUlZOE=;
 b=IOWK72+VUHUEyqjZd8C/V4swTJULi4cU/q7PMzJiM8s/Bw+PuZkbuGChHN87CqpO7s
 VFjhTR83+DzVdJRqysqvFDDRcxjwI2mLu/43E36rHeH/BNNOknu6ROdmCLsWwXjB2al4
 y+K3K7sls6S4yEJVaNpr7ToI/emjY1qV2x737yMkvOhuC4azxUd/zNqDlg3ZPec1wlJE
 51xKMwBsYwI8ISWY4Hm9F2CPAkcezH2JnIIztB93Mp99vHqKGWJwWv0XvELdDXCxgAdS
 vwqT2UeUBHHReLy49rLI9Xm8pIgHEWGa8Ecwpk9Krj0E0rIPBFWWsMPrKhX5y+92A+Et
 eDeA==
X-Gm-Message-State: AOJu0YySZypd9EETnGf0AWdkEjvdFqLTPZnIRSe1+Xrtuh1aZmsXpptp
 7pbyJ9A4mnRU3BUcBiXo76xbZj7iXWIxtmg7cAuvnq2LHsZRlWi3on16g+gA/+KqBzmzUe9zTCS
 UqgXYAdRoCRVDPg+igkamgVQGz95KdzmobMb5YAvsv1Qg03/whqkFmXmrOhTH6anNclqpA1JCNt
 mZLdYBA5N11o4aXReA+I4EF4FgVDevt841pU8HP3e4bDE8HQ1wML2z
X-Gm-Gg: ASbGncugjXmz/viHKKmLj/uFjdHCDqZUPMC203LeFaIElaq8wutXWiHb6IQs+yjNxYG
 wp2fUDFrD5NEFB2hkJogz9kymcW0mxJJ0uYUI5iXNw1EhbmM0TNg2Fb5WNpZ6wmhp62fJ
X-Received: by 2002:a5d:5849:0:b0:39a:c80b:828a with SMTP id
 ffacd0b85a97d-39efba5c0d1mr11372659f8f.33.1745295896310; 
 Mon, 21 Apr 2025 21:24:56 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGtxoqUnPj6fInr6hrPHvX2sOxEwyohjtXJYRX5TcMIjF3EPbDLwAVRUnWjqrZaTyPfszdTNhWMr+crNB9Ts2k=
X-Received: by 2002:a5d:5849:0:b0:39a:c80b:828a with SMTP id
 ffacd0b85a97d-39efba5c0d1mr11372651f8f.33.1745295895855; Mon, 21 Apr 2025
 21:24:55 -0700 (PDT)
MIME-Version: 1.0
References: <20250421153310.1639775-1-adriano.cordova@canonical.com>
 <CAEaD8JNkJrKzTbbOBrsaPSvPSVgeLd2yzHPemNrx4e+bz=xgoA@mail.gmail.com>
 <CAFQa3MJHQMouyZHS0wYG3X25KKqSKUTO-yV=dhsLkG8McvsEKw@mail.gmail.com>
 <CAEaD8JPK65v+hXCaSOcFKsMEh-xzFf0ApWvK82Enpr+0np++Lg@mail.gmail.com>
In-Reply-To: <CAEaD8JPK65v+hXCaSOcFKsMEh-xzFf0ApWvK82Enpr+0np++Lg@mail.gmail.com>
From: Adriano Cordova Fedeli <adriano.cordova@canonical.com>
Date: Tue, 22 Apr 2025 00:25:30 -0400
X-Gm-Features: ATxdqUGpzsKGVoGKAOWd6ILL9R-72Qyrsv3UQKmx_r1M9ls18rBNuCBOP-5yxQs
Message-ID: <CAFQa3MJOKvz597FvSmHuAF4bscjB24S8UmDnMXsYOM_VScNmmw@mail.gmail.com>
Subject: Re: [PATCH 0/2] kern/efi/mm.c: add range check on risc-v
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=adriano.cordova@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.692,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============9001011173559924518=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============9001011173559924518==
Content-Type: multipart/alternative; boundary="000000000000e697020633565dc5"

--000000000000e697020633565dc5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The series '[PATCH 0/3] Use -shared compilation instead of -Wl,-r' seems to
fix the relocation error and grub loads fine when mcmodel=3Dlarge. But
still not sure what happens if mcmodel=3Dmedany and we allocate something
more than 2GiB away, probably relocation overflow.

On Mon, 21 Apr 2025 at 20:03, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> Le mar. 22 avr. 2025, 01:13, Adriano Cordova Fedeli <
> adriano.cordova@canonical.com> a =C3=A9crit :
>
>> Hi Vladimir,
>>
>> I just subscribed to the mailing list. Copying your 1/3 patch by hand
>> says it is corrupted. Do you have a git branch with that series for me t=
o
>> test, or the .patch files?
>>
> Pushed as https://github.com/phcoder/GRUB/tree/mshared
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000e697020633565dc5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">The series &#39;[PATCH 0/3] Use -shared compilation instea=
d of -Wl,-r&#39; seems to fix the relocation error and grub loads fine when=
 mcmodel=3Dlarge. But still=C2=A0not sure what happens if mcmodel=3Dmedany =
and we allocate something more than 2GiB away, probably relocation overflow=
.</div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr=
" class=3D"gmail_attr">On Mon, 21 Apr 2025 at 20:03, Vladimir &#39;phcoder&=
#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com<=
/a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><=
div dir=3D"auto"><div><div><br></div><br><div class=3D"gmail_quote"><div di=
r=3D"ltr" class=3D"gmail_attr">Le mar. 22 avr. 2025, 01:13, Adriano Cordova=
 Fedeli &lt;<a href=3D"mailto:adriano.cordova@canonical.com" target=3D"_bla=
nk">adriano.cordova@canonical.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr">Hi Vladimir,=
<div><br><div>I just subscribed to the mailing list. Copying your 1/3 patch=
 by hand says it is corrupted. Do you have a git branch with that series fo=
r me to test, or the .patch files?</div></div></div></blockquote></div></di=
v><div dir=3D"auto">Pushed as=C2=A0<a href=3D"https://github.com/phcoder/GR=
UB/tree/mshared" target=3D"_blank">https://github.com/phcoder/GRUB/tree/msh=
ared</a></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--000000000000e697020633565dc5--


--===============9001011173559924518==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============9001011173559924518==--


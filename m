Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27B39C3600B
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 18:19:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txrpJ-0006LG-Qw; Thu, 27 Mar 2025 14:19:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txrp7-0006HV-F3
 for grub-devel@gnu.org; Thu, 27 Mar 2025 14:19:28 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txroz-0002Zd-Tc
 for grub-devel@gnu.org; Thu, 27 Mar 2025 14:19:22 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-30613802a59so14918951fa.0
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 11:19:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743099552; x=1743704352; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=bMeYRmsUctvuv8KEJoXxy6HGaEeGnLyqcRBSPLgpRjA=;
 b=bNTS+5JFKYe4p9F1MFYAcZpHB3UUT5lCPeMUcoGpafQhhN9iAALs8ns+QPbecFEP79
 rVTiTwtlFN73dTA6cfjZipasWyufovKKMYdBD29vby8WDTdpVg+uDVY0lMlhKr3wrdzC
 C0kjaa+2qLAwzzQp0/yR2qDtJk1nrK8jDyc1ojgYtSejku6MYuOtHwdTzWTrUWWP+IKH
 KA32HxFIBlFMsfHVBNgvP9ubWQPtEGPAlO/BBCbyp8zh9usvvhAFpKQhDnAYTHGWQjtL
 BqFic7vGE+8hlT0j5qqJoVlowr1QSOPFbsB5yoDsBAZxBVdQaW85syeMRZgEQ6dqm7re
 YLfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743099552; x=1743704352;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=bMeYRmsUctvuv8KEJoXxy6HGaEeGnLyqcRBSPLgpRjA=;
 b=ujV3VprinKBfMt9Go174SWxSe8kUM7qH1z37wjJy/2Z3y3+hLXdyNm5Jnb8NnaOp0n
 8PbRQSxb3Oc9Fy+q6NV8pT1yWl5W/HGWva1sZgTLoyhrovQ7fpfeIlFF7sphYa9ZPdhx
 +3vS0tGNOfb5FHUXLwpOTZXgowVxcteYhd7WEHniysFPBSqn/Bjrorod9Kza6yjAjBzH
 7HQkdDk/IlMTopRlCzhnHI/hqMMBZ8Ah74en99/8kQOAw7Zr3PQKaybrw7dq2GlRJDny
 eEWtt/buKBSePzzFr4of0tEnVubK+l6e58ooOEcRaQ0ODhYwI7+5OPZO9lzeMHuhR9b8
 zw4g==
X-Gm-Message-State: AOJu0YwlJaJgX8OU7EcukAMLK8aZw9hKVxhUheea74KoWkHaZInzg/DW
 ccE9TrYPMgN4qTs+vTYPoHk1VfwMUmyPULXBf9EuXEq05aZUJlzZXhcxNlWo7Xmy1Lx4L+HCOUN
 5UcIeWMOuVoXVNzF++r7VOd3rSR9lew==
X-Gm-Gg: ASbGncsQujg6+3tjnCrvknT2vwEDW3rX/EeAkhU9sFU3sCBnbioiEXfEZC71Nnpa7Pc
 WHQD+lp9AX5YgJnqhnWxQrtAR5IOlSLUk+cFDAEEGPgG/vrXj4mFaLbjD2rrqEqtLIpUd+wCCSM
 JFxV3cvMbFvQaT+oi7koiS5RFB7FMN4VA4lvqj
X-Google-Smtp-Source: AGHT+IGcs4cLKnlYornEaYaZAfZMcgML+YwxwBJD/0OSdWfBY7b2pmIv1CQPSVb/fCeBqz5U73dJdpCBdGWyGKuyaNs=
X-Received: by 2002:a2e:a583:0:b0:30c:111d:d7b8 with SMTP id
 38308e7fff4ca-30dc5dcff0dmr22834591fa.10.1743099552336; Thu, 27 Mar 2025
 11:19:12 -0700 (PDT)
MIME-Version: 1.0
References: <20250327175635.925615-1-lidong.chen@oracle.com>
 <20250327175635.925615-4-lidong.chen@oracle.com>
In-Reply-To: <20250327175635.925615-4-lidong.chen@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Mar 2025 21:19:03 +0300
X-Gm-Features: AQ5f1JpungtW32cxVr3dJr14wV0Bs_cDQ0yOoWyFpVYmjGWlTkpTMFL2OFUpSA8
Message-ID: <CAEaD8JMdYjcBUw9oPvtN9SC2k_YxopybQP3EM9QOuOMQidqz5Q@mail.gmail.com>
Subject: Re: [PATCH 3/5] loader/i386/linux: Fix resource leak
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Ross Philipson <ross.philipson@oracle.com>, 
 Lidong Chen <lidong.chen@oracle.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22f.google.com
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
Content-Type: multipart/mixed; boundary="===============0336320801994784859=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0336320801994784859==
Content-Type: multipart/alternative; boundary="000000000000a01457063156fd94"

--000000000000a01457063156fd94
Content-Type: text/plain; charset="UTF-8"

>
>
> +      {
> +       grub_errno = err;
> +       goto fail;
> +      }
>
grub_errno is already set. No need to set it again

>      initrd_mem = get_virtual_current_address (ch);
>      initrd_mem_target = get_physical_target_address (ch);
>    }
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000a01457063156fd94
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div class=3D"gmail_quote gmail_quote_container"><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex"><br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
+=C2=A0 =C2=A0 =C2=A0 }<br></blockquote></div></div><div dir=3D"auto">grub_=
errno is already set. No need to set it again=C2=A0</div><div dir=3D"auto">=
<div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">
=C2=A0 =C2=A0 =C2=A0initrd_mem =3D get_virtual_current_address (ch);<br>
=C2=A0 =C2=A0 =C2=A0initrd_mem_target =3D get_physical_target_address (ch);=
<br>
=C2=A0 =C2=A0}<br>
-- <br>
2.34.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000a01457063156fd94--


--===============0336320801994784859==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0336320801994784859==--


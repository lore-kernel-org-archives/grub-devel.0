Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1075DC369AB
	for <grub-devel@archiver.kernel.org>; Mon, 21 Apr 2025 22:13:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u6zNR-0007qb-Ex; Mon, 21 Apr 2025 18:12:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adriano.cordova@canonical.com>)
 id 1u6zNO-0007qC-Us
 for grub-devel@gnu.org; Mon, 21 Apr 2025 18:12:31 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adriano.cordova@canonical.com>)
 id 1u6zNM-0005bj-An
 for grub-devel@gnu.org; Mon, 21 Apr 2025 18:12:30 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id EE4993F0B1
 for <grub-devel@gnu.org>; Mon, 21 Apr 2025 22:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1745273543;
 bh=a92koGgTqctINlslmXrgRwpez+8BzoqPTT/fjC1twbo=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=KhnYW94+0oI/Vqo9ny083IuE9aPVMqpqgsyy8pcVECi6p+wIAHzuYVla2sIUxKXMx
 a2hNzQ06ZRtRln/1UNAB020pZ0BXNAPD4JOkMdj9FW453OkQgsJf1WPCgCscu/n1iB
 XqDz6i7sHPNnQBjEms28miVuqUzeKTs0EljVEjUl7ezuP2kQx7OBGfEsmIoCU2NOgS
 JyZdnDh2iWS7Ang/WNjGme4pUd/nHrDcyZpfI74Pe9d2Th5dzi7SFMJS1E85JfF85i
 jAS68Ea7UVIRZ3VulwZZGO8WAbnfWih0bC5qX4Xp1A7Jq2Ic9Mojjq5jBWHgZD1xFu
 4MiOi6of7VK9A==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-3913aaf1e32so1965742f8f.0
 for <grub-devel@gnu.org>; Mon, 21 Apr 2025 15:12:23 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745273542; x=1745878342;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=a92koGgTqctINlslmXrgRwpez+8BzoqPTT/fjC1twbo=;
 b=ia51zdH2NVWGcgv59s6TII7ltsMyPU3WUaRdFsC1YX1UKLWtEW2LHdsOv+CbritXSf
 ZXseoX/U+K2CPdRvJuX1En4e8GX5zKwIC63Z3DOzGLtl+JqIcJ+nWYDoO53lBORJfsVs
 giD1zl9sDxCsQvJYodfoSU7d0nwds/7+/c9bZBSsuod3q/pb+UzfpwHe5KIWDRI50/BW
 YT8Q9G8UncwjywH4uICAlFhsWKik5VeJvWLTvkjttBl57ntH5J7LzqeIsXNxBGLLEgRL
 R4Gf3JSF11rZ2aOLjwBCerEyaVxRelYWMqNskK/eOxs4SDpCPjUmyKGczsjjdZMBxZun
 JgbA==
X-Gm-Message-State: AOJu0YwgA9LL43bh+FcvbgoKjhU1C8h/gqqcYoj6xm8gUpw3WxSz3PFG
 tVCqlu/YDkHWe7z9Z5KMTY6s/8RMRMWPXgjqrsK8kQYhekxU1sJzvkWk/2VvYuyrj/0dnJbAcdT
 DBELCzDiNhqLmra5LLm1Jnr290QM3M4muHaYCv0LQxaZ/vrBSVbheE+paEbfu6MecHzO82E513/
 YD24kSHYoKbp8PWyacmJb5zg9a4IVRGMtX2KmA9Nuy7aBxJbpw2Q==
X-Gm-Gg: ASbGnct9lDdNIuVzLh9H9fyEAaG7vt5SlgcQ4QE6FPv/Kt7QEUS8IqalVQjyMzjKgv8
 mR4aQSs9hzHVtQ+ycmixxtDK17O2KmbL6gw08kiAs9QZcx5A0Km5EHTpnUJ7BfalXNnew
X-Received: by 2002:a05:6000:4313:b0:39c:2688:6edf with SMTP id
 ffacd0b85a97d-39efba45635mr10541069f8f.14.1745273542592; 
 Mon, 21 Apr 2025 15:12:22 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHlA3QoM4RQVjWWyFy/NSDl+jFTN3GRw6s3BrFSjlcKglMsCEfSAiHCGMNxAlrH8cQqpfLiuW87ZAtoUebWhLI=
X-Received: by 2002:a05:6000:4313:b0:39c:2688:6edf with SMTP id
 ffacd0b85a97d-39efba45635mr10541062f8f.14.1745273542214; Mon, 21 Apr 2025
 15:12:22 -0700 (PDT)
MIME-Version: 1.0
References: <20250421153310.1639775-1-adriano.cordova@canonical.com>
 <CAEaD8JNkJrKzTbbOBrsaPSvPSVgeLd2yzHPemNrx4e+bz=xgoA@mail.gmail.com>
In-Reply-To: <CAEaD8JNkJrKzTbbOBrsaPSvPSVgeLd2yzHPemNrx4e+bz=xgoA@mail.gmail.com>
From: Adriano Cordova Fedeli <adriano.cordova@canonical.com>
Date: Mon, 21 Apr 2025 18:12:56 -0400
X-Gm-Features: ATxdqUHLRn7Vb_Ej2zP5iqRF8074GlmpeId6SP7zaP3bFjTjmNx6VCoGBsofDd0
Message-ID: <CAFQa3MJHQMouyZHS0wYG3X25KKqSKUTO-yV=dhsLkG8McvsEKw@mail.gmail.com>
Subject: Re: [PATCH 0/2] kern/efi/mm.c: add range check on risc-v
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=adriano.cordova@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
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
Content-Type: multipart/mixed; boundary="===============0415307614255872729=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0415307614255872729==
Content-Type: multipart/alternative; boundary="000000000000851f520633512974"

--000000000000851f520633512974
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Vladimir,

I just subscribed to the mailing list. Copying your 1/3 patch by hand says
it is corrupted. Do you have a git branch with that series for me to test,
or the .patch files?

Best,
Adriano

On Mon, 21 Apr 2025 at 12:40, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> I believe the problem you describe is fixed by series of patches '[PATCH
> 0/3] Use -shared compilation instead of -Wl,-r'. Can you try them?
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Le lun. 21 avr. 2025, 18:56, Adriano Cordova <adrianox@gmail.com> a
> =C3=A9crit :
>
>> The current grub risc-v ELF loader does not support some of the
>> relocations produced by -mcmodel=3Dlarge (e.g. when compiled with
>> -mcmodel=3Dlarge grub-mkimage returns 'error: relocation 0x2b is
>> not implemented yet.'), so it has to be compiled with
>> -mcmodel=3Dmedany, which only works if the grub code fits in 2GiB.
>> The following patches add a range check to the grub EFI memory
>> allocator to ensure this.
>>
>> Adriano Cordova (2):
>>   kern/efi/mm.c: Add optional range check
>>   kern/efi/mm.c: use GRUB_MM_ADD_REGION_IN_RANGE on risc-v
>>
>>  grub-core/kern/efi/mm.c | 60 ++++++++++++++++++++++++++++++++++++++---
>>  include/grub/mm.h       |  1 +
>>  2 files changed, 57 insertions(+), 4 deletions(-)
>>
>> --
>> 2.48.1
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000851f520633512974
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Vladimir,<div><br><div>I just subscribed to the mailing=
 list. Copying your 1/3 patch by hand says it is corrupted. Do you have a g=
it branch with that series for me to test, or the .patch files?</div></div>=
<div><br></div><div>Best,</div><div>Adriano</div></div><br><div class=3D"gm=
ail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On M=
on, 21 Apr 2025 at 12:40, Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=
=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div>I bel=
ieve the problem you describe is fixed by series of patches &#39;[PATCH 0/3=
] Use -shared compilation instead of -Wl,-r&#39;. Can you try them?</div><d=
iv><br></div><div>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div=
></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr"=
>Le lun. 21 avr. 2025, 18:56, Adriano Cordova &lt;<a href=3D"mailto:adriano=
x@gmail.com" target=3D"_blank">adrianox@gmail.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">The current=
 grub risc-v ELF loader does not support some of the<br>
relocations produced by -mcmodel=3Dlarge (e.g. when compiled with<br>
-mcmodel=3Dlarge grub-mkimage returns &#39;error: relocation 0x2b is<br>
not implemented yet.&#39;), so it has to be compiled with<br>
-mcmodel=3Dmedany, which only works if the grub code fits in 2GiB.<br>
The following patches add a range check to the grub EFI memory<br>
allocator to ensure this.<br>
<br>
Adriano Cordova (2):<br>
=C2=A0 kern/efi/mm.c: Add optional range check<br>
=C2=A0 kern/efi/mm.c: use GRUB_MM_ADD_REGION_IN_RANGE on risc-v<br>
<br>
=C2=A0grub-core/kern/efi/mm.c | 60 ++++++++++++++++++++++++++++++++++++++--=
-<br>
=C2=A0include/grub/mm.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A02 files changed, 57 insertions(+), 4 deletions(-)<br>
<br>
-- <br>
2.48.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer" target=3D"_blank">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--000000000000851f520633512974--


--===============0415307614255872729==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0415307614255872729==--


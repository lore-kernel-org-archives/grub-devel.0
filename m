Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 39DA0C369C7
	for <grub-devel@archiver.kernel.org>; Wed, 16 Apr 2025 20:04:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u58zR-0000n6-CY; Wed, 16 Apr 2025 16:04:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u58zN-0000hW-0H
 for grub-devel@gnu.org; Wed, 16 Apr 2025 16:04:06 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u58zJ-0005bd-T7
 for grub-devel@gnu.org; Wed, 16 Apr 2025 16:04:03 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-30db3f3c907so198651fa.1
 for <grub-devel@gnu.org>; Wed, 16 Apr 2025 13:04:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744833839; x=1745438639; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=oFWwoXeTz8YtNLh5HjCOP6wX1vnx3bNdKcEf/1TwfYQ=;
 b=bzEODemR9x44KkNvqLxlayIv0RUAu3oaQTnp0tZr704mIpDuT95v8l7FTcyBX3Fwf/
 8tvCxHsmu/SZwcUST+NecsG/Rv2DeXEn5/3GpD04iHuYu6xQ+MFnR7Kydrz6nPS+pq8P
 1Pa3tCaxA98SzVvA51JoZOxt1D4T8s84lT9ZLcIdK781KPVA2v6HHWUzEu4a4XSPMpQt
 zxFeRjSgLm/URdm2w0lQSuUIZM6JLc9DXs93LUIoZnjBzizbnUmoWtCziwiqIn2w9F1N
 YZX0Z8556GmYur6C0FVveQW6gHAwfFauEuXYNlCbm6YB1gEsqaDJWVyaeloFRR/CSN61
 Gg6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744833839; x=1745438639;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=oFWwoXeTz8YtNLh5HjCOP6wX1vnx3bNdKcEf/1TwfYQ=;
 b=umNQkvNhZOXHeeI+j2O52i9t1VphQ1aRZufaCFvOLtKQaAIBKpBORp9iKo3uCbI4i/
 5XiQg5alJMea40gObG1e24LjbtSbG99nnQLmDmaz6aP86Zm3/J9uysoAX15PhFFv9kDE
 E3AZtk8wIiW9qtMojlfwFtmqNbcY07Tx/LW2ysNMdC9MXYys3yG3C58HTWWunPU/jNfE
 uRb8cD12WInPSzavg+Z79hFn19/K+da5UXfG3JRL0o7ECo8VeGeyV7ZU8YXAq0G9CPp3
 Bq7lua2p63gwqN8jx5/yuA/vQ1BEIrAhRovEb2GmkawlRtro+2+gngRs0UmMVdeTs7o7
 ICDQ==
X-Gm-Message-State: AOJu0YzNY3LAX+mRbFSu3bWzOnqXsnCO65Kyt/6jsdDJe5zkOdvyNnU7
 7OCHl37VDJ/IgW90qeyKHthSEvPy6TutdxP6tV29mslR6ZxMOyJ6m8rcL7zzqmq7u0BKDIDcGWR
 Qc0ZSnhwC3gtqxLJC8LqgHZkTxd17QAF+
X-Gm-Gg: ASbGncu4zBn1C4rtN7jB2QbLUi6Md4tYg3MXgAeqZoCH03hExxl5+s2i9ixqxUo2FkZ
 QXh2Iy1rvRXR/g99ZiW8+cnFMXTLUReCRME40cl/AuGxy1mvQyjQnYom2gmvOfhNMqnlY7cuWE0
 u2hb6CVZLcmNePN7AC1xmfvZGv+ltKF5V0pA==
X-Google-Smtp-Source: AGHT+IHizrAo1uo9g7Sk2B9+8YuD3afa/3qif/GQcD5CtN3iIcW87iy+kGHI6JDUrpwnfWuG0Q/8QV0Bmbth28DdXnE=
X-Received: by 2002:a2e:a915:0:b0:30d:e104:b594 with SMTP id
 38308e7fff4ca-3107f73ab3dmr12182251fa.40.1744833838726; Wed, 16 Apr 2025
 13:03:58 -0700 (PDT)
MIME-Version: 1.0
References: <20250416195914.3936384-1-paymon@encs.concordia.ca>
In-Reply-To: <20250416195914.3936384-1-paymon@encs.concordia.ca>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 16 Apr 2025 23:03:46 +0300
X-Gm-Features: ATxdqUFAmesBgW9dGBnKkfSdLyBVa-Gw3m04CiJ4K6fD8Lw33kqYKPa11WDvmsc
Message-ID: <CAEaD8JOdCPmcND+uLENgKdRETddkchgUn5rQfPtsWuwYV_xEWQ@mail.gmail.com>
Subject: Re: [PATCH] efi/mm: relax memory type request we're asking for from
 allocate_pages()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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
Content-Type: multipart/mixed; boundary="===============5956377061809027886=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5956377061809027886==
Content-Type: multipart/alternative; boundary="0000000000002646b90632eac97f"

--0000000000002646b90632eac97f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This will break systems that have a bug of mapping only 4GiB of RAM. This
code is a workaround for that bug. Which system do you use? Is it an x64?
If so I see a solution in having a code that would check paging table and
then decide on maximum usable memory

Regards
Vladimir 'phcoder' Serbinenko

Le mer. 16 avr. 2025, 23:00, Paymon MARANDI <paymon@encs.concordia.ca> a
=C3=A9crit :

> this basically comes down to this in the specs:
>
> - Allocation requests of Type AllocateMaxAddress allocate any available
> range
>   of pages whose uppermost address is less than or equal to the address
> pointed
>   to by Memory on input. (this returns EFI_OUT_OF_RESOURCEST on loading
>   slightly large, 710MB, kernel images)
>
> + Allocation requests of Type AllocateAnyPages allocate any available
> range of
>   pages that satisfies the request. On input, the address pointed to by
> Memory
>   is ignored.
>
> Signed-off-by: Paymon MARANDI <paymon@encs.concordia.ca>
> ---
>  grub-core/kern/efi/mm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index df238b165..782b08099 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -169,7 +169,7 @@ void *
>  grub_efi_allocate_any_pages (grub_efi_uintn_t pages)
>  {
>    return grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS,
> -                                      pages,
> GRUB_EFI_ALLOCATE_MAX_ADDRESS,
> +                                      pages, GRUB_EFI_ALLOCATE_ANY_PAGES=
,
>                                        GRUB_EFI_LOADER_DATA);
>  }
>
> --
> 2.49.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000002646b90632eac97f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>This will break systems that have a bug of mapping o=
nly 4GiB of RAM. This code is a workaround for that bug. Which system do yo=
u use? Is it an x64? If so I see a solution in having a code that would che=
ck paging table and then decide on maximum usable memory=C2=A0</div><div><b=
r></div><div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;ph=
coder&#39; Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail_qu=
ote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 16 avr. 2025, =
23:00, Paymon MARANDI &lt;<a href=3D"mailto:paymon@encs.concordia.ca">paymo=
n@encs.concordia.ca</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">this basically comes down to this in the specs:<br>
<br>
- Allocation requests of Type AllocateMaxAddress allocate any available ran=
ge<br>
=C2=A0 of pages whose uppermost address is less than or equal to the addres=
s pointed<br>
=C2=A0 to by Memory on input. (this returns EFI_OUT_OF_RESOURCEST on loadin=
g<br>
=C2=A0 slightly large, 710MB, kernel images)<br>
<br>
+ Allocation requests of Type AllocateAnyPages allocate any available range=
 of<br>
=C2=A0 pages that satisfies the request. On input, the address pointed to b=
y Memory<br>
=C2=A0 is ignored.<br>
<br>
Signed-off-by: Paymon MARANDI &lt;<a href=3D"mailto:paymon@encs.concordia.c=
a" target=3D"_blank" rel=3D"noreferrer">paymon@encs.concordia.ca</a>&gt;<br=
>
---<br>
=C2=A0grub-core/kern/efi/mm.c | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index df238b165..782b08099 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -169,7 +169,7 @@ void *<br>
=C2=A0grub_efi_allocate_any_pages (grub_efi_uintn_t pages)<br>
=C2=A0{<br>
=C2=A0 =C2=A0return grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRE=
SS,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pages, GRUB_EFI=
_ALLOCATE_MAX_ADDRESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pages, GRUB_EFI=
_ALLOCATE_ANY_PAGES,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_=
LOADER_DATA);<br>
=C2=A0}<br>
<br>
-- <br>
2.49.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000002646b90632eac97f--


--===============5956377061809027886==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5956377061809027886==--


Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 81D37C36010
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 19:13:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1rts-000713-Ja; Mon, 07 Apr 2025 15:12:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u1rto-00070Z-KF
 for grub-devel@gnu.org; Mon, 07 Apr 2025 15:12:49 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u1rtm-0000nu-Iq
 for grub-devel@gnu.org; Mon, 07 Apr 2025 15:12:48 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-30db3f3c907so43426421fa.1
 for <grub-devel@gnu.org>; Mon, 07 Apr 2025 12:12:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744053163; x=1744657963; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=SE7WpPOGBS4otnJDcUZ9NwTYiziJP8ho2y3sAw1VBmA=;
 b=Wpk1rFHVXsViGKoflcmRUzjB/JzZCCOhdrGpt/xT2dA1g6ANWWycxfY1qbBCLuHTck
 FRzqRCGBU8hHqYQiVFvwEmQA9CivejaFL4bnjI4AisGPtuPAKsmxO+aG2ATSQcWPN4VQ
 dO9HfqLrlB3sa1Gu3Ka/Lvqp15W6xMqbx3EuVHjBbO/c1d7x/B74jmxvvGjcz9igmTze
 GPyQ9jeftwFnoXjIuL4GBTP8EXIn3hg1MEBoN3469WTPS03xpCWYVBAuI01dIgBYawqF
 exI+NjKf8UE/Irn/ixSQPQ5yh9L1I4Aym3ALydNWtHIPFQASr7+83haHe6vz6Co9CjRy
 cZ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744053163; x=1744657963;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=SE7WpPOGBS4otnJDcUZ9NwTYiziJP8ho2y3sAw1VBmA=;
 b=EeHF4nGvB5CCK+kP5O/PNgNFxEF8lqphEOSkyyfNQtYxNaw/EGkdBs6eaPCc2KC38v
 aCRUTt5tR9fDZH11+Jl0OPAh9Jji2FaeJqSj3LBN+JlWsSIVsUJc2vksY8kBXb7TA7gj
 5ziOjnLFZV+G5DoYIgRsvi9EH9H78NHo9NPJSTpD0gL7BTJATQTtfzbyByyd22vYuY5s
 0NOviDWsB9Xtefa0UaDjBc5vpgU+GNh9pGSoIfu/sGoGxSkJ1uvGku0U7cwY5KpqnWkq
 vOv/Dpjlsp73J+kwI2Qqrdm7k7aSQWuTui1mTpTFre7DpRuVfu7ofeb3vwRyzAaBuyyI
 K3Jg==
X-Gm-Message-State: AOJu0Yx8mzIQwpw7Sxl/lWoRaMu3WFg3rHa3X5DJ1zxiX2eGHZyZRzgr
 +DrTk0IqnaViOSUhAylWI0qOjz2HTnT/7j6fSeoZKe53AT9oqv6l52LsFZvJNz/1RfqZgGnxDuE
 7mqfArpQPvWT3bc4yXucrO8hjzcE8Nw==
X-Gm-Gg: ASbGnctIulTua6uz2h5h3f6rJN7bK9ftLs26WX+/qbdGH3v4lBVShkOO2Yqk1toft3n
 a9/MXpSWSGMcxSS5jtZNHm1T3X4gFQUQ2B5tqWlLBeZ/RXI7faB7i4MHYrgrzIvm/rkMOSqo4Bq
 M++MJZOX37p8IQZ1zvxaxMmjMj1QqFMAX5YrLd
X-Google-Smtp-Source: AGHT+IGm5Jb7Ki7HzbmcJxwBUc9c1qyhTHflbuAlyR4PNeNwCjNitSjOMwYUhm7Pz2qsEViY4yY+2+VdXNEmRyieN2A=
X-Received: by 2002:a05:651c:1556:b0:30b:a20b:eccc with SMTP id
 38308e7fff4ca-30f0a118e41mr43932421fa.11.1744053163161; Mon, 07 Apr 2025
 12:12:43 -0700 (PDT)
MIME-Version: 1.0
References: <20250407183002.601690-1-tobias.heider@canonical.com>
In-Reply-To: <20250407183002.601690-1-tobias.heider@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 7 Apr 2025 22:12:34 +0300
X-Gm-Features: ATxdqUGpDOMGX7ZZRtQ_7shHYMPf4A6BUr54Z3QuepBQ79pxJ9c-0GfQtdFHokY
Message-ID: <CAEaD8JNsUSnTXwuzYR8MDL8OOuRSkXTUBvorFTeq9aUSfw-9wQ@mail.gmail.com>
Subject: Re: [PATCH] arm64: Limit memory allocations to 4GB boundary
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x235.google.com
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
Content-Type: multipart/mixed; boundary="===============5037916263378507629=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5037916263378507629==
Content-Type: multipart/alternative; boundary="00000000000042802d06323505e8"

--00000000000042802d06323505e8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Why does it crash? Is it because of MMU or is it because of relocations?
Arm is trickier than x64 add we can't be sure that there is any memory
under 4GiB mark. Entire memory may be married above 4GiB

Le lun. 7 avr. 2025, 21:31, Tobias Heider <tobias.heider@canonical.com> a
=C3=A9crit :

> Some Qualcomm Snapdragon X Elite based machines like the Lenovo Thinkpad
> T14s
> crash when trying to use memory above 0xffffffff.
> Enforcing the same 4GB limit as we do on x86_64 fixes the issue.
>
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---
>  include/grub/arm64/efi/memory.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/grub/arm64/efi/memory.h
> b/include/grub/arm64/efi/memory.h
> index c6cb32417..2c64918e3 100644
> --- a/include/grub/arm64/efi/memory.h
> +++ b/include/grub/arm64/efi/memory.h
> @@ -1,6 +1,6 @@
>  #ifndef GRUB_MEMORY_CPU_HEADER
>  #include <grub/efi/memory.h>
>
> -#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffffffffULL
> +#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffff
>
>  #endif /* ! GRUB_MEMORY_CPU_HEADER */
> --
> 2.48.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000042802d06323505e8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Why does it crash? Is it because of MMU or is it because =
of relocations? Arm is trickier than x64 add we can&#39;t be sure that ther=
e is any memory under 4GiB mark. Entire memory may be married above 4GiB</d=
iv><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" cl=
ass=3D"gmail_attr">Le lun. 7 avr. 2025, 21:31, Tobias Heider &lt;<a href=3D=
"mailto:tobias.heider@canonical.com">tobias.heider@canonical.com</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Some Qualcomm Sna=
pdragon X Elite based machines like the Lenovo Thinkpad T14s<br>
crash when trying to use memory above 0xffffffff.<br>
Enforcing the same 4GB limit as we do on x86_64 fixes the issue.<br>
<br>
Signed-off-by: Tobias Heider &lt;<a href=3D"mailto:tobias.heider@canonical.=
com" target=3D"_blank" rel=3D"noreferrer">tobias.heider@canonical.com</a>&g=
t;<br>
---<br>
=C2=A0include/grub/arm64/efi/memory.h | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/include/grub/arm64/efi/memory.h b/include/grub/arm64/efi/memor=
y.h<br>
index c6cb32417..2c64918e3 100644<br>
--- a/include/grub/arm64/efi/memory.h<br>
+++ b/include/grub/arm64/efi/memory.h<br>
@@ -1,6 +1,6 @@<br>
=C2=A0#ifndef GRUB_MEMORY_CPU_HEADER<br>
=C2=A0#include &lt;grub/efi/memory.h&gt;<br>
<br>
-#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffffffffULL<br>
+#define GRUB_EFI_MAX_USABLE_ADDRESS 0xffffffff<br>
<br>
=C2=A0#endif /* ! GRUB_MEMORY_CPU_HEADER */<br>
-- <br>
2.48.1<br>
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

--00000000000042802d06323505e8--


--===============5037916263378507629==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5037916263378507629==--


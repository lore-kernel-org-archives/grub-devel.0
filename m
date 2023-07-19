Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qMBN0-0005MF-U8
	for mharc-grub-devel@gnu.org; Wed, 19 Jul 2023 13:53:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qMBMy-0005Lp-7h
 for grub-devel@gnu.org; Wed, 19 Jul 2023 13:53:48 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qMBMv-0006Ef-Jb
 for grub-devel@gnu.org; Wed, 19 Jul 2023 13:53:47 -0400
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 3DAD73F189
 for <grub-devel@gnu.org>; Wed, 19 Jul 2023 17:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1689789223;
 bh=gzBAoJn2CmoTTEJKdVYbu9IP4TmzOGTdkZgCvPn1RQo=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=rT2KFy972Sn4qM3EweIUanO8tIRckE7HOWs/etIRhQYHq1T0wzqdqaCNaz8uJs3lU
 94yRojUeEakUhLgPDvs0GUwEtiFJdE84GKE2lspkC8I6daizXKrAEvrgWPnz2tK8NE
 7EBX9a6evmDWF/GPO7a5TYasbWPY11RL5YFNt+jJAyd0pXGvGuhxKBuBxciNAhkMrA
 Q0DQNx0uW88uZhpgfhM3F6xS29nYlL/gw5aEIdzsDT4p1hIbKu+w0pxTkLERENuAlq
 LlzGqGWc/F8HFwGzeMyPGCd3iywTdvx5nqRn8nGJ3cMrltAFyUpoGBGDFivw7F2b2J
 KDaJPj4ydsuhg==
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-3fc0627eafbso5265095e9.0
 for <grub-devel@gnu.org>; Wed, 19 Jul 2023 10:53:43 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689789222; x=1690394022;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:accept-language:message-id:subject:cc:to
 :from:date:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=gzBAoJn2CmoTTEJKdVYbu9IP4TmzOGTdkZgCvPn1RQo=;
 b=d+5Knh6Z1Th3un8nO38YjBz/+SROui6HJz851OVxgrIk6sscGCxwmesMLbjagmfsIK
 utV+4LwY+saxEcBMPPhV15WD23QbJ31KCbKdtY/bsSu5zhVkSZhd/8qye00zW4exb5mR
 jNSb8exkKYqsuuIJQV8K24SxgFmozvNgjc1ldQkpf1OP+pO5k8CCkiACHrDFSNq7xr3r
 LWg++Xz27a0J7hI0xXn/9bW5ZffekyDJ5ON4G3v8v3oEEvLUh7NttgrNgji/Rh07k9OJ
 yAfHbXLEu2n2vDzuERacenSKaXyya4UloJvEY+qhOw1wQQE6cfpbnav5kCZpde+qtuDj
 AJUw==
X-Gm-Message-State: ABy/qLb6nH9N4/m66egUEAlMjNVrJY3AK0SDXdGBJ3eJDTy2KXaqaqQ5
 09VANXTcAvNS2zLSdRZPqCoSude+lgwApGF64LNx0bEdCVakRBMan8GJwghbzba1JjzvKVY6kNO
 u8S3teOwx483/N2jZHAbOjm4xucl2/DLLjtFs
X-Received: by 2002:a05:600c:142:b0:3f7:a20a:561d with SMTP id
 w2-20020a05600c014200b003f7a20a561dmr2513825wmm.8.1689789221817; 
 Wed, 19 Jul 2023 10:53:41 -0700 (PDT)
X-Google-Smtp-Source: APBJJlH/A85davtLVuWOX5pY6UdKc3phpbckM8QEoA5qRBw/jUoAY5xOi06QjBP4X2RwSya/1OERtg==
X-Received: by 2002:a05:600c:142:b0:3f7:a20a:561d with SMTP id
 w2-20020a05600c014200b003f7a20a561dmr2513807wmm.8.1689789221426; 
 Wed, 19 Jul 2023 10:53:41 -0700 (PDT)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::34d9])
 by smtp.gmail.com with ESMTPSA id
 z5-20020a05600c220500b003fc02a410d0sm2154087wml.48.2023.07.19.10.53.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Jul 2023 10:53:41 -0700 (PDT)
Date: Wed, 19 Jul 2023 19:53:39 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: dkiper@net-space.pl, =?utf-8?Q?Micha=C5=82?= Grzelak <mchl.grzlk@gmail.com>
Subject: Re: [PATCH 1/1] configure.ac: Fix SDL2 typo by referencing value
Message-ID: <20230719175339.aq4mfvmp7nhc5eht@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20230718224821.9928-1-mchl.grzlk@gmail.com>
 <20230718224821.9928-2-mchl.grzlk@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230718224821.9928-2-mchl.grzlk@gmail.com>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 19 Jul 2023 17:53:48 -0000

On Wed, Jul 19, 2023 at 12:48:21AM +0200, Michał Grzelak wrote:
> During configuration of SDL2, variable enable_grub_emu_sdl2 is checked
> whether to throw an error message. Howerever, error could not happen
> because two unequal strings were compared. Fix this by referencing
> value of enable_grub_emu_sdl2, not name.
> 
> Fixes: 17d6ac1a7 (emu: Add SDL2 support)
> 
> Signed-off-by: Michał Grzelak <mchl.grzlk@gmail.com>
> ---
>  configure.ac | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/configure.ac b/configure.ac
> index 01500ffdf..27c5918fa 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1609,7 +1609,7 @@ if test "$platform" = emu; then
>              AC_SUBST(HAVE_SDL2)],
>              [grub_emu_sdl2_excuse="libSDL2 libraries are required to build \`grub-emu' with SDL2 support"])
>    [fi]
> -  if test x"enable_grub_emu_sdl2" = xyes && test x"$grub_emu_sdl2_excuse" != x ; then
> +  if test x"$enable_grub_emu_sdl2" = xyes && test x"$grub_emu_sdl2_excuse" != x ; then
>      AC_MSG_ERROR([SDL2 support for grub-emu was explicitly requested but can't be compiled ($grub_emu_sdl2_excuse)])
>    fi
>    if test x"$grub_emu_sdl2_excuse" = x ; then
> -- 
> 2.37.3
> 

Reviewed-by: Julian Andres Klode <julian.klode@canonical.com>

-- 
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en


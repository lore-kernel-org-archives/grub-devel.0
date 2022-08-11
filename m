Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oME0X-0006zL-2Z
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 15:38:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38568)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oME0U-0006yy-1v
 for grub-devel@gnu.org; Thu, 11 Aug 2022 15:38:14 -0400
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f]:34629)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oME0S-0005BX-Dw
 for grub-devel@gnu.org; Thu, 11 Aug 2022 15:38:13 -0400
Received: by mail-qv1-xf2f.google.com with SMTP id u8so14108191qvv.1
 for <grub-devel@gnu.org>; Thu, 11 Aug 2022 12:38:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=1AvvNtwsyoZ74C08AA+oZ8AS09QAwj2V/0SIgdg+DMw=;
 b=2zmzTzG2V/aAcXiepOWIbDc/z7eoh5N2BTTO9UpfsUlsJ4r16nItn06fuIt1W5mPWk
 kh81P9gogDB/NT7be6nkym2Hu/IHpp0WkaB9CNSgywr6hSeBKA0+NiuJjtj0oI5yS3uj
 JshKpeseEkjqBc6mOx/Uy+JH0n+8FnUCyjKtIH5ssnijJcP9z3vyITOozfjlcrfiaCKt
 LOnDLw2wgLqI6nbB6ZzhtNC9Ory3ipyjIEt0XXszkBqGj+aza5wHHOmgTUczrhSkc2Tv
 4ONmbotJ4+Yhnqmk/Wn+irbeOJ0hlIWcZQty9jwOsOv3Yrom8zHJKPTSqAs0/xWZw+Cs
 YaUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=1AvvNtwsyoZ74C08AA+oZ8AS09QAwj2V/0SIgdg+DMw=;
 b=y8a0aDGUrix/YYWIwetQZ0zjqrvFKXFth3umfxa/t0oLyWEKOWfhwlah8PainJoP+v
 /4c4xWPnqD6bWOMjpJwZet2jKcJxBzi5n2ituz4fQH9zRA5XSEvvMkc8TMBfJSRQ/HGX
 Qb95XB7+iyE9ipciFyKaz4n2ca0pnu+chjqXzmmLBEhd+7UMt5OETMzzGMIx087JrMZc
 dkvYTRE2dDpsu1kR0vArI7LJzyBYmmvawLmCctJg5y3mfGCEfiA36DQOXxetwfoj/n7p
 F0VOAUzBLHgfrQU3YXZThEMpgejQzamgFxQIMINtofAhXtfnZZdZi8bqG6PxeuFb8FpX
 6xOw==
X-Gm-Message-State: ACgBeo3s36GhI+JqNmfwYhJVNHU+00USHOiedtZFZ9yLJa45oronqXSe
 rZ9U2vUFf+wZjYiYM5Jsgg2uIA==
X-Google-Smtp-Source: AA6agR6GxUPmsw5SC3qyfUPgu2VtTzYXKss0d+qas8+rOnWnkGESzTz0xQCMkD8zdtSNIPALOAc6rw==
X-Received: by 2002:ad4:596f:0:b0:484:10b3:4653 with SMTP id
 eq15-20020ad4596f000000b0048410b34653mr661623qvb.86.1660246691241; 
 Thu, 11 Aug 2022 12:38:11 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 br15-20020a05620a460f00b006b99975ad62sm116881qkb.48.2022.08.11.12.38.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Aug 2022 12:38:11 -0700 (PDT)
Date: Thu, 11 Aug 2022 14:38:07 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Andrea G. Monaco" <andrea.monaco@autistici.org>, Daniel Kiper
 <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add a link to environment variables inside docs
Message-ID: <20220811143807.1c18fea7@crass-HP-ZBook-15-G2>
In-Reply-To: <87v9c6x8s5.fsf@autistici.org>
References: <87v9c6x8s5.fsf@autistici.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2f;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 11 Aug 2022 19:38:14 -0000

On Sat, 09 Jan 2021 19:30:34 +0100
"Andrea G. Monaco" <andrea.monaco@autistici.org> wrote:

> 
> This is trivial, but it might save some time to beginners. Please
> consider for insertion.

Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

> 
> Cheers,
> Andrea Monaco
> 
> 
> ---
>  docs/grub.texi | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index eeac9b2ce..99343d272 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -5121,7 +5121,9 @@ This command is only available on PC BIOS systems.
>  
>  @deffn Command set [envvar=value]
>  Set the environment variable @var{envvar} to @var{value}. If invoked with no
> -arguments, print all environment variables with their values.
> +arguments, print all environment variables with their values. For the list of
> +environment variables currently used by GRUB itself see the relevant section
> +@pxref{Environment}.
>  @end deffn
>  
>  


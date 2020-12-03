Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkhu8-0008WM-Iz
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2020 01:15:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:42300)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkhu3-0008W6-Um
 for grub-devel@gnu.org; Thu, 03 Dec 2020 01:15:45 -0500
Received: from mail-lf1-x141.google.com ([2a00:1450:4864:20::141]:38844)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkhu1-0005bL-Iv
 for grub-devel@gnu.org; Thu, 03 Dec 2020 01:15:43 -0500
Received: by mail-lf1-x141.google.com with SMTP id s27so1062588lfp.5
 for <grub-devel@gnu.org>; Wed, 02 Dec 2020 22:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=oNY8BD47PLxGTLsqN4kXQzGkZlPl+VkLW+lfLjaeRsM=;
 b=OjRmCXi5yBHlTE2mbAly6sWWu5vZd2qEmazzeOODzQ3wLvC4DsKsLKQL9Lqo9mJhzE
 rmCfl7jUtNiW+X2hfeHLS0xplNmhqVe3PYN94sxBims9NALvENKFRUfez09EhkTrewfP
 +OXKdL3e2U0fdtgyABag76wFK7PEh8mQgYv3Boo03zitQV63VHa3d29WdH+zeDBmCum/
 OshEGrHmIrd24Ph+rKTkoUaD5hVfLOYttTwbDjCR6rfw0gEMOfGwzUh8nNoF3iGiZVKe
 gw3slzfK5LEY9YR9fgkUyqJsZR6KR6563HpVac/3RblzZRAxmtK/13cTj7CCgw2+aLOE
 KL3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=oNY8BD47PLxGTLsqN4kXQzGkZlPl+VkLW+lfLjaeRsM=;
 b=RIWwxlaISrbnG40QrMDvqBYL+PEu7Uun/V6zhhmQqIqFjrWTrniLocUOyy5JyUN17u
 QYTMHpiWDV+HRCCIKAqkQCpGhXd40J5GZgM/XlYR1X/WzINv/dBwLaRtwluEIQnNTnLB
 AW56QexBTnnKSMXJ73TXvwsl/DaFrg3atKzUL1/QohviSsuXeS6tcKMICg6AbAvdVbeo
 uFC298m+EUI9n0a1BmpUD4dyLXeM0M+n0CftB3LNq432P2iGJbzr2aXuF7hYkKZSJeng
 KN18mT1XPG9p12Ji/OQS+RmKe1Mk3uWW7HrUURkIslKVlLZGBbiSISYRkNT/Gf+H00i5
 De3w==
X-Gm-Message-State: AOAM531XnknhfAft3Vnw9lFbpDvHkUBmTqGiIe5t+9wjLFYTcOP+iT62
 tu7xWGChHI06yplJHDFpeC5flsJ92lF6Og==
X-Google-Smtp-Source: ABdhPJyd+4UOd3BBBCIEj3UQqr1UixzQHH1QDfA97qYS2Jq2fh2booXd1F89EVNwDGBlL9SPSBnDUA==
X-Received: by 2002:ac2:4c9c:: with SMTP id d28mr684047lfl.278.1606976138642; 
 Wed, 02 Dec 2020 22:15:38 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id b21sm122417lfg.79.2020.12.02.22.15.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2020 22:15:38 -0800 (PST)
Date: Thu, 3 Dec 2020 00:15:27 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] arm-coreboot: Declare global struct ps2_state as static
 so symbols don't cause link failure
Message-ID: <20201203001527.745ea22e@crass-HP-ZBook-15-G2>
In-Reply-To: <20201203061026.3976080-1-development@efficientek.com>
References: <20201203061026.3976080-1-development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::141;
 envelope-from=development@efficientek.com; helo=mail-lf1-x141.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Dec 2020 06:15:47 -0000

Here is a log file showing the build failure.

https://gitlab.com/grub2-testing/grub/-/jobs/885372725/raw

On Thu,  3 Dec 2020 00:10:26 -0600
Glenn Washburn <development@efficientek.com> wrote:

> This appears to be a new issue surfaced by switching from gcc 9.3.0 to
> 10.1.0 cross compiling toolchain. When linking these two object files
> together, there is an error generated: "multiple definition of
> `ps2_state'". This only appears to be an issue when
> --target=arm-linux-gnueabi and --with-platform=coreboot. There's no
> need for these structs to have global as opposed to file scope, so
> declaring them as static fixes this issue.
> 
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/term/arm/cros.c  | 2 +-
>  grub-core/term/arm/pl050.c | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/grub-core/term/arm/cros.c b/grub-core/term/arm/cros.c
> index 1ff9f8ccf..a17e49c32 100644
> --- a/grub-core/term/arm/cros.c
> +++ b/grub-core/term/arm/cros.c
> @@ -30,7 +30,7 @@
>  #include <grub/fdtbus.h>
>  #include <grub/arm/cros_ec.h>
>  
> -struct grub_ps2_state ps2_state;
> +static struct grub_ps2_state ps2_state;
>  
>  struct grub_cros_ec_keyscan old_scan;
>  
> diff --git a/grub-core/term/arm/pl050.c b/grub-core/term/arm/pl050.c
> index e4cda3056..b082243b0 100644
> --- a/grub-core/term/arm/pl050.c
> +++ b/grub-core/term/arm/pl050.c
> @@ -29,7 +29,7 @@
>  
>  static volatile grub_uint32_t *pl050_regs;
>  
> -struct grub_ps2_state ps2_state;
> +static struct grub_ps2_state ps2_state;
>  
>  static void
>  keyboard_controller_wait_until_ready (void)


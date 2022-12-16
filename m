Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p63Bs-0002Tq-GW
	for mharc-grub-devel@gnu.org; Fri, 16 Dec 2022 00:23:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p63Bp-0002Th-Bq
 for grub-devel@gnu.org; Fri, 16 Dec 2022 00:23:22 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p63Bn-000110-9G
 for grub-devel@gnu.org; Fri, 16 Dec 2022 00:23:21 -0500
Received: by mail-pj1-x102d.google.com with SMTP id o12so1381727pjo.4
 for <grub-devel@gnu.org>; Thu, 15 Dec 2022 21:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:to:from:date:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4SEmk969bdFQB0f4cOXXK1EkLLCbpeF6EjJ+xy6JE6M=;
 b=T2izwVq4dqV7Xlb2aaTrLS+BWT/lqt3BoaJCkoTELa+9l0hbVlUS+PBEaoy+NXCXDg
 C7jfA5OJaS8q+0LIReF8TWgBitbvmB+MNDy8eGfA/ppl5WgA+NWFVKsZ2hnYfnfI7Pqn
 DaW/wIq+mtwQK40osU10rtk2sc3SPS3YaX7BmmEl1goq8xBQpAObWDm+kxgpCCDnNKes
 obx4MHO7o2tgopRpn81ccAo4HSkKr/aavIk8/ONO4GaQ62dd91A0W1idCiaIh56jfcE5
 UKuPDVQwbryNRp31DRVtolNd6B1YYmr9k35vSd1ATgKR1d5mj6wf9PMg+fbt+RLIozxA
 1/uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:to:from:date:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=4SEmk969bdFQB0f4cOXXK1EkLLCbpeF6EjJ+xy6JE6M=;
 b=5uHRhwWoqUgulGdDg43BAvp8Ylnjng4LBYiDVwCDygPvyhG285GlZTfdzY0isxF3Bk
 Gk/VX6UTRzXIIG7TsdUpmw1/3T96uNFV8B1q0UjBSLixGG5Hovtap9gGLrk47OpR7ent
 YIt/cP5lkOBWQ5QIYyYECQBldP03T8goWuqYfULSouVyFSVyqEQQqglJynmNFXuSMdcV
 0I+t8iwsmc3rTi87ZMMbA7a7yryw7+DuNFeOhvGxBR8zUopHcmBZDh5AeSmni0hxZG8Y
 8MLiIhHZWRKisQQyxtoad54obo1qzYOGe0JaS1HeGpDFeZJhpSNwWXmBf2Kr4mkLqs8K
 Qoug==
X-Gm-Message-State: ANoB5pkELZVa8T7FXuDsfiELlsizMd2XTXM1ewNYe/cwzOOfhovXZroI
 jzpZzFJwImFh/QuzfDu996agd2P9kZIW6N5M
X-Google-Smtp-Source: AA0mqf52XmBdQWzmI8QtpEzUrWB91bw6nK2tr2Oen8rzkkAOhE2WvdrEAl7YUEMybbcrv3UJb7foLA==
X-Received: by 2002:a17:90a:e608:b0:219:705e:67b2 with SMTP id
 j8-20020a17090ae60800b00219705e67b2mr32186718pjy.10.1671168192545; 
 Thu, 15 Dec 2022 21:23:12 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 b1-20020a17090a6ac100b002139459e121sm3956805pjm.27.2022.12.15.21.23.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Dec 2022 21:23:12 -0800 (PST)
Date: Thu, 15 Dec 2022 23:22:58 -0600
From: Glenn Washburn <development@efficientek.com>
To: "grub-devel @ gnu . org" <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] docs: Document extra arguments to chainloader on EFI
Message-ID: <20221215232258.7939b028@crass-HP-ZBook-15-G2>
In-Reply-To: <20221215210653.207151-1-development@efficientek.com>
References: <20221215210653.207151-1-development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102d.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 16 Dec 2022 05:23:22 -0000

I sent this before realizing that this was already in the EFI
chainload patch series and that that series is good (I previously
thought that it was the wrong way to fix the issue). So please ignore,
unless the EFI chainloader patch is not acceptable.

Glenn

On Thu, 15 Dec 2022 15:06:53 -0600
Glenn Washburn <development@efficientek.com> wrote:

> Extra arguments given to chainloader on EFI platforms will be sent to
> the chainloaded application. Also, minor edit in the chainloading
> section to note that chainloading can be a jump via the firmware and
> not necessarily in real mode (which does not exist on some
> achitectures).
> 
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  docs/grub.texi | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 1752fcb7db..536a0e7e37 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -979,7 +979,7 @@ invoke shutdown machinery.
>  Operating systems that do not support Multiboot and do not have
> specific support in GRUB (specific support is available for Linux,
> FreeBSD, NetBSD and OpenBSD) must be chain-loaded, which involves
> loading another boot -loader and jumping to it in real mode.
> +loader and jumping to it in real mode or via the firmware.
>  
>  The @command{chainloader} command (@pxref{chainloader}) is used to
> set this up.  It is normally also necessary to load some GRUB modules
> and set the @@ -4050,10 +4050,13 @@ a list of commands that could use
> more documentation: @node chainloader
>  @subsection chainloader
>  
> -@deffn Command chainloader [@option{--force}] file
> +@deffn Command chainloader [@option{--force}] file [args...]
>  Load @var{file} as a chain-loader. Like any other file loaded by the
>  filesystem code, it can use the blocklist notation (@pxref{Block list
>  syntax}) to grab the first sector of the current partition with
> @samp{+1}. +On EFI platforms, any arguments after @var{file} will be
> sent to the loaded +image.
> +
>  If you specify the option @option{--force}, then load @var{file}
> forcibly, whether it has a correct signature or not. This is required
> when you want to load a defective boot loader, such as SCO UnixWare
> 7.1.


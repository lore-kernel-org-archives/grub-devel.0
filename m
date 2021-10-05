Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mXc3Y-00017G-1m
	for mharc-grub-devel@gnu.org; Tue, 05 Oct 2021 00:27:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59164)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mXc3W-00016j-61
 for grub-devel@gnu.org; Tue, 05 Oct 2021 00:27:54 -0400
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833]:41541)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mXc3U-00006H-4b
 for grub-devel@gnu.org; Tue, 05 Oct 2021 00:27:53 -0400
Received: by mail-qt1-x833.google.com with SMTP id t2so1006813qtx.8
 for <grub-devel@gnu.org>; Mon, 04 Oct 2021 21:27:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=2UeOIxQGoTdHjFsJRefJjC3zJTRCbcl9LKcezp9hoFs=;
 b=ikyvqV8cBJmt2YwQBmdUY4o1Xrd359RQ2zm+lFU8LU6NaI6+QT90bhzFyN/TOkgpD1
 BCATiXImG+yTqhZZBhL82oAqTE6nyxyKnDGTxOUoKExQgrtQy8CDQ2Gn8SYFXhzWutk+
 oo36bIismHR2QvZO+DhHNinVQCyXYTr41O223cupucHypARzqGbSFE4ZoH7IbyhEJ/UV
 uB6IA8tBVV7nvOgO17JkczGEXshSMyHz+GvTxoKliIU9O4j8at1g8+dPsi625FUHMSAU
 c7i5ubuLoOeovFTFOE5rLpX7vjkt7WoaH6zvbD4Ms1KCegIrDm2fZ3CmjDf2ybpIZIWL
 Xk8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=2UeOIxQGoTdHjFsJRefJjC3zJTRCbcl9LKcezp9hoFs=;
 b=TtABozBW6foQttOI1L7VkUxzUZ2XB5D1kxD/kFOcFTpnov8SeC9DCV97Dj8uT8wosl
 4/lkglvtiUJVkWQSCrYiS/dJfIs3qe2PBCmoMItdBdvrdkxAzT/AFLgK20LwXwH5jKlF
 xzM+86DSrTAjDnZvtSgVxXitfaYRtyByweAR9UgFfZmytAkHjy1pdF0pTqF3s1VD5fSR
 QMvBq3kN8uM+ysPxh5F5RK0HPkyye8ug57ojEEaFYRZps35lP8N4lq+zoRMuvOTkjheC
 J+JU/2bjwprs/4WksPAwr8fkSzOm4MZanoBQe+DEv/3SJRZZpvmz55vYXxDgV4FtwUJG
 KwXQ==
X-Gm-Message-State: AOAM5306NlPnG7jDKbJeejqOnQwjXIH6aEFMscTQMCg5813CmUQRIwey
 /bYWhGmnMqDhsHEAYy3pq84bgsQE3qTxt+Yw
X-Google-Smtp-Source: ABdhPJyCchKvV5Lt6k3O6gSU+83cr4L5RSjsee6rAzTo2MWPyrU1vgFYALsnUP7mdcJRgLJP9kSDAw==
X-Received: by 2002:ac8:1e86:: with SMTP id c6mr17307668qtm.21.1633408070051; 
 Mon, 04 Oct 2021 21:27:50 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.11])
 by smtp.gmail.com with ESMTPSA id d9sm8739667qko.111.2021.10.04.21.27.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 04 Oct 2021 21:27:49 -0700 (PDT)
Date: Mon, 4 Oct 2021 23:27:44 -0500
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 08/10] grub-shell: Boot PowerPC using PMU instead of
 CUDA for power management
Message-ID: <20211004232744.0e915a2d@crass-HP-ZBook-15-G2>
In-Reply-To: <20210917230404.1587915-9-development@efficientek.com>
References: <20210917230404.1587915-1-development@efficientek.com>
 <20210917230404.1587915-9-development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=development@efficientek.com; helo=mail-qt1-x833.google.com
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
X-List-Received-Date: Tue, 05 Oct 2021 04:27:54 -0000

On Fri, 17 Sep 2021 23:04:02 +0000
Glenn Washburn <development@efficientek.com> wrote:

> At some point it looks like the defualt machine for qemu-system-ppc started
> using CUDA as a backend for power management. This causes the machine to
> throw an exception and not actually power down the VM[1]. Switching to PMU
> allows power downs and reboots to work as expceted.

As noted in the discussion on the qemu issue, this commit message is
not accurate. So I need to update the message, but the contents of the
patch will remain the same.

Glenn

> 
> [1] https://gitlab.com/qemu-project/qemu/-/issues/624
> 
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  tests/util/grub-shell.in | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> index 93e9f5148..5354d8678 100644
> --- a/tests/util/grub-shell.in
> +++ b/tests/util/grub-shell.in
> @@ -84,6 +84,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>  	serial_null="-serial null"
>  	netbootext=elf
>  	trim=1
> +	qemuopts="-M mac99,via=pmu $qemuopts"
>  	;;
>  
>      sparc64-ieee1275)


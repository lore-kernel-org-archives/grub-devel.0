Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEdVz-0001tD-EW
	for mharc-grub-devel@gnu.org; Mon, 31 Jan 2022 15:43:07 -0500
Received: from eggs.gnu.org ([209.51.188.92]:54402)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nEdVr-0001mh-RQ
 for grub-devel@gnu.org; Mon, 31 Jan 2022 15:43:03 -0500
Received: from [2607:f8b0:4864:20::82f] (port=40852
 helo=mail-qt1-x82f.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nEdVo-0001En-TY
 for grub-devel@gnu.org; Mon, 31 Jan 2022 15:42:59 -0500
Received: by mail-qt1-x82f.google.com with SMTP id v5so12574150qto.7
 for <grub-devel@gnu.org>; Mon, 31 Jan 2022 12:42:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=n4Fzb5fMrNSYub+k27N1BQlJ/zVg7+dkBTY7hJ9hksM=;
 b=oQkUVQ6WKPQUNPjEfxH8CSjmf8r4ggLJZkBYJ/60ACLT/G3favjyrh7E+PDMCndWBn
 hmPo8eKdVQDgu/4UnLY5+ngsK3aDiigisaOGZ2X+nf+Waeuv6fofNlBuroDcrDZ2AcTV
 yjgRJpAJEY0yYq1DxCb84/BY7wjuxOXbgaV1BCgx4Ob/tgnvToJkAM0OjNi3sFcypG7N
 hDXg4QQpgz5DDcieREpQq2YFGxAUiKrpLu7NjrW3v3TnC0cbAteaozteI0x0R8ryCaGI
 aHcsfzo6BYBbNl63rJLJIg5ZL5L4fWhSEDgUQ4SubLJ9pGx0u3aw4e1srE63awYehcJG
 J0Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=n4Fzb5fMrNSYub+k27N1BQlJ/zVg7+dkBTY7hJ9hksM=;
 b=mvvt4Ym3DAuGIKyN5C92ZxFg6kx0FVTj7tEI3j+1QdMwXNcxyO5mc8Fhz2vv4TuIY1
 iFU8pCWsXaiR+PsraGQDYYyyapJjtYBHtIovF+7uZCHLC+e9YUKFMAU14Rn9I6582MXC
 IDf6pKXjKkTVOU2lPC0UVzUAl8mMm6HWgFPLSsvYOHjkwp6KNUisSGyCEqSa2c89rhnQ
 4gFi1453GLdos7BWTBMxrPsw1gywjBFet1wPZZejpobXMtQ4+uQrOyo35pIx0bATYsQ9
 7ULN5PdRm96n0aHjjxAXKdRnbRjSDHXMguGVRDcAfA6KzONNo+tOXdLCgPR1BjRf5gVW
 wG0Q==
X-Gm-Message-State: AOAM531kGmZB2WXDQj6RG8WzaPJi4I94fQyNJMN74V/twpo/rDPoXmgN
 e6xtFaoIxh53WbMsndwY3eMHmsxwYePCwg==
X-Google-Smtp-Source: ABdhPJzh6eejTMCkF+oNhLT0gArV3hC3M6salssDecm/qzpZ4noI7zIMJT843Ps0saASv8vCf5zpYQ==
X-Received: by 2002:ac8:7f48:: with SMTP id g8mr16496088qtk.465.1643661763453; 
 Mon, 31 Jan 2022 12:42:43 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id s2sm8640952qks.60.2022.01.31.12.42.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 31 Jan 2022 12:42:43 -0800 (PST)
Date: Mon, 31 Jan 2022 14:40:18 -0600
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/2] Support plain encryption mode.
Message-ID: <20220131144018.7592f807@crass-HP-ZBook-15-G2>
In-Reply-To: <-gYg2fhNOHhD_BSgH0s5jno5SmqrQC7rpo6mu3cT1I0XzEv5SUsXeyONbFy4g_LouLwZSzn2s0dFhHvvVw9_HNpJPIRp1d3eZCBGXCJPD4g=@fomin.one>
References: <-gYg2fhNOHhD_BSgH0s5jno5SmqrQC7rpo6mu3cT1I0XzEv5SUsXeyONbFy4g_LouLwZSzn2s0dFhHvvVw9_HNpJPIRp1d3eZCBGXCJPD4g=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82f
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82f.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Mon, 31 Jan 2022 20:43:06 -0000

On Sun, 30 Jan 2022 19:40:37 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> This patch adds support for plain encryption mode (plain dm-crypt) via new
> module/command named 'plainmount'. This is an extension of previous patch
> (member of crypto enhancement patch series) sent to grub-devel by John Lane.
> The plain mode patch was fully reworked, the most important changes are:
> 
> 1. The code is rewritten as a separate 'plainmount' module and command. This
> change addresses several issues raised in previous patch discussion: complex
> implementation and expanding too much cryptomount parameter list. Plainmount
> module still depends on several functions in cryptodisk module just like LUKS,
> LUKS2 and geli modules. I tried to minimize link to cryptodisk, but some link
> is unavoidable.
> 
> 2. Plainmount now uses GPT partition unique UUID to point to exact partition.
> Plain mode does not have special header (as LUKS/LUKS2 does), so it does not
> have any UUID. Absence of UUID was key issue in discussions of original plain
> mode patch - without UUID any link like 'hdX,gptY' in grub.cfg can be broken
> in multiboot setup because hdX can map to different disks each boot.

So plain mount can only be used for volumes located on GPT partitions,
leaving out MBR or any other partitioning format, full-disk encryption,
and loopback file encryption. I think this is an undesirable and
unnecessary limitation.

Instead, I suggest assuming the user knows what they are doing in the
GRUB shell/script and letting them do it. This should not be allowed
when automatically generating the grub.cfg using GRUB user-space tools.
GRUB should fail to automagically install to a device hosted on a plain
encrypted container (unless perhaps an override is given). I suspect
that this is the default, but worth mentioning.

> 3. The patch brings support for keyfiles and using disk blocks as a keyfile.
> This functionality was added in cryptodisk module (and thus was available for
> plain mode) via other patch from 'crypto enhancement' patch series. Thus all
> features from original patch series are available in plainmount module (except
> detached header which is LUKS only feature and multiple password attempts which
> are undefined in plain mode). The patch also brings support for large blocks
> (1024/2048/4096 byte).
> 
> Some issues are still not resolved. Although the problem with UUID is solved,
> no changes were made in grub-install or grub-mkconfig. Currently user must
> manually edit grub.cfg to add plainmount command.

I think this is fine.

> Also, inserting plainmount
> in standalone grub does not work because plainmount needs crypto arguments.
> Theoretically they can be stored somewhere in efi core image - in this case
> plain mode can be fully supported like LUKS. Currently user must manually edit
> grub.cfg to use plainmount (or manually type in console). Still, this helps in
> some use cases (including some complex setup scenarios). Also, except opening
> plain mode encrypted disks plainmount command can decrypt LUKS volumes if
> master key is known.

On the next iteration of this patch series, please use --thread to git
format-patch and git send-email.

Glenn

> Maxim Fomin (2):
>   plainmount: Support decryption of devices encrypted in plain mode.
>   plainmount: Document new command syntax and options.
> 
>  docs/grub.texi              |  52 +++
>  grub-core/Makefile.core.def |   5 +
>  grub-core/disk/plainmount.c | 678 ++++++++++++++++++++++++++++++++++++
>  3 files changed, 735 insertions(+)
>  create mode 100644 grub-core/disk/plainmount.c
> 
> --
> 2.35.1
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


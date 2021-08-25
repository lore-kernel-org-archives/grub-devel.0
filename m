Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJ1yk-0003Lj-L9
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2021 19:06:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50198)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJ1yi-0003LW-MZ
 for grub-devel@gnu.org; Wed, 25 Aug 2021 19:06:40 -0400
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c]:41742)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJ1yg-00037B-SH
 for grub-devel@gnu.org; Wed, 25 Aug 2021 19:06:40 -0400
Received: by mail-qk1-x72c.google.com with SMTP id bk29so1284589qkb.8
 for <grub-devel@gnu.org>; Wed, 25 Aug 2021 16:06:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=YEk8nICQ0L0jM1ckFprhFMIWR2CP08GvIugoj4DZYuQ=;
 b=mMrXZ83Lod3JaubdtbKTpQpTWAfbqCEAQuAbLzcj4bx1SVC8xti5VQMY10cf5YEHVi
 N60iXYFzYs3GTNKYjry7wa2YHukeowBFZz7e5YEqCc5PjGLLLOELBLB7Tt6yR+s7ajuv
 4VFSrlURs43P7Y7PmuS1/V2lSRx8G+6OOaNULYF6AMtHyblUP617hk54imEni8OfE87q
 A1ydpuPJIFCvACFBG/6Xhua/0wAhVZ1BoElAsjqFonLjY+bQgu+26Tw6ooWBNW41VQ4x
 oIzW4cT5bArkM6E6abH2VB/krkRLtI3YAeEa/p+B5RFrxjqhnGJoSijzDOoLu4ra2RFh
 fIWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=YEk8nICQ0L0jM1ckFprhFMIWR2CP08GvIugoj4DZYuQ=;
 b=GuoV0Tfh12AxcsxylXAn+GOb1FO71SuJTJ54xFgiPUSDLBgf7kML0T8wU4CLpT7bpX
 mrmSHtwYl6IzG6PHGH80f8j/AqhOC4NmxZ77kEADWZoy3hBLx60ibW3XtZyxKdsNoEIP
 FwEmpgh21P/tB2xI62YBd1QSrtCCwrZ5gNYxNkodKTqvz21BeRgVjXDKVH6H9LogHT/w
 g3We5o2bCYNXlaDN1Yz4UA41eo6EKw2xl64ZHRIUteFmtTlcFX4qjRO7TaSkd6KE8WEl
 4LmclBLgwCwMGUQasswrn69ZJ3D17VlItcUiqZCe+UmVxbTZocqfEArbRVsXGpGPMS9W
 aKsg==
X-Gm-Message-State: AOAM53089eUXKfUYC64v7LbrjuaNLNo5uqSybLphxOARVWSbdkn//db1
 gAenHcjpzy3+U+Zy0HGalHM2YmPTNvwdfg==
X-Google-Smtp-Source: ABdhPJxu0vNhOrYJRcqEyapwhV1124QTOTkgmpZoQ6/JimuNXXXNlaErMn0Z/svq8toA6S5yd+H72Q==
X-Received: by 2002:a37:681:: with SMTP id 123mr982565qkg.53.1629932797352;
 Wed, 25 Aug 2021 16:06:37 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.11])
 by smtp.gmail.com with ESMTPSA id k186sm1133067qkd.47.2021.08.25.16.06.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Aug 2021 16:06:37 -0700 (PDT)
Date: Wed, 25 Aug 2021 18:06:30 -0500
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 00/12] Grub-shell improvements
Message-ID: <20210825180630.5378bb5c@crass-HP-ZBook-15-G2>
In-Reply-To: <cover.1617240986.git.development@efficientek.com>
References: <cover.1617240986.git.development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.8 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72c;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72c.google.com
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
X-List-Received-Date: Wed, 25 Aug 2021 23:06:41 -0000

Hi Daniel,

What are the chances this patch series can be reviewed in the near
future? Some feedback would be greatly appreciated. 

Glenn

On Wed, 31 Mar 2021 20:57:39 -0500
Glenn Washburn <development@efficientek.com> wrote:

> I've extracted this patch series from the GitLab CI patch series,
> which some minor modifications. Mostly these are improvements to
> grub-shell to facilitate debugging.
> 
> The only patch that might be considered a fix, as opposed to an
> improvement, would be patch #11, which fixes the issue where
> qemu-mips is given a non-existant machine type. And while this was
> discussed here on the list as a possible solution, I couldn't get the
> mips tests working, so I'm not sure it's the right fix.
> 
> Glenn
> 
> Glenn Washburn (12):
>   grub-shell: Allow specifying non-default trim line contents
>   grub-shell: Trim line should always be matched from the beginning of
>     the line
>   grub-shell: Only show grub-mkrescue output if it returns an error
>   grub-shell: Allow setting default timeout via
>     GRUB_SHELL_DEFAULT_TIMEOUT envvar
>   grub-shell: Put all generated files into working dir and use better
>     file names
>   grub-shell: Add grub output logfile with grub-shell --debug
>   grub-shell: Set exit status to qemu exit status
>   tests: Allow turning on shell tracing from environment variables
>   grub-shell: Add --verbose to mkrescue when $debug is greater than 2
>   grub-shell: Only turn on qemu head when large debug value is
> specified grub-shell: Use malta qemu-mips machine type instead off
> non-existant indy
>   grub-shell: Update qemu UEFI firmware names to be more generic
> 
>  tests/util/grub-fs-tester.in |  2 +
>  tests/util/grub-shell.in     | 89
> ++++++++++++++++++++++++------------ 2 files changed, 63
> insertions(+), 28 deletions(-)
> 


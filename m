Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q1U2K-000498-TU
	for mharc-grub-devel@gnu.org; Tue, 23 May 2023 11:34:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1q1U2J-00047J-SL
 for grub-devel@gnu.org; Tue, 23 May 2023 11:34:56 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1q1U2H-0002ur-Mb
 for grub-devel@gnu.org; Tue, 23 May 2023 11:34:55 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id C055060DB4
 for <grub-devel@gnu.org>; Tue, 23 May 2023 15:34:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F5B4C4339C
 for <grub-devel@gnu.org>; Tue, 23 May 2023 15:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1684856092;
 bh=rDko2lIqYsVPX98gjuOiOYKRzAxbYrdmidyDa4UQQHo=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=AGSRoUSXxDPH/EIjs9DQCa9yEsTg79kstpNun7//fpdbXwir0E0m6tX7BHJduNTz1
 9zAKsCOQa4G1i1NwnkWiivGR6QwP0j3MD0W/MTvJfxsTcC1z8WTBCHpEXffuBngBuR
 6y2Aa68a3VFNr4n6sNiqFNsvWHA3lXPYWcqlq8pAYQkmq1wefDn3kEl5Uhy9IDtK79
 9Bg0+3xhrm48pVOLXBzRPby08MTJ3EBadnwhtSMWAfqBLIP0ioIDS0V6HJPXL9yGn8
 SlaVUN0mJS5FkpVHeAMx3UJmywrW85dDkp9b3EN80ReQss2HB3R5G2Dgld5Sl6i8Bx
 k30mvzyQP/Qug==
Received: by mail-lf1-f54.google.com with SMTP id
 2adb3069b0e04-4f3b337e842so4659154e87.3
 for <grub-devel@gnu.org>; Tue, 23 May 2023 08:34:52 -0700 (PDT)
X-Gm-Message-State: AC+VfDwk+wExDQDS0C3sIJQ6hl+yl6u+2rf1kkhr/FGGIYFxoovFKkAr
 uqrHL8SR+4hj1d0GYywD9AzQQesHgJmeSwaqb94=
X-Google-Smtp-Source: ACHHUZ5YznF6ICYgGXECN9EOMt5w7RNc50ELgQ+XTq2dGHDauid4XP/C1pOnx9/MsBr9q3KtujCG3hmKPiw14HBr818=
X-Received: by 2002:ac2:4119:0:b0:4f3:7c24:1029 with SMTP id
 b25-20020ac24119000000b004f37c241029mr4258567lfi.60.1684856090025; Tue, 23
 May 2023 08:34:50 -0700 (PDT)
MIME-Version: 1.0
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-6-ardb@kernel.org>
In-Reply-To: <20230523153145.822782-6-ardb@kernel.org>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Tue, 23 May 2023 17:34:38 +0200
X-Gmail-Original-Message-ID: <CAMj1kXGmsozNPABeoncmhb5XTjuyrR_HUAvVZV47iMGxma11sQ@mail.gmail.com>
Message-ID: <CAMj1kXGmsozNPABeoncmhb5XTjuyrR_HUAvVZV47iMGxma11sQ@mail.gmail.com>
Subject: Re: [PATCH v4 5/5] efi: Use generic EFI loader for x86_64 and i386
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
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
X-List-Received-Date: Tue, 23 May 2023 15:34:56 -0000

On Tue, 23 May 2023 at 17:32, Ard Biesheuvel <ardb@kernel.org> wrote:
>
> Switch the x86 based EFI platform builds to the generic EFI loader,
> which exposes the initrd via the LoadFile2 protocol instead of the
> x86-specific setup header. This will launch the Linux kernel via its EFI
> stub, which performs its own initialization in the EFI boot services
> context before calling ExitBootServices() and performing the bare metal
> Linux boot.
>
> Given that only Linux kernel versions v5.8 and later support this initrd
> loading method, the existing x86 loader is retained as a fallback, which
> will also be used for Linux kernels built without the EFI stub. In this
> case, GRUB calls ExitBootServices() before entering the Linux kernel,
> and all EFI related information is provided to the kernel via struct
> boot_params in the setup header, as before.
>
> Note that this means that booting EFI stub kernels older than v5.8 is
> not supported even when not using an initrd at all. Also, the EFI
> handover protocol, which has no basis in the UEFI specification, is not
> implemented.
>
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

This patch needs the hunk below, which i failed to git add - apologies

--- a/grub-core/loader/efi/linux.c
+++ b/grub-core/loader/efi/linux.c
@@ -360,7 +360,7 @@ grub_cmd_initrd (grub_command_t cmd __attribute__
((unused)),
                 int argc, char *argv[])
 {
   int __attribute__ ((unused)) initrd_size, initrd_pages;
-  void *initrd_mem = NULL;
+  void *__attribute__ ((unused)) initrd_mem = NULL;
   grub_efi_boot_services_t *b = grub_efi_system_table->boot_services;
   grub_efi_status_t status;


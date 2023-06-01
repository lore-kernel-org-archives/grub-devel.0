Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q4coc-0002Tm-VA
	for mharc-grub-devel@gnu.org; Thu, 01 Jun 2023 03:33:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1q4coa-0002TS-MH
 for grub-devel@gnu.org; Thu, 01 Jun 2023 03:33:44 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1q4coY-0007iu-I4
 for grub-devel@gnu.org; Thu, 01 Jun 2023 03:33:44 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 3B621641ED
 for <grub-devel@gnu.org>; Thu,  1 Jun 2023 07:33:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF27C433A1
 for <grub-devel@gnu.org>; Thu,  1 Jun 2023 07:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1685604819;
 bh=uCB6filxnbKqpfX6hUN4D8875d6GXIBouNoxCu4/O0k=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=F2Ncw4t6iKfnPREUUrwRa1thBjb0g21q/4O0Zdg3v594AtkASDFmvOlIY5OLwFtXD
 GvhS8Aq+5wUT98sO/5PTrTSraDAXVoJaojb2mhtT512dOznW9vHX8R55lVPqqOP8nw
 24xwO/H5yAdv/hkPBJGzPLmmFzu+2u1X1snWESFJ9rhIxqVAj73bJ/FDn/bWVd8QaJ
 Lqi6TUCM/rIGJHfThaNXgDb5rFWaAUHj+GtbWRD5mM8D+0z7XqB/NbsdB9VJrnf0K8
 XtgsdFOo7j0yRdeQD94pEmWlpzocg1tCiaEPhyC92Z5ODPnysUx9G0mtrihNgDyzqD
 Ht7ludu/98/Cw==
Received: by mail-lj1-f180.google.com with SMTP id
 38308e7fff4ca-2af2e908163so6776051fa.2
 for <grub-devel@gnu.org>; Thu, 01 Jun 2023 00:33:39 -0700 (PDT)
X-Gm-Message-State: AC+VfDysy4v3pei166jvWGAT9ZS66ZBueNoH6QTaBjPvnHf6T/+4LdZa
 5IdPawuIf+wenyZmYcckSZS7bMO+0U3GyjXWMqA=
X-Google-Smtp-Source: ACHHUZ70vMg+dZeO6wcv2G8rbTnzYQwqKyOlaA2a7WGE+RmSRPBfZ0jltiJu9ndChH9/FTWtAxCLfeiVaBE3Jk+4ZBY=
X-Received: by 2002:a2e:b2c8:0:b0:2af:1adb:1726 with SMTP id
 8-20020a2eb2c8000000b002af1adb1726mr4215955ljz.38.1685604817598; Thu, 01 Jun
 2023 00:33:37 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1685592596.git.development@efficientek.com>
In-Reply-To: <cover.1685592596.git.development@efficientek.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 1 Jun 2023 09:33:25 +0200
X-Gmail-Original-Message-ID: <CAMj1kXEw5+L3MYiR9dt1rqBdRSgWNe4pePRgSYT1zfU36Zn7RQ@mail.gmail.com>
Message-ID: <CAMj1kXEw5+L3MYiR9dt1rqBdRSgWNe4pePRgSYT1zfU36Zn7RQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] EFI chainloader improvement
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.163,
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
X-List-Received-Date: Thu, 01 Jun 2023 07:33:44 -0000

On Thu, 1 Jun 2023 at 06:17, Glenn Washburn <development@efficientek.com> wrote:
>
> Changes since v1:
>  * Rebase onto latest master
>  * Change logic: The device path argument to image load changed back to the way
>    it was originally where the argument is set to the device path that $root
>    resolves to. If $root does not resolve or is not a device, the argument
>    will be NULL as allowed for in the spec. By setting $root to the device of
>    the chainloaded file, v1 behavior can be had. So this is more versatile
>    behavior.
>  * Minor rewording of metadata.
>
> This series improves the EFI chainloader. I've noticed for a while now that
> chainloading would fail when root=memdisk. It didn't really make sense because
> I was specifying the image to chainload as device+path, so why would it care
> about what my root was. But I noticed that if I changed the root to the device
> the image file was located on, then chainloading worked. The second patch
> fixes this by removing some previous assumptions that I don't believe are
> valid (eg. that LoadImage needs a valid device path).
>

I don't think it ultimately matters that much what the device path is
when you provide the image via buffer+size, but I will note that the
generic EFI linux loader handles this case by constructing a 'memory
mapped' device path (in grub_arch_efi_linux_boot_image()), which just
describes a range of memory.

However, given that the device path in question is not installed on a
handle, I'm not even sure whether creating that memory mapped device
path serves any purpose tbh.

So this approach seems perfectly reasonable to me.

Reviewed-by: Ard Biesheuvel <ardb@kernel.org>


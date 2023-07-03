Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qGIQf-0006h8-Lt
	for mharc-grub-devel@gnu.org; Mon, 03 Jul 2023 08:13:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qGIQX-0006eU-3a
 for grub-devel@gnu.org; Mon, 03 Jul 2023 08:13:10 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qGIQV-0006Q3-C6
 for grub-devel@gnu.org; Mon, 03 Jul 2023 08:13:08 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 4B63E60F12
 for <grub-devel@gnu.org>; Mon,  3 Jul 2023 12:12:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3562AC43391
 for <grub-devel@gnu.org>; Mon,  3 Jul 2023 12:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1688386378;
 bh=dLnbxx41BgRWH0W7fwN1p7vqpKDnEH+ezyWf/mE1Fdc=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=A0L4DQVBWcwQBTCC/k+FjXSCbTu4597XzKiazbnyvVWBIgtB08iQpJIcTX2lmu7DA
 rJLhCYAEBWtnUVRhEq5bKkStmfjZw9SWsHaEEe4LArz77ooKiZiakWMI+pdaDCLDJ1
 QVyu6vKh1EJfT2i2CcPa586OUxex+UU7XKwHsn8RNJbtoeg4ApbOoXV4uXETrgLhjB
 9x2ERZ2uE2xPAL9OX4hrnVfTm/XfgoBYOBL/YV/hDqcKmMEIoNiTvpg9maJA+e2Y93
 aMApKAd3l0CR4D94OhZjwBL8WN/kub0G7lDwLjr0dn0+ZtixNe2maBeNZuJeCKPuI8
 VQZltCB6bwCjA==
Received: by mail-lf1-f46.google.com with SMTP id
 2adb3069b0e04-4fba1288bbdso5375274e87.1
 for <grub-devel@gnu.org>; Mon, 03 Jul 2023 05:12:58 -0700 (PDT)
X-Gm-Message-State: ABy/qLajYxfNNLVq+0+wCGFCvteKaXZIEPtvdduda1dsKMkxmItilzmz
 t+ZGKANYd0EUSWMmAgUrq/I+haire37Mn/j4zLE=
X-Google-Smtp-Source: APBJJlEQS/Ogy/Yl8rQ4sqPIpzg1gt7g4pzRjkNerFql1czAMS2aZr0cCN1QiwVnR51JfF0MIcWNeWxB44skAW8R2SU=
X-Received: by 2002:a05:6512:2013:b0:4fa:b380:4c03 with SMTP id
 a19-20020a056512201300b004fab3804c03mr7187661lfb.56.1688386376185; Mon, 03
 Jul 2023 05:12:56 -0700 (PDT)
MIME-Version: 1.0
References: <20230630140215.13465-1-daniel.kiper@oracle.com>
In-Reply-To: <20230630140215.13465-1-daniel.kiper@oracle.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Mon, 3 Jul 2023 14:12:44 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFzC3RqsbTwMxm0asdZhd=XLOAc06-5BafdH0VRrks-bg@mail.gmail.com>
Message-ID: <CAMj1kXFzC3RqsbTwMxm0asdZhd=XLOAc06-5BafdH0VRrks-bg@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] efi: Secure Boot fixes
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, development@efficientek.com, 
 dimitri.ledkov@canonical.com, julian.klode@canonical.com, mjg59@srcf.ucam.org, 
 pjones@redhat.com, rshailu.yash@gmail.com, tobias.powalowski@googlemail.com, 
 thomas.frauendorfer@gmail.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 03 Jul 2023 12:13:10 -0000

On Fri, 30 Jun 2023 at 16:02, Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> Hi,
>
> Here are two fixes for Secure Boot issues reported recently. This version of
> patch set adds comment to shim_lock->verify() function prototype and updates
> patch #1 commit message as it was suggested by Glenn. Please review and test.
>
> Daniel
>
> Daniel Kiper (2):
>       efi: Drop __grub_efi_api attribute from shim_lock->verify() function
>       efi: Fallback to legacy mode if shim is loaded on x86 archs
>

For the series,

Reviewed-by: Ard Biesheuvel <ardb@kernel.org>


>  grub-core/kern/efi/sb.c      | 10 ++++++++++
>  grub-core/loader/efi/linux.c | 17 +++++++++++++++++
>  include/grub/efi/api.h       |  6 +++++-
>  include/grub/efi/sb.h        |  5 ++++-
>  4 files changed, 36 insertions(+), 2 deletions(-)
>


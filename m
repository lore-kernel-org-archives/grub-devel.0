Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qF8zv-0007I5-0B
	for mharc-grub-devel@gnu.org; Fri, 30 Jun 2023 03:56:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qF8zs-0007Hs-VG
 for grub-devel@gnu.org; Fri, 30 Jun 2023 03:56:53 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qF8zq-0005av-LM
 for grub-devel@gnu.org; Fri, 30 Jun 2023 03:56:52 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 11A9C616F5
 for <grub-devel@gnu.org>; Fri, 30 Jun 2023 07:56:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05AD2C433CC
 for <grub-devel@gnu.org>; Fri, 30 Jun 2023 07:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1688111808;
 bh=+Dnt5bpAG6cVCydIyQAiWnezZ6GXH8lILHhGuFR9WX0=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=jOnkWBMZms+nc/gkfpMZ8Mg3PbeFlJajANb7lM6GQJk3yKQSvjPThVr8IP1cCRp+5
 i4aVgoysWFL5H1hVeTJDoxNRCEsc9NKILdn8GibApNNCzVOfjqkPMpbsoeQ6x6OmVc
 JRpZcSL8Pb89+d2ED7EEwK8zvwOoJOpSmJqYj3+GgAeJRmNn/soGaUy7oi4/g48Gzd
 srEvEZ7lweTCHMYl9xMazgQI5pS3mQunTy6w6KKjiQJ2+PZ833+djJmX+GSDtuut4z
 /w/QN0HMp3PG0zuccv8SKp1oQiirVJIFsOKxLdpdLq5SCt52uWvrlBVHb+4STFHgK9
 CYXgt0EFFtKQA==
Received: by mail-lf1-f44.google.com with SMTP id
 2adb3069b0e04-4fba74870abso33128e87.0
 for <grub-devel@gnu.org>; Fri, 30 Jun 2023 00:56:47 -0700 (PDT)
X-Gm-Message-State: ABy/qLabmYakqVD4OeuAxm6fdOjREb0NCUBPSp5PWQM477bgc77XYq/x
 6C4Sdqy4UoVnE6EyQdL5mSCTsgvkSuD1sKi105s=
X-Google-Smtp-Source: APBJJlF6n6lQ4FdCviMgCP7LTNQC6woXyMcHSs6ED5FECiPjmzAmb29U0y5ZymC+sXurbh4zYtf0KnzxNYWD2JiB5D4=
X-Received: by 2002:a19:675a:0:b0:4f8:6d99:f4f3 with SMTP id
 e26-20020a19675a000000b004f86d99f4f3mr1479025lfj.52.1688111805899; Fri, 30
 Jun 2023 00:56:45 -0700 (PDT)
MIME-Version: 1.0
References: <20230629180232.1023-1-daniel.kiper@oracle.com>
 <20230629180232.1023-2-daniel.kiper@oracle.com>
 <20230629203517.786136fa@crass-HP-ZBook-15-G2>
In-Reply-To: <20230629203517.786136fa@crass-HP-ZBook-15-G2>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Fri, 30 Jun 2023 09:56:33 +0200
X-Gmail-Original-Message-ID: <CAMj1kXHeS2dxasmr4DxZD1iakCEEUGeYMRxs=Fv2Ebd2tRSHHw@mail.gmail.com>
Message-ID: <CAMj1kXHeS2dxasmr4DxZD1iakCEEUGeYMRxs=Fv2Ebd2tRSHHw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] efi: Drop __grub_efi_api attribute from
 shim_lock->verify() call
To: development@efficientek.com
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org, 
 dimitri.ledkov@canonical.com, julian.klode@canonical.com, mjg59@srcf.ucam.org, 
 pjones@redhat.com, rshailu.yash@gmail.com, tobias.powalowski@googlemail.com, 
 thomas.frauendorfer@gmail.com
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
X-List-Received-Date: Fri, 30 Jun 2023 07:56:53 -0000

On Fri, 30 Jun 2023 at 03:35, Glenn Washburn
<development@efficientek.com> wrote:
>
> On Thu, 29 Jun 2023 20:02:31 +0200
> Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> > ... because (surprisingly) it uses System V AMD64 ABI on x86-64
> > architecture...
> >
> > Fixes: 6a080b9cd (efi: Add calling convention annotation to all prototypes)
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > Acked-by: Ard Biesheuvel <ardb@kernel.org>
> > ---
> >  include/grub/efi/api.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> > index 16161e1f0..f3c50ed5d 100644
> > --- a/include/grub/efi/api.h
> > +++ b/include/grub/efi/api.h
> > @@ -1777,7 +1777,7 @@ typedef struct grub_efi_block_io grub_efi_block_io_t;
> >
> >  struct grub_efi_shim_lock_protocol
> >  {
> > -  grub_efi_status_t (__grub_efi_api *verify) (void *buffer, grub_uint32_t size);
> > +  grub_efi_status_t (*verify) (void *buffer, grub_uint32_t size);
>
> I would suggest adding a comment above this line, something like:
>
>   The shim_lock_protcol uses System V AMD64 ABI on x86-64 as specified
>   in __insert specification reference here__, unlike most UEFI protocol
>   methods, which use the MSABI calling convention.
>
> I may have some details wrong in the above, so change as needed. Also,
> I'm confused by your commit message. If this is only on x86-64, what
> about the other EFI architectures? This change's contents suggest it
> applies to all of them. Or is the shim lock protocol itself limited to
> x86-64 architectures?
>


Conceptually, it applies to all architectures. However, x86_64 is the
only architecture where the EFI calling convention deviates from the
Linux/SysV calling convention, which is what GRUB uses internally.

For this reason, __grub_efi_api expands to an empty string on non-x86
architectures (on 32-bit x86, it expands to regparm(0) but this should
be the default in any case)


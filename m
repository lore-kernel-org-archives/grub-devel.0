Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lGSRM-0001kO-SY
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2021 15:13:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34658)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lGSRH-0001js-BN
 for grub-devel@gnu.org; Sun, 28 Feb 2021 15:13:15 -0500
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c]:42640)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lGSRD-00054B-GF
 for grub-devel@gnu.org; Sun, 28 Feb 2021 15:13:14 -0500
Received: by mail-qk1-x72c.google.com with SMTP id z190so14598106qka.9
 for <grub-devel@gnu.org>; Sun, 28 Feb 2021 12:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=v4r4sorOna2eWs4Ep+9fF0uQ2ucy55M2ewOWTjFELYU=;
 b=drKwVgcZgBAEABKKtyTKt1bxX0KY5e2q7Pa8skK7dbtUgA6YXtD8KdKbf91xY88H6C
 FgDwZhOniS554a2fPjshj0WIieYZ9NTHLubsBMA/2me706MFbPKr9w3UcAHqN4Ogr4DY
 erKjIiDs7pM92TN1ZyTGKdIOpkUH6LJyBZWxzOZLy5+01OCF5t8ASA/0w7bN4wNHTS29
 jkIjeCZ2CeI/rzMQixZNHk0Pj+vgNL4m6aA/fDAtCd1d52VBgV1nqCMPmGG3mXxQA4mn
 Y0Cdo2jopUu9rJ+GnL54+1ftVeOE6A/jIchGsfj4fO5gHbTEnfcSqy1ywr71IQDL2C0R
 7/wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=v4r4sorOna2eWs4Ep+9fF0uQ2ucy55M2ewOWTjFELYU=;
 b=Mn3gvQIxlVIIA7/6lofkkEikJZsteBBvjQWUDdZB+kdC/QYP34xFBzVIAS3Fewoklg
 oVJ8aOpat0vYJ0Ird7EkG4DuQBOicmG4LKwhyl56gVgL22F6Rmor/EEPlLlA2I0TLIX7
 +RLXGoJuN+GO6oP8tOFuHMUlUTjn28hAjZSPxMXEJT7+eJT6+yJxSV1anbrOdkRVZ66U
 dW20FKtYWJ4LPlhH2JcFM53hcJGbahy6a7lyQeaf4BzpF05XKy3NMSEUd81dKzIqAiL+
 ga9lsAQR6cScpeoabd4Hdzy+I/1niJyyHkH1gUueueEmDCv8LfDSPwZs+NOcyOFryJjT
 d57g==
X-Gm-Message-State: AOAM533eaYOWHzzPJn9NdzFt/K6MAv0TgDpV8LKuhTGFxFJL7o2EqPqs
 ohF+n5bgzm9TTL4L2jPU56ikxg==
X-Google-Smtp-Source: ABdhPJyX7eGzYsrz9avzytNagDWW9lafvuGHYv/xhqdkM0TsVZJa23pRuAf/SeuPT32WV4NkIwdIOQ==
X-Received: by 2002:a37:a0d1:: with SMTP id j200mr5509445qke.426.1614543189395; 
 Sun, 28 Feb 2021 12:13:09 -0800 (PST)
Received: from crass-HP-ZBook-15-G2
 (47-218-208-29.bcstcmtk03.res.dyn.suddenlink.net. [47.218.208.29])
 by smtp.gmail.com with ESMTPSA id j11sm10163470qtk.63.2021.02.28.12.13.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 28 Feb 2021 12:13:09 -0800 (PST)
Date: Sun, 28 Feb 2021 14:13:06 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 10/13] error: Use format code PRIxGRUB_UINT64_T for
 64-bit arg in grub_error
Message-ID: <20210228141306.5a4e8f31@crass-HP-ZBook-15-G2>
In-Reply-To: <20210227114811.c76qgobduj7atkw7@tomti.i.net-space.pl>
References: <cover.1613700218.git.development@efficientek.com>
 <a79ba834de8031a4fb0c9cfa4068c463b3cf2796.1613700218.git.development@efficientek.com>
 <20210227114811.c76qgobduj7atkw7@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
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
X-List-Received-Date: Sun, 28 Feb 2021 20:13:16 -0000

On Sat, 27 Feb 2021 12:48:11 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Thu, Feb 18, 2021 at 08:47:11PM -0600, Glenn Washburn wrote:
> > The macro ELF_R_TYPE does not change the underlying type. Here its
> > argument is a 64-bit Elf64_Xword. Make sure the format code matches.
> >
> > For the riscv architecture, rel->r_info could be either Elf32_Xword
> > or Elf64_Xword depending on if 32 or 64-bit risc is being built. So
> > cast to 64-bit value regardless.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/efiemu/i386/loadcore64.c | 3 ++-
> >  grub-core/kern/arm64/dl.c          | 3 ++-
> >  grub-core/kern/ia64/dl.c           | 3 ++-
> >  grub-core/kern/riscv/dl.c          | 5 +++--
> >  grub-core/kern/sparc64/dl.c        | 3 ++-
> >  grub-core/kern/x86_64/dl.c         | 3 ++-
> >  6 files changed, 13 insertions(+), 7 deletions(-)
> >
> > diff --git a/grub-core/efiemu/i386/loadcore64.c
> > b/grub-core/efiemu/i386/loadcore64.c index 18facf47f..3e9a71cfd
> > 100644 --- a/grub-core/efiemu/i386/loadcore64.c
> > +++ b/grub-core/efiemu/i386/loadcore64.c
> > @@ -122,7 +122,8 @@ grub_arch_efiemu_relocate_symbols64
> > (grub_efiemu_segment_t segs, break;
> >  		  default:
> >  		    return grub_error
> > (GRUB_ERR_NOT_IMPLEMENTED_YET,
> > -				       N_("relocation 0x%x is not
> > implemented yet"),
> > +				       N_("relocation
> > 0x%"PRIxGRUB_UINT64_T
> 
> Next time please add space between '"' and PRIxGRUB_UINT64_T.
> I will fix this before committing.

Okay, hadn't noticed that rule. I'll see about adding a patch that
cleans that up in a few other places in the code too.

> > diff --git a/grub-core/kern/riscv/dl.c b/grub-core/kern/riscv/dl.c
> > index 6fb8385ef..77f5b7648 100644
> > --- a/grub-core/kern/riscv/dl.c
> > +++ b/grub-core/kern/riscv/dl.c
> > @@ -331,8 +331,9 @@ grub_arch_dl_relocate_symbols (grub_dl_t mod,
> > void *ehdr, break;
> >  	default:
> >  	  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> > -			     N_("relocation 0x%x is not
> > implemented yet"),
> > -			     ELF_R_TYPE (rel->r_info));
> > +			     N_("relocation 0x%"PRIxGRUB_UINT64_T
> > +				" is not implemented yet"),
> > +			     (grub_uint64_t)ELF_R_TYPE
> > (rel->r_info));
> 
> Missing space between "(grub_uint64_t)" and ELF_R_TYPE().

Hadn't noticed this rule. Grepping the source shows that it is super
common to not have a space after cast. Perhaps this would be good to
add to the developer documentation.

Glenn


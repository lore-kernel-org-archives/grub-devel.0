Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nDDNo-0006iO-JS
	for mharc-grub-devel@gnu.org; Thu, 27 Jan 2022 17:36:48 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52560)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nDDNn-0006iC-Ob
 for grub-devel@gnu.org; Thu, 27 Jan 2022 17:36:47 -0500
Received: from [2607:f8b0:4864:20::102b] (port=39637
 helo=mail-pj1-x102b.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nDDNl-0002uK-A5
 for grub-devel@gnu.org; Thu, 27 Jan 2022 17:36:47 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 s61-20020a17090a69c300b001b4d0427ea2so9172480pjj.4
 for <grub-devel@gnu.org>; Thu, 27 Jan 2022 14:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=QA91eK/8tiLW+Ta+/DhBUnC06Mzgr26kSGI14TSsFP0=;
 b=oP+W6toX8GbRzawGQ/2zeO7fNzAAVDkzwLC0bicyDSSRzqBRecyNxZJGAw7LV7K0fU
 g/hUrqPlavb+ANdOH6A4i+2/rRv8vRtZ2Yk/jKx+4E4i5VkGpJI2Ii3UGCAEVd9ncO4g
 F+RWsAVGRyotw5eP5qc1H6TWNU+LbIO79wLJ/W07KK91K0D36CEkHjLtBxdCrPfDM8yB
 Deh/hYHdMhFePdw72jNI4dZaiZRndIgyBFyLAQwtUhHR8q+GNfIvSpoTvqfvL4PnHQFF
 0dL3ElfMyoxm5eYihZXp1HKxotL9OvL0Mpp0zVINkRgM6envZHAteRX7s9Muph0mYPLU
 hHkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=QA91eK/8tiLW+Ta+/DhBUnC06Mzgr26kSGI14TSsFP0=;
 b=fEeoKDGrURK96w9NY+hT7UgugxQsWbx4ApDiItvSoX6Xtg2+S5tmx50GFrY8KaM5tm
 9H3vs9xpcYMm2Mrt9w3hhx73ftVVvFozz2Gno1/v5LTpeIjkb353ohQ+FGXp4xxULP43
 qYMd3Uc1iGxpvMztIo1lwzIRuTF5Sg91kS0LJc0LO1dDfH4oRDRPXRjB/WHS2rQNgcR/
 j/7Auc7zluAzF75m1S7Jh+poCaxqZgHsda+VPv86PhK3kmNghB3QjSheFDWLwUmsJRaX
 8S7Nv102rPz9qBdjk0DBDlXMr7+Oemh8l9swFzQSWIxjoVaF71Vvcl2WAXv7xEj9hSQQ
 67ag==
X-Gm-Message-State: AOAM532zzKvMBmVqmnMVxGBvbV2HUVs9H4rs5QvGgiy4LKHz41AwiR8q
 +3GoewrjYR/Yl7p220KNmP8atQ==
X-Google-Smtp-Source: ABdhPJz413IXQlS/C56Y2QPLj9o0QzE+ZKrAGPIVHrRorFDyxXM1NS98z0zSchTedG5RCS0gMr2FYg==
X-Received: by 2002:a17:902:7c02:: with SMTP id
 x2mr5079017pll.47.1643323003562; 
 Thu, 27 Jan 2022 14:36:43 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (yal.riseup.net. [199.58.83.9])
 by smtp.gmail.com with ESMTPSA id q9sm329821pjm.20.2022.01.27.14.36.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 27 Jan 2022 14:36:43 -0800 (PST)
Date: Thu, 27 Jan 2022 16:34:18 -0600
From: Glenn Washburn <development@efficientek.com>
To: Hernan Gatta
 <hegatta@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Cc: Hernan Gatta <hegatta@linux.microsoft.com>, The development of GNU GRUB
 <grub-devel@gnu.org>
Subject: Re: [PATCH 0/5] Automatic TPM Disk Unlock
Message-ID: <20220127163418.231f339b@crass-HP-ZBook-15-G2>
In-Reply-To: <f1da7cc5-fc8b-77dc-16af-8439e6a14580@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <1643033538-19024-1-git-send-email-hegatta@linux.microsoft.com>
 <20220125143013.6733fb78@crass-HP-ZBook-15-G2>
 <f1da7cc5-fc8b-77dc-16af-8439e6a14580@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::102b
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102b.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 27 Jan 2022 22:36:48 -0000

On Thu, 27 Jan 2022 06:03:21 -0800 (PST)
Hernan Gatta
<hegatta@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
wrote:

> 
> 
> On Tue, 25 Jan 2022, Glenn Washburn wrote:
> 
> > On Mon, 24 Jan 2022 06:12:13 -0800
> > Hernan Gatta <hegatta@linux.microsoft.com> wrote:
> >
> >> This patch series adds support for automatically unlocking fully-encrypted disks
> >> using a TPM 2.0.
> >>
> >> Currently, when GRUB encounters a fully-encrypted disk that it must access, its
> >> corresponding cryptodisk module (LUKS 1, LUKS2, or GELI) interactively prompts
> >> the user for a passphrase. An improvement to the boot process would be for GRUB
> >> to automatically retrieve the unlocking key for fully-encrypted disks from a
> >> protected location and to unlock these transparently. To this end, a TPM may be
> >> used to protect the unlocking key to a known-good state of the platform. Once
> >> the key is protected in this way, assuming that the platform remains
> >> trustworthy, GRUB can then utilize the TPM to release the key during boot and
> >> thus unlock fully-encrypted disks without user interaction. Such a model would
> >> not only be more convenient for end-users but also for virtual machines in cloud
> >> environments where no user is ever present.
> >>
> >> Design
> >> ------
> >>
> >> This patchset first adds a key protectors framework. This framework allows for
> >> key protector modules to register when loaded. A key protector is defined as a
> >> module that knows how to retrieve an unlocking key from a specific source. This
> >> patchset adds a single such key protector module that understands how to
> >> retrieve an unlocking key from a TPM 2.0 by unsealing a sealed key file via a
> >> Storage Root Key (SRK).
> >>
> >> Additionally, this patchset expands the cryptomount command to accept a key
> >> protector parameter. This parameter carries the information necessary to select
> >> and parameterize a key protector to be used to retrieve an unlocking key for the
> >> disk in question. That is, given an invocation of cryptomount to mount a
> >> specific disk (e.g., "cryptomount (hd0,gpt2)", "cryptomount -u UUID"), a key
> >> protector can be used to automatically retrieve an unlocking key without an
> >> interactive prompt.
> >>
> >> Lastly, this patchset also includes a new tool, grub-protect, that allows the
> >> user to seal a key file against a set of Platform Configuration Registers (PCRs)
> >> using an SRK. This sealed key file is expected to be stored in an unencrypted
> >> partition, such as the EFI System Partition (ESP), where GRUB can read it. The
> >> sealed key is then unsealed by the TPM2 key protector automatically, provided
> >> that the PCRs selected match on subsequent boots.
> >
> > This series should include a documentation patch at a minimum. I would
> > also like to see a QEMU test added. But it should use my cryptomount
> > test series, which hasn't made it to master yet. So this shouldn't be a
> > hard requirement. It would be nice for someone more familiar with
> > Secure boot and TPM to figure out how to get it working in QEMU so we/I
> > can easily add it to the tests. It looks like this should work with
> > the required software[1].
> >
> > Glenn
> >
> > [1] https://en.opensuse.org/Software_TPM_Emulator_For_QEMU
> >
> 
> Agreed. I wanted to get feedback on the feature as a whole first before 
> writing documentation for it since, I figured, the way it functions may 
> change as a result of your comments. Once we settle on how it should work 
> and, more importantly, on how a user might use it (I'm thinking of James' 
> comment on separating the cryptomount command from the configuration of a 
> key protector), then I'll add documentation.

Works for me.

> With respect to your comment about adding tests, it should indeed be 
> possible to test this using QEMU and a software TPM such as swtpm. I'm 
> happy to take a look at that.
> 
> Would it be alright for me to submit a patch series for tests 
> separately from this series?

I prefer strongly suggesting patches for testing be included in the
patch series for new features they test. To my knowledge, this isn't
something that has been stressed much for GRUB in the past, but I would
like to change that. And having said that, I don't think it need be
applied so strenuously for new features for cryptomount because the
infrastructure for testing cryptomount isn't fully baked (IMO). I've
got some patches to help address that, but they aren't the priority for
reviewing at the moment (but hopefully will become more so after the
detached headers patch series goes through). So yes, I think a separate
patch series would be fine.

As for implementation, ideally it would be leveraging my
"cryptomont-test" patch series, for which I'll need to submit an updated
version. I should do that soon. I'm also open to other ideas on the
implementation.

Glenn

> >>
> >> Signed-off-by: Hernan Gatta <hegatta@linux.microsoft.com>
> >>
> >> Hernan Gatta (5):
> >>   protectors: Add key protectors framework
> >>   tpm2: Add TPM Software Stack (TSS)
> >>   protectors: Add TPM2 Key Protector
> >>   cryptodisk: Support key protectors
> >>   util/grub-protect: Add new tool
> >>
> >>  .gitignore                             |    1 +
> >>  Makefile.util.def                      |   17 +
> >>  configure.ac                           |    1 +
> >>  grub-core/Makefile.am                  |    1 +
> >>  grub-core/Makefile.core.def            |   10 +
> >>  grub-core/disk/cryptodisk.c            |   21 +-
> >>  grub-core/kern/protectors.c            |   98 +++
> >>  grub-core/tpm2/buffer.c                |  145 ++++
> >>  grub-core/tpm2/module.c                |  742 ++++++++++++++++++
> >>  grub-core/tpm2/mu.c                    |  807 +++++++++++++++++++
> >>  grub-core/tpm2/tcg2.c                  |  143 ++++
> >>  grub-core/tpm2/tpm2.c                  |  711 +++++++++++++++++
> >>  include/grub/protector.h               |   55 ++
> >>  include/grub/tpm2/buffer.h             |   65 ++
> >>  include/grub/tpm2/internal/functions.h |  117 +++
> >>  include/grub/tpm2/internal/structs.h   |  675 ++++++++++++++++
> >>  include/grub/tpm2/internal/types.h     |  372 +++++++++
> >>  include/grub/tpm2/mu.h                 |  292 +++++++
> >>  include/grub/tpm2/tcg2.h               |   34 +
> >>  include/grub/tpm2/tpm2.h               |   38 +
> >>  util/grub-protect.c                    | 1344 ++++++++++++++++++++++++++++++++
> >>  21 files changed, 5688 insertions(+), 1 deletion(-)
> >>  create mode 100644 grub-core/kern/protectors.c
> >>  create mode 100644 grub-core/tpm2/buffer.c
> >>  create mode 100644 grub-core/tpm2/module.c
> >>  create mode 100644 grub-core/tpm2/mu.c
> >>  create mode 100644 grub-core/tpm2/tcg2.c
> >>  create mode 100644 grub-core/tpm2/tpm2.c
> >>  create mode 100644 include/grub/protector.h
> >>  create mode 100644 include/grub/tpm2/buffer.h
> >>  create mode 100644 include/grub/tpm2/internal/functions.h
> >>  create mode 100644 include/grub/tpm2/internal/structs.h
> >>  create mode 100644 include/grub/tpm2/internal/types.h
> >>  create mode 100644 include/grub/tpm2/mu.h
> >>  create mode 100644 include/grub/tpm2/tcg2.h
> >>  create mode 100644 include/grub/tpm2/tpm2.h
> >>  create mode 100644 util/grub-protect.c
> >>
> >
> 
> Thank you,
> Hernan


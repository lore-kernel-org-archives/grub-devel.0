Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pZG1G-0004vC-BV
	for mharc-grub-devel@gnu.org; Mon, 06 Mar 2023 13:57:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1pZG1E-0004uW-LB
 for grub-devel@gnu.org; Mon, 06 Mar 2023 13:57:08 -0500
Received: from mail-pl1-x644.google.com ([2607:f8b0:4864:20::644])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1pZG1C-0002mg-GH
 for grub-devel@gnu.org; Mon, 06 Mar 2023 13:57:08 -0500
Received: by mail-pl1-x644.google.com with SMTP id v11so11500984plz.8
 for <grub-devel@gnu.org>; Mon, 06 Mar 2023 10:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=atishpatra.org; s=google; t=1678129024;
 h=cc:to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=m81B0fLNL9EoUBnpPXmPfOXZ0KBMXg1b5Qo/dGCZ0x4=;
 b=Z9zEDOvxfK37F+5XnUtXSBnDL3DxZ/ftcNvAhc1DZl0SQwY1ojzY7pZZWIIsc9WIOp
 qRjG++ROt8vhLcbBIzeebXnRj2eXHUGgmWJNf8UO8N8j8g1mLCBNenAThRVCU9/s4XFP
 w5WfDIKQ5rsVE73oX5BdR2SI2IGsiWgeQBI5A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1678129024;
 h=cc:to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=m81B0fLNL9EoUBnpPXmPfOXZ0KBMXg1b5Qo/dGCZ0x4=;
 b=M5fFq5h6aAPpNsi3Ku2X9qX7q1X3G8eRlqjlSB3MbqMTXOOXNgq3iCX3lDISeTU2WX
 UV+yoTGtPur62gITOdvYHzlbjuxJTPRFLFnJUP7DQHKJvlxMKIJnev1WLAlfyZA03Gbt
 6zXrKCsECA3/6mjWR24iE4U4ZqUusOl83A0TlMC2D0VcdR3LEb7yO9DJ+6BomjL0lXHI
 zbrGMoZOs17EhI8kHNhyJzy5TjwBlvO0FHooA3dpzUsn5Pk1pHI0GHQLiA2KL5Eq0RJL
 xSvGnAQtlK9BOgsA6KAlzD2LQrd1JHWeRalJkMwF78LhLvZpuPfBpOg64tpKS+5vwYS4
 Hqtg==
X-Gm-Message-State: AO0yUKVL3t/oDLldJht9xJSWJMNDx6+IhrEdLhSYgSfkfqjjnOg1RSqr
 g7JMtpl7ZeImWHDddCps+kEGwIvrXn9CsrPP/C4jzOxOIzNkHikvmg/gRIA=
X-Google-Smtp-Source: AK7set9vow7QqpeNkI36UPQnzGn0FtVrCJaVBz/VUFHyerCzJ10uHZc/z+q2Nc1kIMjTdYQ7J4s8OSBkKCeKisT/s5M=
X-Received: by 2002:a17:902:f782:b0:19d:13d2:550c with SMTP id
 q2-20020a170902f78200b0019d13d2550cmr4651438pln.10.1678129023870; Mon, 06 Mar
 2023 10:57:03 -0800 (PST)
MIME-Version: 1.0
From: Atish Patra <atishp@atishpatra.org>
Date: Mon, 6 Mar 2023 10:56:52 -0800
Message-ID: <CAOnJCUL9uM3hkALn5c=0cayTzwP6qZY-ESjW1WX+xZQCPiLnEA@mail.gmail.com>
Subject: strange grub error on ARM64
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::644;
 envelope-from=atishp@atishpatra.org; helo=mail-pl1-x644.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 06 Mar 2023 18:57:09 -0000

Hi,
I am working on a cross-architecture cleanup series that removes the
arch specific headers from RISC-V, ARM, ARM64 and unifies the linux
loader on ARM64 & Linux.

The v7 version can be found here.
https://lists.gnu.org/archive/html/grub-devel/2023-02/msg00046.html

It had a few bugs which are fixed and can be found here.

Here are the patches
https://github.com/atishp04/grub/commits/riscv_uefi_v8

Anybody with ARM64 and/or test setup: Can you please do a quick test
to see if you see similar or any other failure ?

I noticed a very strange error during ARM64 testing. I have probably
done something stupid during the grub build
as I can reproduce this with upstream grub as well.

I was trying to boot an OpenSuse image in qemu virt machine for ARM64 as per
the instructions[1]. The stock grub image works fine however my custom
build fails to boot
and drops to the grub command line. It seems the grub detects the disk
but doesn't read the root partition correctly on my cross-compiled image.
It has one additional directory ("@") which I don't see when I mount
the disk. it doesn't list any files as well.
============= Cross compiled grub image =====================
grub> ls -l (hd0,gpt3)/
DIR          20230302080325 @/

grub> ls -l (hd0,gpt3)/@/
DIR          20230302080326 boot/
DIR         srv/
DIR          20230302080326 usr/
DIR         opt/
DIR          20230302080326 home/
DIR         var/
DIR         tmp/
DIR         root/

grub> ls -l (hd0,gpt3)/@/boot/
DIR          20230302080326 grub2/

grub>
============= Stock grub image from the OpenSuse image=====================
grub> ls (hd0,gpt3)/
dev/ run/ boot/ config.partids lib sbin srv/ usr/ opt/ config.bootoptions lib64
.snapshots/ bin home/ etc/ var/ tmp/ sys/ mnt/ proc/ root/

The same build steps works fine for RISC-V for OpenSuse image though.
However, I couldn't figure out what it was. Any help is appreciated.

[1] https://en.opensuse.org/openSUSE:AArch64

-- 
Regards,
Atish


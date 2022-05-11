Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nooD8-0005qv-En
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 11:25:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58988)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nooD6-0005qj-Qi
 for grub-devel@gnu.org; Wed, 11 May 2022 11:25:08 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f]:45811)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nooD5-0007XV-5H
 for grub-devel@gnu.org; Wed, 11 May 2022 11:25:08 -0400
Received: by mail-lj1-x22f.google.com with SMTP id bx33so3033381ljb.12
 for <grub-devel@gnu.org>; Wed, 11 May 2022 08:25:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20210112.gappssmtp.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=xpxLeBFpj8tmo9927dFy7xas/4cCanElhMQaPjoILSM=;
 b=VIrDZ5jbJF37POqF7x4b11OFyF1zt5V4UjiSCWSwkYxlo5u9FtdKxWefZE29CrXTFK
 8TtgStBvSidTXdySAAFOlb/0hUUI8oDlc+xu+TFXfRLZSqzIz/dQjvADicvcbF1n5KHA
 nzRdRLr65dNkAWU/rysxUj2zGL9jKz9jQGqMcGbRUqSOjniCXDxtt9/HAIuUKIhJTdiJ
 1Ey2zypcVjiOEiQwl2Cu90P9+0zbBI3SipQGwex3w+EvJN0hNSXXuXydVPRjAlex8UEY
 izMAQSiDWvHapRJ7wewz5OtPX5nSYmtFD2wTR1LMDhhFGgANjxpyv4wS/nW6TAFELOv+
 mWoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=xpxLeBFpj8tmo9927dFy7xas/4cCanElhMQaPjoILSM=;
 b=b9cLjjjtpI3F+nzN9EVW2unvmsoJKL1B4nkn6RTBHd7DEzcZSdWls7P/n9mor0vRGK
 gN9dypNZkhIA/VhsmXGFKElFyWGX/C7QBBDrvC+33ZvIxTSCkW113FStN4uf9K1kBVGt
 8tt8LoDFucJjg8U9Sj8poOU6uBQDlOcAp05juqg8VhhfNNaKA4dhJFOCsw1W14PzjkvL
 6c2nltNaDtq7hpcUrJullo6o9nVML2fuN0RCDnJ2LV9BM52PQG0qv6hNALX1p7E0AQ4r
 EYOOrkY+8yYS10IfWLzn1tB/eTYLOoOfed7oKvm7jeXskcTrFV+qpPbSYaFzpUnifptb
 EusA==
X-Gm-Message-State: AOAM532lJ5Cr5P33Ali156YroFuszch/bI42rtCRn+9IF4q+4K5I1vAh
 VY9z95dXKJFiAck2jTOnswNzbbiw8LjtGI4raU9UP3ZPwZA5BiSAupM=
X-Google-Smtp-Source: ABdhPJwjrPPrcmyIfJMn3GVWnQt8kbhBtc76xmh+wAG05xChNuKSx/vMUFvsWY3/NJRB9P6X2F2XLDVog8KkZ897XUQ=
X-Received: by 2002:a2e:b98b:0:b0:24f:1b64:a7b7 with SMTP id
 p11-20020a2eb98b000000b0024f1b64a7b7mr17449376ljp.331.1652282705246; Wed, 11
 May 2022 08:25:05 -0700 (PDT)
MIME-Version: 1.0
From: Chris Murphy <lists@colorremedies.com>
Date: Wed, 11 May 2022 11:24:49 -0400
Message-ID: <CAJCQCtR3-kvx7NhzQBArueZcu2a0fOBwcCeqbJ2A2Mb-GvKkjg@mail.gmail.com>
Subject: multibooting Linux distros with UEFI Secure Boot
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=chris@colorremedies.com; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 11 May 2022 15:25:09 -0000

Hi,

A given NVRAM entry points to a particular distro shim+GRUB, and it's
not possible to use either chainloader or configfile to forward to
another distro's GRUB. If GRUB wants to support the multiboot Linux
case, it needs some way of discovering other distro's shim+GRUB comb
in NVRAM and on the EFI system volume, to populate the GRUB menu. And
then the user can select that distro in the GRUB menu, which causes
GRUB to use --bootnext to do a one-time boot using that UEFI boot
entry, thus loading that distro's signed shim+GRUB combo.

Or, is this just not a priority for the foreseeable future, and users
will have to use the UEFI firmware's built-in boot manager for this
use case?


This seems related to thread: "How to boot Windows when Bitlocker
enabled with key sealed in TPM External"
https://lists.gnu.org/archive/html/grub-devel/2022-02/msg00072.html

Thanks,

-- 
Chris Murphy


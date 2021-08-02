Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mAYYq-0004fB-1y
	for mharc-grub-devel@gnu.org; Mon, 02 Aug 2021 10:04:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60708)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mAXZ5-0005jk-AQ
 for grub-devel@gnu.org; Mon, 02 Aug 2021 09:01:07 -0400
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121]:33342)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mAXYy-0008BV-Va
 for grub-devel@gnu.org; Mon, 02 Aug 2021 09:01:06 -0400
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPS id B4D9B3F102
 for <grub-devel@gnu.org>; Mon,  2 Aug 2021 13:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1627909256;
 bh=1dNWCPj7s//89Sw0dRdwwHlU9LUVK0539me7I08Ua3E=;
 h=Subject:To:Cc:References:From:Message-ID:Date:MIME-Version:
 In-Reply-To:Content-Type;
 b=UxNspvaLUZJB5oXVd4rn2q7lpddx6SQCG89LmEwPR3Aoz/MIqIpEjxyOPLyFIWn1h
 Iiuzw5zmQNbuiAXrsm71Aq8F1flD3OokKLC8b+YSUB0Y40NkxLDdMZ3Y+G2pjSkSNV
 dinamea7iUQt9eo9D7dFs3Ps6v508JN9OCVoKge1w7rzi164OjpLcbh8hTR904fR9v
 NWhEGximHxlg5hfajSq+fjhpC0R15Ex3c9D07qUkrq6rAJnFizDxXBMVDbsA765c/O
 3m6BUeGyj9B48ZGZPHQJGvQJ9Cc5Ks1BYpO+zpKdCaVLjtdkaBuYYQk5zR9nt3/dir
 7l8dxBwv+ocsw==
Received: by mail-wr1-f69.google.com with SMTP id
 n6-20020a5d67c60000b0290153b1422916so6457584wrw.2
 for <grub-devel@gnu.org>; Mon, 02 Aug 2021 06:00:56 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=1dNWCPj7s//89Sw0dRdwwHlU9LUVK0539me7I08Ua3E=;
 b=tUeyzq7P2AHKqGrLg7H759sla5L/i5T5CguJ1pKQ9bgC6Fb2iRfnd8EWJGyF0UhW/4
 BIa/LJ8tVFeMddlkgKkkuXkOFxBDEcoDhkZy6YDbsOFdnGH+kDunmvY5dh2EQt4JfhIT
 +DFEEeDQ1o8Xn/v4Ng0o0WiUySMbCW3TNF+xGv+uOqP/eSoGEskFPtRv78M9UfP8pb0Y
 /5UCFkw43FqaU3HztV/Yk1UCWL7ZQLCj1VszAR+I0SuPjuwRxuDj5mD+lvg7S1PXdxT4
 Qhv2BrRsVfB3iXjzDiWQTnUWZ+2ZC4zz7OxoSi/gUoi/ncUh/mYaKjEKfcdxfWxhI34i
 xW1Q==
X-Gm-Message-State: AOAM533cHYQdFhWe/CUyC01M0qzVbIm9UNhX+pH+tUHeYMZTwImgwkEt
 kRTuQrgxIRKHypa1HrihzrDSyiYUlqiZBSr6O0+MUe9Qa9UmTXCop+FvoGqAdGhrfZkbT7cs2xf
 OfMYkQ+eqzzrg8rWIc1isxue9TMCY
X-Received: by 2002:adf:ed45:: with SMTP id u5mr17515041wro.203.1627909256371; 
 Mon, 02 Aug 2021 06:00:56 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJwDUHXKiR5plgXOc33z+SE4O0E0B0P6KirELIluPZ6ZSsl48aECBH6touigLV2evviZMSTLsQ==
X-Received: by 2002:adf:ed45:: with SMTP id u5mr17515019wro.203.1627909256153; 
 Mon, 02 Aug 2021 06:00:56 -0700 (PDT)
Received: from [192.168.123.55] (ip-88-152-144-157.hsi03.unitymediagroup.de.
 [88.152.144.157])
 by smtp.gmail.com with ESMTPSA id c2sm11269971wrs.60.2021.08.02.06.00.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 02 Aug 2021 06:00:55 -0700 (PDT)
Subject: Re: [PATCH 0/2] efi: device tree fix-up
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif@nuviainc.com>, Grant Likely <grant.likely@arm.com>,
 grub-devel@gnu.org, Heinrich Schuchardt <xypron.glpk@gmx.de>
References: <20210204131558.1048-1-xypron.glpk@gmx.de>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Message-ID: <175518e1-9d7a-0f69-41c7-042ba55bf87d@canonical.com>
Date: Mon, 2 Aug 2021 15:00:55 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <20210204131558.1048-1-xypron.glpk@gmx.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 02 Aug 2021 10:04:54 -0400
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
X-List-Received-Date: Mon, 02 Aug 2021 13:01:07 -0000

Hello Daniel,

I sent this series when you were in the middle of getting GRUB-2.06 out. 
Unfortunately I did not see any feedback yet. Could you, please, share 
your thoughts.

Best regards

Heinrich

On 04.02.21 14:15, Heinrich Schuchardt wrote:
> Operating systems need a description of the hardware. This description can
> either be supplied via ACPI tables or via device-trees. On the ARM
> architecture ACPI tables are not avaialable for most devices.
> 
> In an ideal world device-trees would be defined once by the hardware
> manufacturer and would not be subject to change.
> 
> In reality device-trees or subject to frequent changes. Linux has a long
> record of breaking forward and backwards compatibility between device-
> trees and the kernel. So for booting it is wise to use the specific device-
> tree that comes with the operation system. This requires reading the
> device-tree from file.
> 
> One approach is to leave loading the device-tree file to the firmware. This
> works fine if the firmware is loading the triple of kernel, initrd, and
> device-tree. This is what Debian does with the flash-kernel package. It
> provides a boot script for U-Boot that loads the most recent kernel,
> initrd, and device-tree.
> 
> Before passing the device-tree to the operating as an EFI configuration
> table the firmware goes through the following steps:
> 
> * Fix-ups are applied to the device-tree. Examples of the changes include
>    the memory size and the RISC-V boot hart. Without the changes the
>    operating system may not boot at all or crash later.
> 
> * Memory reservations are added to the memory map according to the
>    /reserved-memory node and the memory reservation block of the
>    device-tree. Without these reservations the operating system may crash.
> 
> When using GRUB it is not known beforehand which operating system the user
> will choose. To guarantee compatibility with the operating system GRUB has
> to take control of the device-tree loading.
> 
> GRUB has a devicetree command to load a device-tree which is then passed as
> EFI configuration table to the operating systems. But GRUB lacks the
> information needed to apply fix-ups to the device-tree. Further memory
> reservations are not executed.
> 
> What is needed is to pass the device-tree loaded by GRUB via the
> devicetree command to the firmware to execute fix-ups and memory
> reservations.
> 
> U-Boot v2020.04-rc1 provides an EFI protocol for this purpose which has
> been defined in the EFI_DT_FIXUP_PROTOCOL specification [1].
> 
> With the first patch in the series the devicetree command is enhanced. It
> checks if an instance of the EFI_DT_FIXUP_PROTOCOL is available. If yes,
> the Fixup() method of the protocol is called when the boot command is
> invoked. The fixed-up device-tree is passed to the operating system as
> EFI configuration table.
> 
> The second patch adjusts the 10_linux template for grub-mkconfig. If
> GRUB_LOAD_DEVICETREE=true in /etc/default/grub, it looks for file
> dtb-${version} matching the Linux version. If the file (or file dtb as
> fallback) is found, a devicetree command is added to grub.cfg.
> 
> [1] EFI_DT_FIXUP_PROTOCOL specification
>      https://github.com/U-Boot-EFI/EFI_DT_FIXUP_PROTOCOL
> 
> Heinrich Schuchardt (2):
>    efi: EFI Device Tree Fixup Protocol
>    10_linux: support loading device trees
> 
>   docs/grub.texi             |  6 ++++++
>   grub-core/loader/efi/fdt.c | 35 ++++++++++++++++++++++++++++++++++-
>   include/grub/efi/api.h     | 22 ++++++++++++++++++++++
>   util/grub-mkconfig.in      |  1 +
>   util/grub.d/10_linux.in    | 23 +++++++++++++++++++++++
>   5 files changed, 86 insertions(+), 1 deletion(-)
> 
> --
> 2.30.0
> 


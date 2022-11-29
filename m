Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p06kh-0002df-BG
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2022 14:58:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quic_llindhol@quicinc.com>)
 id 1p06kf-0002dM-P3
 for grub-devel@gnu.org; Tue, 29 Nov 2022 14:58:45 -0500
Received: from alexa-out-sd-02.qualcomm.com ([199.106.114.39])
 by eggs.gnu.org with esmtps (TLS1.2:RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <quic_llindhol@quicinc.com>)
 id 1p06kd-0000S9-Vr
 for grub-devel@gnu.org; Tue, 29 Nov 2022 14:58:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=quicinc.com; i=@quicinc.com; q=dns/txt; s=qcdkim;
 t=1669751923; x=1701287923;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=9mbqdp9hpn1LeykbX4gLaUBDs/wJs1CqmMtHBoaePYU=;
 b=p2Jb2cHolTO9hNTNLMje8DMP/nVT4RBR3upW9Mngq72Ek7d3Gugg118u
 yLoE/5l85cXfS206fw2i5cPQpBjx4by/c2K9GXSE4k98X+CdtXDtD1oIP
 R2H9GbJDLXAoesEBpGZaOf2/qjowg4bsQzi4sb3AP5dTIWAP+avuDGsC4 w=;
Received: from unknown (HELO ironmsg04-sd.qualcomm.com) ([10.53.140.144])
 by alexa-out-sd-02.qualcomm.com with ESMTP; 29 Nov 2022 11:58:40 -0800
X-QCInternal: smtphost
Received: from nasanex01c.na.qualcomm.com ([10.45.79.139])
 by ironmsg04-sd.qualcomm.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2022 11:58:35 -0800
Received: from qc-i7.hemma.eciton.net (10.80.80.8) by
 nasanex01c.na.qualcomm.com (10.45.79.139) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.986.36; Tue, 29 Nov 2022 11:58:33 -0800
Date: Tue, 29 Nov 2022 19:58:31 +0000
From: Leif Lindholm <quic_llindhol@quicinc.com>
To: Ard Biesheuvel <ardb@kernel.org>
CC: <linux-efi@vger.kernel.org>, <grub-devel@gnu.org>, Huacai Chen
 <chenhuacai@kernel.org>, Atish Patra <atishp@rivosinc.com>, Heinrich
 Schuchardt <heinrich.schuchardt@canonical.com>, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 0/2] efi: Add generic magic number in header
Message-ID: <Y4ZkZ0KmtjuV/cUQ@qc-i7.hemma.eciton.net>
References: <20221129175616.2089294-1-ardb@kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20221129175616.2089294-1-ardb@kernel.org>
X-Originating-IP: [10.80.80.8]
X-ClientProxiedBy: nasanex01a.na.qualcomm.com (10.52.223.231) To
 nasanex01c.na.qualcomm.com (10.45.79.139)
Received-SPF: pass client-ip=199.106.114.39;
 envelope-from=quic_llindhol@quicinc.com; helo=alexa-out-sd-02.qualcomm.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 29 Nov 2022 19:58:46 -0000

On Tue, Nov 29, 2022 at 18:56:14 +0100, Ard Biesheuvel wrote:
> This is a minimal respin of the RFC patch I sent out a few week ago. No
> changes were applied except the /0x30/0x38 typo fix and some additional
> wording in the commit log. I also added a patch to make the command line
> initrd loader always built-in.
> 
> The purpose of all of this is to create *and document* a common baseline
> for EFI booting of Linux. (I know I promised some documentation myself,
> but I simply don't have time for that, so if anyone feels so inclined,
> please go ahead).
> 
> The idea is that EFI images with the LINUX_PE_MAGIC number are
> guaranteed to support:
> - initrd loading via LoadFile2
> - initrd loading via the command line
> - (on x86) mixed mode boot via the .compat entry point
> - other things I missed?
> 
> Architectures such as arm64 and RISC-V already have their own magic
> numbers, in which case the PE/COFF major/minor image version should be
> inspected, where 1.1 corresponds with the set described above.
> 
> If other architectures want to create hybrid images as well, it would be
> better to use a different offset to store the magic number, so that the
> generic EFI one can be carried as well. The reason for deviating from
> this for arm64 and RISC-V is the simple fact that existing images
> already exist, so for those architectures, we have to consider both
> anyway.
> 
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Cc: Atish Patra <atishp@rivosinc.com>
> Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> Cc: Daniel Kiper <daniel.kiper@oracle.com>
> Cc: Leif Lindholm <quic_llindhol@quicinc.com>

For the series:
Acked-by: Leif Lindholm <quic_llindhol@quicinc.com>

Thanks!

> 
> Ard Biesheuvel (2):
>   efi: libstub: Always enable initrd command line loader and bump
>     version
>   efi: Put Linux specific magic number in the DOS header
> 
>  arch/loongarch/kernel/head.S                   |  3 ++-
>  arch/x86/boot/header.S                         |  3 ++-
>  drivers/firmware/efi/Kconfig                   | 15 ---------------
>  drivers/firmware/efi/libstub/efi-stub-helper.c |  3 +--
>  drivers/firmware/efi/libstub/zboot-header.S    |  3 ++-
>  include/linux/pe.h                             |  9 ++++++++-
>  6 files changed, 15 insertions(+), 21 deletions(-)
> 
> -- 
> 2.35.1
> 


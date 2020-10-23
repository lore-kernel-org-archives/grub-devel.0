Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kVwX8-0003Ew-8h
	for mharc-grub-devel@gnu.org; Fri, 23 Oct 2020 08:51:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46608)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leif@nuviainc.com>) id 1kVwX6-0003Da-Od
 for grub-devel@gnu.org; Fri, 23 Oct 2020 08:51:00 -0400
Received: from mail-wm1-x343.google.com ([2a00:1450:4864:20::343]:51067)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <leif@nuviainc.com>) id 1kVwX4-0005Yi-LR
 for grub-devel@gnu.org; Fri, 23 Oct 2020 08:51:00 -0400
Received: by mail-wm1-x343.google.com with SMTP id 13so1337430wmf.0
 for <grub-devel@gnu.org>; Fri, 23 Oct 2020 05:50:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nuviainc-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to:user-agent;
 bh=vbqBP2ZY0xMRiExVfDd/v/5KCD0Phk5xDcE5NH6SedY=;
 b=iT6ZcR4xHwI0htv/Hr6Bn3r2nZJnsuNmX3/jLRMt1NHDvU8EsWs7TXggWyBG8sWOlO
 JooF5vC5QVMQnwC6pKrL268GFHgHbcMxct2Nibeu8VrtSI1cqZZbC1Pr6ujQKQheuvpk
 l0ycHHvRcyLhJBSnj8yYskwb6AGPj6DmC3Z0I+T8+Gogc4bmXXfmayJpSutPWGRrFvsu
 Hc91bIP4sT9NZHsDLquJymTTQ88BgpFr5cGuc5jKk50JvsXMExliLq7lBiF1NxU5ZV4V
 rMF5xJVcFVSCrEX1yNukj0T3zdxDGDp8gCD0f7vcCMwBQZ2Vit7EiMSGvZLICbxFjINK
 Uo3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to:user-agent;
 bh=vbqBP2ZY0xMRiExVfDd/v/5KCD0Phk5xDcE5NH6SedY=;
 b=S79UAmNFYbrb/HRwchidaHr40q7+UZ7r0DY5DNL3tlj+qFi3s74IjVWG+4NeQTXXHS
 GeXTmuJ5s09alGjmPKuCT8yMFsOD3qmOxKM73lXH+OAg6geS8k8qEMDBkQw+hc1wsc3r
 FEJebgJ62voQ+a9DcHB0v9Of45hLCZKgGpYwAUlt3aWeO+ZG/tR+2A1RpIrRsAHw8wmg
 He3bXfGA3g+TmHYdtkljlnUpOlGiHDImt1BvZB76u+gPugNZuTRgDr6eaF9ot54f1jDi
 TVvXatXdAHKc7Aboekh8g7W6+7W4fWJ4YVPymBPRZwmrSAemRDKBXUpvmOMwL8jGdXQy
 6Xcg==
X-Gm-Message-State: AOAM533e6SbowOajOzE2kbbLRIq5N1kwH1wQ4V/B9x3ok72idQ0kIVW0
 CbAdfGOKp6DSJrEv5lvcJYv7RA==
X-Google-Smtp-Source: ABdhPJy3I8Yv9/uoYEbyTIU4d3WSSDnYgVeU2dOwWCl6BKvsgNZKhk6uptko2VkEIR7O+hG8X7UhUA==
X-Received: by 2002:a1c:2283:: with SMTP id i125mr2090245wmi.41.1603457457273; 
 Fri, 23 Oct 2020 05:50:57 -0700 (PDT)
Received: from vanye (cpc92880-cmbg19-2-0-cust79.5-4.cable.virginm.net.
 [82.27.104.80])
 by smtp.gmail.com with ESMTPSA id z191sm3275978wme.30.2020.10.23.05.50.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 23 Oct 2020 05:50:56 -0700 (PDT)
Date: Fri, 23 Oct 2020 13:50:55 +0100
From: Leif Lindholm <leif@nuviainc.com>
To: Ard Biesheuvel <ard.biesheuvel@arm.com>
Cc: linux-efi@vger.kernel.org, grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: Re: [PATCH 0/4] linux: implement LoadFile2 initrd loading
Message-ID: <20201023125055.GE1664@vanye>
References: <20201023120825.30466-1-ard.biesheuvel@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201023120825.30466-1-ard.biesheuvel@arm.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: pass client-ip=2a00:1450:4864:20::343;
 envelope-from=leif@nuviainc.com; helo=mail-wm1-x343.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Fri, 23 Oct 2020 12:51:01 -0000

On Fri, Oct 23, 2020 at 14:08:21 +0200, Ard Biesheuvel wrote:
> This implements the LoadFile2 initrd loading protocol, which is
> essentially a callback face into the bootloader to load the initrd
> data into a caller provided buffer. This means the bootloader no
> longer has to contain any policy regarding where to load the initrd
> (which differs between architectures and kernel versions) and no
> longer has to manipulate arch specific data structures such as DT
> or struct bootparams to inform the OS where the initrd resides in
> memory.
> 
> Sample output from booting a recent Linux/arm64 kernel:
> 
>   grub> insmod part_msdos
>   grub> linux (hd0,msdos1)/Image
>   grub> initrd (hd0,msdos1)/initrd.img
>   grub> boot
>   EFI stub: Booting Linux Kernel...
>   EFI stub: EFI_RNG_PROTOCOL unavailable, KASLR will be disabled
>   EFI stub: Generating empty DTB
>   EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path
>   EFI stub: Exiting boot services and installing virtual address map...
>   [    0.000000] Booting Linux on physical CPU 0x0000000000 [0x411fd070]

I don't review enough grub code to be certain I've caught all aspects
of style adherence, so with that in mind, for 1-2/4:
Reviewed-by: Leif Lindholm <leif@nuviainc.com>

For 3-4/4, I did have some minor comments, but this is a really great
feature and I would like to see it merged.

/
    Leif

> Cc: grub-devel@gnu.org
> Cc: daniel.kiper@oracle.com
> Cc: leif@nuviainc.com
> 
> Ard Biesheuvel (4):
>   loader/linux: permit NULL argument for argv[] in grub_initrd_load()
>   efi: add definition of LoadFile2 protocol
>   efi: implemented LoadFile2 initr loading protocol for Linux
>   linux: ignore FDT unless we need to modify it
> 
>  grub-core/commands/efi/lsefi.c |   1 +
>  grub-core/loader/arm64/linux.c | 139 ++++++++++++++++++--
>  grub-core/loader/efi/fdt.c     |   7 +-
>  grub-core/loader/linux.c       |   2 +-
>  include/grub/efi/api.h         |  15 +++
>  5 files changed, 149 insertions(+), 15 deletions(-)
> 
> -- 
> 2.17.1
> 


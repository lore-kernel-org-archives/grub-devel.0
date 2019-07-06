Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hjiWH-0000VE-1z
	for mharc-grub-devel@gnu.org; Sat, 06 Jul 2019 07:06:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50178)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <leif.lindholm@linaro.org>) id 1hjiWF-0000V6-2c
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:06:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <leif.lindholm@linaro.org>) id 1hjiWD-00066A-U9
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:06:15 -0400
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341]:37940)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
 id 1hjiWD-00063I-MQ
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:06:13 -0400
Received: by mail-wm1-x341.google.com with SMTP id s15so11987952wmj.3
 for <grub-devel@gnu.org>; Sat, 06 Jul 2019 04:06:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to:user-agent;
 bh=K2gOGVmty81B0y+phHnCrAfYCgGndvtOyzohe+ZP7Us=;
 b=HDxtiDOvBCazrkskcIyd60HKCzTCrpP/Wqns8eXMbQFbPAqnEggn50gvv/bgRi5BdX
 MZTyCiaHKp78hz8SzFNQ5XYldv61vJEIA4xO5dgu0M8n3l/zASdiGBeYdCNs+OpDeixZ
 mNoG+lziAniKe8QbRZ1sS3uc71b//Ox5Vd/a4IVv+FEjtQctOcJvYs2VwUb6qGu3CmpQ
 A5a8xtKPUFywbAOpvh16IAh9km2G1JCMBzJ07ms05ewrR5hnSJ4f5D8OWvskC5lhtHMA
 d+UtVqHx6Yx+PfD4WXT5PdvXC7RVQpLCePH/hMA2FtTKlfQhUThmBvKJmpBJU3d+p+c7
 CbPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to:user-agent;
 bh=K2gOGVmty81B0y+phHnCrAfYCgGndvtOyzohe+ZP7Us=;
 b=CV9Y5bedbsUw2hVTpXOpr8vPjISeV+rKsNEe2LvGmCgiEgPCm/FbE/6VP7qOECyJXQ
 s/X6TuNG0KZInTnPS7Im3d4VboWbdOj+M18r91x46xXOJtMXrZ4tZqVXLsJ/WmdwrqT2
 NX8htTv9GSxahPPTYHJAfxFZqo8srlYjsnMqC8nBzTXk8TVYp/7ieyBQLeWpZI3VrlV1
 i4yF7ZuRdwNrtL9UrQjamB+4lQS9ItD8m/xZVEpH3o6/sL1/ItBMKYwI47EehgaixDdA
 Cjjr7BwtZIH7iB40OJCm0/jKDNkRYpsFw/zEegetTLfiIp2u1b71yWfTHrd9CvDMsDyR
 5eOw==
X-Gm-Message-State: APjAAAV5woBZP/zR0XDq+7MjWX6h+YoHYEPI2yc+QZHhYT2ahvU/xDZJ
 3W5tOOwJXGPtOmYlm7IAd9fIDg==
X-Google-Smtp-Source: APXvYqx/13k5KCb2pazquR6DPT/HSkuCbFpqPLMJNxVIQqZjOD1PVX33I67LNJOKTwTGuazdpMbkgw==
X-Received: by 2002:a1c:7304:: with SMTP id d4mr7743184wmb.39.1562411169642;
 Sat, 06 Jul 2019 04:06:09 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
 [2a00:1098:0:86:1000:23:0:2])
 by smtp.gmail.com with ESMTPSA id f70sm2864923wme.22.2019.07.06.04.06.07
 (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
 Sat, 06 Jul 2019 04:06:08 -0700 (PDT)
Date: Sat, 6 Jul 2019 12:06:06 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Subject: Re: [PATCH 1/1] lsefisystab: support device tree
Message-ID: <20190706110605.oytkat3bfpspdoxz@bivouac.eciton.net>
References: <20190706091102.12127-1-xypron.glpk@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190706091102.12127-1-xypron.glpk@gmx.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::341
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
X-List-Received-Date: Sat, 06 Jul 2019 11:06:16 -0000

On Sat, Jul 06, 2019 at 11:11:02AM +0200, Heinrich Schuchardt wrote:
> The device tree may passed by the firmware as UEFI configuration table.
> 
> Let lsefisystab display a short text and not only the GUID for the device
> tree.
> 
> Here is an example output:
> 
> grub> lsefisystab
> Address: 0xbff694d8
> Signature: 5453595320494249 revision: 00020046
> Vendor: Das U-Boot, Version=20190700
> 2 tables:
> 0xbe741000  eb9d2d31-2d88-11d3-9a160090273fc14d   SMBIOS
> 0x87f00000  b1b621d5-f19c-41a5-830bd9152c69aae0   DEVICE TREE
> 
> Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>

Good idea!
Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

This is also a good nudge that I ought to go through and update that
table in general. SMBIOS 3.0, ESRT and MEMATTR are missing - and some
of the others are architecture-specific.

/
    Leif

> ---
>  grub-core/commands/efi/lsefisystab.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/grub-core/commands/efi/lsefisystab.c b/grub-core/commands/efi/lsefisystab.c
> index df1030221..97a838541 100644
> --- a/grub-core/commands/efi/lsefisystab.c
> +++ b/grub-core/commands/efi/lsefisystab.c
> @@ -40,6 +40,7 @@ static const struct guid_mapping guid_mappings[] =
>      { GRUB_EFI_CRC32_GUIDED_SECTION_EXTRACTION_GUID,
>        "CRC32 GUIDED SECTION EXTRACTION"},
>      { GRUB_EFI_DEBUG_IMAGE_INFO_TABLE_GUID, "DEBUG IMAGE INFO"},
> +    { GRUB_EFI_DEVICE_TREE_GUID, "DEVICE TREE"},
>      { GRUB_EFI_DXE_SERVICES_TABLE_GUID, "DXE SERVICES"},
>      { GRUB_EFI_HCDP_TABLE_GUID, "HCDP"},
>      { GRUB_EFI_HOB_LIST_GUID, "HOB LIST"},
> --
> 2.20.1
> 


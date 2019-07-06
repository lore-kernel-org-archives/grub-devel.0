Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hjigy-0002OL-0H
	for mharc-grub-devel@gnu.org; Sat, 06 Jul 2019 07:17:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51975)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <leif.lindholm@linaro.org>) id 1hjigv-0002OF-Tf
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:17:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <leif.lindholm@linaro.org>) id 1hjigu-0004cl-Pb
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:17:17 -0400
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:52498)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
 id 1hjigu-0004c7-Hs
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:17:16 -0400
Received: by mail-wm1-x342.google.com with SMTP id s3so11443503wms.2
 for <grub-devel@gnu.org>; Sat, 06 Jul 2019 04:17:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to:user-agent;
 bh=LlcWHPw0iCis475gumHACj9nsravrPZ62kfz0gJTKzs=;
 b=ad7EggH3z79tg21czG4R73JLjJOFNoYYSrAeRt4Ne5zZLuiPBsOuTZ0fQxAcRv8Y0v
 mtRrR7bIR3g3h4PvYffVh3/IwVsk7a4Ryd+SnRm0pilTG9CmKFm2jERXyw7FcrwQFKQB
 gtsLmVDIiEDdTz9SBPJhe2+PomEE827NbBRPBbAgSLVNOZJl6OJ4EVNOMW/iK55x1ZyU
 rqPABQB6WU33ZL0V8kfQWQqd8UXwyuwIsdKcRJw1pBs2Pu0GO4x8cPe0oRwz+Wknw7my
 vIlbfTH2OWKmKqfN2EJ0A/G5yGUf5v9Q50eeY0bz1HIVje2UkNH4bCGmXT1ncKgfauna
 QpOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to:user-agent;
 bh=LlcWHPw0iCis475gumHACj9nsravrPZ62kfz0gJTKzs=;
 b=l0y72cnRvoM0sr3szLPimiPbOf3hZRa5kz1c5xtmc2Dd5pqUxWKRaHIcn5lDSDNvBi
 6HzL+cu+83lL+Pd5TvKA0vGf/U7JpsOip97xYCfOCfU/lfnHi9fWMXVfH/DWbEDpEczd
 KtEinAwdoAAh7Yd/F3WrHkKlIQkQEQGaARmJMEzy+2By+wByW2qpJgyYemvi8JYCalvw
 vzBeiB0SY7+2m5x0GU4NUMl5jXVYHUMSlxZzqTdf42Uydgj8yszLTZ5bFTOzA54t7tuw
 AITh6W0eSenlh34Y/5mxmzNAwIITrHGTWYNOggPXtDlXy5oOeg2bVWfoJJ63uI2G+gge
 DLvQ==
X-Gm-Message-State: APjAAAUxNHMqnErqZgbK6dc+x9v1GXcMvoXSPIRIQWvjpovP5t5suAfv
 eXvTw4BK6wnZ01B6E+5LsOeIWCmzbIU=
X-Google-Smtp-Source: APXvYqyotuX8xRJ+4iYXqGLXlUBpAYHg6gdDwOxphiUkpAWZ1buSg27TycJ21rY6iVtJDIEtsRuRDg==
X-Received: by 2002:a1c:407:: with SMTP id 7mr8356786wme.113.1562411834542;
 Sat, 06 Jul 2019 04:17:14 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
 [2a00:1098:0:86:1000:23:0:2])
 by smtp.gmail.com with ESMTPSA id c65sm10772204wma.44.2019.07.06.04.17.13
 (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
 Sat, 06 Jul 2019 04:17:13 -0700 (PDT)
Date: Sat, 6 Jul 2019 12:17:11 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: paravoid@debian.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v7 1/2] Define SMBIOS3 entry point structures for EFI
Message-ID: <20190706111711.vp3ffrvgeueieg2t@bivouac.eciton.net>
References: <87ftnkzm0p.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87ftnkzm0p.fsf@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::342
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
X-List-Received-Date: Sat, 06 Jul 2019 11:17:19 -0000

On Fri, Jul 05, 2019 at 08:47:02AM -0400, David Michael wrote:
> This adds the GUID, and includes it in lsefisystab output.
> 
> Signed-off-by: David Michael <fedora.dm0@gmail.com>

Oh, and here we already have the SMBIOS 3.0 entry, splendid.
Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

Daniel: please consider merging this one independently on 2/2, if that
isn't going in straightaway.

> ---
> 
> No changes since v6, just rebased onto 2.04
> 
>  grub-core/commands/efi/lsefisystab.c | 1 +
>  include/grub/efi/api.h               | 5 +++++
>  2 files changed, 6 insertions(+)
> 
> diff --git a/grub-core/commands/efi/lsefisystab.c b/grub-core/commands/efi/lsefisystab.c
> index df1030221..7c039c509 100644
> --- a/grub-core/commands/efi/lsefisystab.c
> +++ b/grub-core/commands/efi/lsefisystab.c
> @@ -48,6 +48,7 @@ static const struct guid_mapping guid_mappings[] =
>      { GRUB_EFI_MPS_TABLE_GUID, "MPS"},
>      { GRUB_EFI_SAL_TABLE_GUID, "SAL"},
>      { GRUB_EFI_SMBIOS_TABLE_GUID, "SMBIOS"},
> +    { GRUB_EFI_SMBIOS3_TABLE_GUID, "SMBIOS3"},
>      { GRUB_EFI_SYSTEM_RESOURCE_TABLE_GUID, "SYSTEM RESOURCE TABLE"},
>      { GRUB_EFI_TIANO_CUSTOM_DECOMPRESS_GUID, "TIANO CUSTOM DECOMPRESS"},
>      { GRUB_EFI_TSC_FREQUENCY_GUID, "TSC FREQUENCY"},
> diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> index addcbfa8f..576074384 100644
> --- a/include/grub/efi/api.h
> +++ b/include/grub/efi/api.h
> @@ -314,6 +314,11 @@
>      { 0x9a, 0x16, 0x0, 0x90, 0x27, 0x3f, 0xc1, 0x4d } \
>    }
>  
> +#define GRUB_EFI_SMBIOS3_TABLE_GUID	\
> +  { 0xf2fd1544, 0x9794, 0x4a2c, \
> +    { 0x99, 0x2e, 0xe5, 0xbb, 0xcf, 0x20, 0xe3, 0x94 } \
> +  }
> +
>  #define GRUB_EFI_SAL_TABLE_GUID \
>    { 0xeb9d2d32, 0x2d88, 0x11d3, \
>        { 0x9a, 0x16, 0x0, 0x90, 0x27, 0x3f, 0xc1, 0x4d } \
> -- 
> 2.20.1
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


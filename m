Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gRG2l-0000dN-Sk
	for mharc-grub-devel@gnu.org; Mon, 26 Nov 2018 07:31:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45998)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gRG2k-0000dG-H7
	for grub-devel@gnu.org; Mon, 26 Nov 2018 07:31:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gRG2j-0004in-PT
	for grub-devel@gnu.org; Mon, 26 Nov 2018 07:31:14 -0500
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341]:34363)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gRG2j-0004hj-Ej
	for grub-devel@gnu.org; Mon, 26 Nov 2018 07:31:13 -0500
Received: by mail-wm1-x341.google.com with SMTP id y185so12435821wmd.1
	for <grub-devel@gnu.org>; Mon, 26 Nov 2018 04:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=KAayN0iT9O8lsh0JwPbtPOj/euv1IQdh5PAzGxtgIH4=;
	b=M9cj4vit2Hf1bLKNfK82ApH2aGRlw9NeDaQv7M79fU7jrrjHBMkscym9bSHYeeHOKy
	qTUy9yUQEc4pj88qsVrZy3HrD0PaIVEYCX3HzIE19CfEbs0CitRxFEsiLtx9nEhTbd/M
	p4Hw0Oc3ZqmJo2cfd65oYyaQcm7UFUNGwfolg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=KAayN0iT9O8lsh0JwPbtPOj/euv1IQdh5PAzGxtgIH4=;
	b=RZM5JyWjYJ2mnT63o9zBSK/T4fhozYutrGAn8k09kxgfZgXeo3MKbtDv/x52bXitHK
	8d+mjpgOpPLivLrzD6gMCI9w58EtbsdUFtsyDuUCULzg3ZMKtd+LtHyf2R72a4aD5em8
	PqLTgUZYgzWXDhTrWYGFaAfOG7Ll1whF6zsNaFim+QtubKc4SwyVuPMGZw0pXzi1eMH/
	sMiRebR5g94rStQb3JmBsCYXEVWY132a88PwLDhsC3oQMXp98evsE9FNZu5Xb4UyKNG7
	oX/eyy3+AwEOq8KfzAEUNGQ/6pHTwtYE4NopT88wvpbUfu1tDPgSaR4FfQS7TQmEnCw8
	vXmA==
X-Gm-Message-State: AGRZ1gLSgwrDveE8D6o6YGDNmWHnrbDb5D4EKXYKZCmAEFNPPhduQiQH
	cdWIO/DMjhE8tyc16mboQgMwMg==
X-Google-Smtp-Source: AJdET5ceDPNNehsqjUvCA6M8SZ18UjrMpEKmygkLiiLCCE5bIpAj3Fsii97/sScWD1RclXAELHBrqg==
X-Received: by 2002:a1c:5f8a:: with SMTP id t132mr24089145wmb.40.1543235471691;
	Mon, 26 Nov 2018 04:31:11 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id y8sm769769wmg.13.2018.11.26.04.31.10
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Mon, 26 Nov 2018 04:31:10 -0800 (PST)
Date: Mon, 26 Nov 2018 12:31:09 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Andreas Schwab <schwab@suse.de>,
	Peter Jones <pjones@redhat.com>, Paul Walmsley <paul.walmsley@sifive.com>,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	atish.patra@wdc.com, Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	greentime <greentime@andestech.com>, rickchen36@gmail.com,
	Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v4 10/10] fdt: Treat device tree file type like ACPI
Message-ID: <20181126123108.jlgrw26qaap4eqac@bivouac.eciton.net>
References: <20181125233815.56392-1-agraf@suse.de>
	<20181125233815.56392-11-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181125233815.56392-11-agraf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::341
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 26 Nov 2018 12:31:15 -0000

On Mon, Nov 26, 2018 at 12:38:15AM +0100, Alexander Graf wrote:
> We now have signature check logic in grub which allows us to treat
> files differently depending on their file type.
> 
> Treat a loaded device tree like an overlayed ACPI table.
> Both describe hardware, so I suppose their threat level is the same.
> 
> Signed-off-by: Alexander Graf <agraf@suse.de>

Acked-by: Leif Lindholm <leif.lindholm@linaro.org>

> 
> ---
> 
> v3 -> v4:
> 
>   - Rebase onto current git master
> ---
>  grub-core/commands/efi/shim_lock.c | 1 +
>  include/grub/file.h                | 4 ++--
>  2 files changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/grub-core/commands/efi/shim_lock.c b/grub-core/commands/efi/shim_lock.c
> index 01246b0fc..83568cb2b 100644
> --- a/grub-core/commands/efi/shim_lock.c
> +++ b/grub-core/commands/efi/shim_lock.c
> @@ -81,6 +81,7 @@ shim_lock_init (grub_file_t io, enum grub_file_type type,
>        /* Fall through. */
>  
>      case GRUB_FILE_TYPE_ACPI_TABLE:
> +    case GRUB_FILE_TYPE_DEVICE_TREE_IMAGE:
>        *flags = GRUB_VERIFY_FLAGS_DEFER_AUTH;
>  
>        return GRUB_ERR_NONE;
> diff --git a/include/grub/file.h b/include/grub/file.h
> index 9aae46355..8c9bf5e5d 100644
> --- a/include/grub/file.h
> +++ b/include/grub/file.h
> @@ -69,8 +69,6 @@ enum grub_file_type
>  
>      GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE,
>  
> -    GRUB_FILE_TYPE_DEVICE_TREE_IMAGE,
> -
>      /* File holding signature.  */
>      GRUB_FILE_TYPE_SIGNATURE,
>      /* File holding public key to verify signature once.  */
> @@ -95,6 +93,8 @@ enum grub_file_type
>      GRUB_FILE_TYPE_FILE_ID,
>      /* File holding ACPI table.  */
>      GRUB_FILE_TYPE_ACPI_TABLE,
> +    /* File holding Device Tree.  */
> +    GRUB_FILE_TYPE_DEVICE_TREE_IMAGE,
>      /* File we intend show to user.  */
>      GRUB_FILE_TYPE_CAT,
>      GRUB_FILE_TYPE_HEXCAT,
> -- 
> 2.12.3
> 


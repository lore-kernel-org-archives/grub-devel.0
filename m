Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hnMAh-0004tR-T5
	for mharc-grub-devel@gnu.org; Tue, 16 Jul 2019 08:03:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48750)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1hnMAf-0004t7-KQ
 for grub-devel@gnu.org; Tue, 16 Jul 2019 08:03:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1hnMAa-0002M2-Ks
 for grub-devel@gnu.org; Tue, 16 Jul 2019 08:03:01 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:36991)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hnMAa-0002KN-Cv
 for grub-devel@gnu.org; Tue, 16 Jul 2019 08:02:56 -0400
Received: by mail-ed1-x543.google.com with SMTP id w13so19628589eds.4
 for <grub-devel@gnu.org>; Tue, 16 Jul 2019 05:02:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=2Z67b4iszelIOJeRMOFu3yYZBLM7/S9oA1cdCwlsQ0A=;
 b=jECqqrMQQWbdjrK/Ul1oF4F9AazLHt6U6CLtI6l6mjbtJ83gck/XozGkTBxV8G0Lyj
 NmnVDw4O2A1l2t1OTmOpygkbIaBb9F4d65LGAvx4qYixW00thN7YB8j/6rLvyF7os9ka
 Jq1jd3FblCpvhhiNXSQr13teMwdrlq42mnb/CF5J3rqqYZovgYUqO070mVAtp/G0xB5Q
 9ybzU0LXY6ICfovkgCOEPZjEZOPxulqBJpiUcGtfjedOFLZmfMEO31Y/eAygbVarTlM9
 llbKXsp7ARr17/f/irqCjFIlqdBes49KehIx6FXDGppEROJo389xSEl3wf9jLIZveYaI
 SfkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=2Z67b4iszelIOJeRMOFu3yYZBLM7/S9oA1cdCwlsQ0A=;
 b=KxnnVp52hwcFRZy1boJ/tAAAGKu7XTfUlb0PiQ83DmnCCgKNYXp2PJ/quAD96lUCqK
 9JzN11U1bDQd//6j2RtzWpr0Fo69hx6iuLdfgQd1KETK1AMzskIkyN6UZpBUbk6o0oeM
 f2PGS3nCUX0FSgVdGxFtG+WxmDIgiL/fpYU9C830XEvQ7ANPIZpfW2lzjGdqLUeSnOk9
 N9H8e8ZI0Ui4G5gqXexv/PCZKDg6t2sMJbMNNjQds9B4bt9IL+ZIOWz8yGMGfkbTqF+8
 yp1+QOnjoiZL9Il78X4MRu9C7aRriLOPSCvSaEQIpYlVVosEKpaOJu3ZkdvNqEa9FAGI
 UNEg==
X-Gm-Message-State: APjAAAXX6nO/mKiSec7HuiWnEXdsfcM0J9RoW9BKr07jdHsfrhZ8bRLq
 77gjm+LQOZTjuXuFDMD3W43pedN1D5giBIrOsz5M02+r
X-Google-Smtp-Source: APXvYqxTZvbwbZmg64K+fKkYNK4iy77UW9Cu9MulELgfnW1li8MVveFmJlgItRG5OJrmXKcJfZI54qFL7D3krlojD0M=
X-Received: by 2002:a50:c28a:: with SMTP id o10mr28139001edf.182.1563278574058; 
 Tue, 16 Jul 2019 05:02:54 -0700 (PDT)
MIME-Version: 1.0
References: <20190714224025.22959-1-jrtc27@jrtc27.com>
In-Reply-To: <20190714224025.22959-1-jrtc27@jrtc27.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 16 Jul 2019 14:02:42 +0200
Message-ID: <CAEaD8JPYZF-w1LXANjuqm7LaMHGGFFLUEmrUwo36UiuE51gWpw@mail.gmail.com>
Subject: Re: [PATCH] sparc64: Fix BIOS Boot Partition support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::543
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
X-List-Received-Date: Tue, 16 Jul 2019 12:03:02 -0000

LGTM. Let's give it another day on ML, then I'll commit it

On Mon, Jul 15, 2019 at 12:40 AM James Clarke <jrtc27@jrtc27.com> wrote:
>
> Currently, gpt_offset is uninitialised when using a BIOS Boot Partition
> but is used unconditionally inside save_blocklists. Instead, ensure it
> is always initialised to 0 (note that there is already separate code to
> do the equivalent adjustment after we call save_blocklists on this code
> path).
>
> This patch has been tested on a T5-2 LDOM.
>
> Signed-off-by: James Clarke <jrtc27@jrtc27.com>
> ---
>  util/setup.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/util/setup.c b/util/setup.c
> index 6f88f3cc4..3be88aae1 100644
> --- a/util/setup.c
> +++ b/util/setup.c
> @@ -270,6 +270,9 @@ SETUP (const char *dir,
>  #ifdef GRUB_SETUP_BIOS
>    bl.current_segment =
>      GRUB_BOOT_I386_PC_KERNEL_SEG + (GRUB_DISK_SECTOR_SIZE >> 4);
> +#endif
> +#ifdef GRUB_SETUP_SPARC64
> +  bl.gpt_offset = 0;
>  #endif
>    bl.last_length = 0;
>
> @@ -730,7 +733,6 @@ unable_to_embed:
>  #ifdef GRUB_SETUP_SPARC64
>    {
>      grub_partition_t container = root_dev->disk->partition;
> -    bl.gpt_offset = 0;
>
>      if (grub_strstr (container->partmap->name, "gpt"))
>        bl.gpt_offset = grub_partition_get_start (container);
> --
> 2.20.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko


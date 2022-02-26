Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNs3r-0005IL-VY
	for mharc-grub-devel@gnu.org; Sat, 26 Feb 2022 03:04:16 -0500
Received: from eggs.gnu.org ([209.51.188.92]:47400)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1nNs3q-0005IB-R9
 for grub-devel@gnu.org; Sat, 26 Feb 2022 03:04:14 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123]:46372)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1nNs3l-0000tE-2Q
 for grub-devel@gnu.org; Sat, 26 Feb 2022 03:04:12 -0500
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 7CDB03FCA7
 for <grub-devel@gnu.org>; Sat, 26 Feb 2022 08:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1645862644;
 bh=Henn5Ks2YMHM0caT07a5dyW8E096MVYrVY7MMG/IyF0=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=lLzhzYBcJi72uFD8zUhjp/+6uAjN0TllfK4DdR+eL+r+on3lwJlOGt2kJXLMWNpdX
 hcrcaPNo5JqKIJ/vNBeDN8zY/8f8KArVI1yloeAI1XTsotQhOO5P3nK6qh2OklvuAb
 EZ5/emjLbEL3BTZP1EzaS1am4pNzlPCXuPPP1pp+QFLmBPNxBYpU/WkKqbztnEW9ru
 RWV/1nRXPpWZshvdymI4OSjCVZM1eIbJ2AYiVvCri3y3Wm/veQsfbbUuCkFo1bWDO9
 9bT+KFg5cUJzENYb9hCifPtiVIETW/EmBN0cDFbMFiMUR6Op9LzxWEh+EnmCyaeAby
 XkRb8jX4WK7Bw==
Received: by mail-ej1-f69.google.com with SMTP id
 k21-20020a1709063e1500b006d0777c06d6so3751991eji.1
 for <grub-devel@gnu.org>; Sat, 26 Feb 2022 00:04:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:cc:references:from:in-reply-to
 :content-transfer-encoding;
 bh=Henn5Ks2YMHM0caT07a5dyW8E096MVYrVY7MMG/IyF0=;
 b=D0s80QXWqYNexdXqV3nF3x4IRzTntc51SyhmfJu0rORvUJsKRlJvCynJhdBhjrjllu
 dq9SAm7oC62c2rY2f51uzemIonPloJUsZ44ZxuADB3TzitOyNlaZNxjKFBXJa/xnb27c
 O8nnwpeNFrLnQJtRBlGw+BurUgQCrSSTuCxkuJxur6iaNfVYsCgN4qloLqMkF6YjFwqk
 OehRtRrDvAEIzROJkxI3NwW0JFb+ApGWF/NZsd6DRbaq6l3uPfP2wE7F76WlGrlN0KW+
 7Yr8HM8PO9aYVxoLOglwILFQSt+wfN02dlyS8D3vKqEwseGAZFYmqTPor8dCsepY8O1j
 dPRg==
X-Gm-Message-State: AOAM530vgWxOO07FEcarymkQL9/YbSJPeHBDSJ1YvY/21TW6EMUxZIC+
 hquobxM5wtOjOL04YHtRz5DXB6zFtL9qYMvHCvtcDQArRcn/QHDT0S3SHANhTlp9NnDLpNWL6lm
 7bd7OM23JxlpXP1Qum3pw9tks0VH3
X-Received: by 2002:a17:906:c30f:b0:6a7:7de0:7e43 with SMTP id
 s15-20020a170906c30f00b006a77de07e43mr8425676ejz.475.1645862643007; 
 Sat, 26 Feb 2022 00:04:03 -0800 (PST)
X-Google-Smtp-Source: ABdhPJxhCqkrOmwtGZ0Mj0biKMpaNF0mq4xDxb+rOXv1tonk4soCa3S6NnX0zB1hnXDq0duvcPyzBA==
X-Received: by 2002:a17:906:c30f:b0:6a7:7de0:7e43 with SMTP id
 s15-20020a170906c30f00b006a77de07e43mr8425653ejz.475.1645862642644; 
 Sat, 26 Feb 2022 00:04:02 -0800 (PST)
Received: from [192.168.123.94] (ip-088-152-144-107.um26.pools.vodafone-ip.de.
 [88.152.144.107]) by smtp.gmail.com with ESMTPSA id
 l2-20020aa7cac2000000b003f9b3ac68d6sm2482392edt.15.2022.02.26.00.04.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 26 Feb 2022 00:04:02 -0800 (PST)
Message-ID: <df7c403a-815f-7be7-b125-1f67c2baf85d@canonical.com>
Date: Sat, 26 Feb 2022 09:04:00 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.6.1
Subject: Re: [PATCH v4 0/2] use confidential computing provisioned secrets for
 disk decryption
Content-Language: en-US
To: James Bottomley <jejb@linux.ibm.com>
Cc: thomas.lendacky@amd.com, ashish.kalra@amd.com, brijesh.singh@amd.com,
 david.kaplan@amd.com, jon.grimm@amd.com, tobin@ibm.com, frankeh@us.ibm.com,
 Dr David Alan Gilbert <dgilbert@redhat.com>, dovmurik@linux.vnet.ibm.com,
 Dov.Murik1@il.ibm.com, Javier Martinez Canillas <javierm@redhat.com>,
 GNUtoo@cyberdimension.org, ps@pks.im, development@efficientek.com,
 Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20220207152944.27183-1-jejb@linux.ibm.com>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20220207152944.27183-1-jejb@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 26 Feb 2022 08:04:15 -0000

On 2/7/22 16:29, James Bottomley wrote:
> From: James Bottomley <James.Bottomley@HansenPartnership.com>
> 
> v4: Update to new password passing API and fold in review comments
>      original patch 1 (which contained a password passing API) is
>      removed and patch 2 is updated and patch 3 largely unchanged.
> 
> v3: make password getter specify prompt requirement.  Update for TDX:
>      Make name more generic and expand size of secret area
> 
>      https://github.com/tianocore/edk2/commit/96201ae7bf97c3a2c0ef386110bb93d25e9af1ba
>      https://github.com/tianocore/edk2/commit/caf8b3872ae2ac961c9fdf4d1d2c5d072c207299
> 
>      Redo the cryptodisk secret handler to make it completely generic
>      and pluggable using a list of named secret providers.  Also allow
>      an optional additional argument for secret providers that may have
>      more than one secret.
> 
> v2: update geli.c to use conditional prompt and add callback for
>      variable message printing and secret destruction
> 
> To achieve encrypted disk images in the AMD SEV and other confidential
> computing encrypted virtual machines, we need to add the ability for
> grub to retrieve the disk passphrase from an OVMF provisioned
> configuration table.
> 
> https://github.com/tianocore/edk2/commit/01726b6d23d4c8a870dbd5b96c0b9e3caf38ef3c
> 
> (this now needs additional patches to update for the change in flow in v4)
> 
> The patches in this series modify grub to look for the disk passphrase
> in the secret configuration table and use it to decrypt any disks in
> the system if they are found.  This is so an encrypted image with a
> properly injected password will boot without any user intervention.
> 
> The three patches firstly modify the cryptodisk consumers to allow
> arbitrary password getters instead of the current console based one.
> The next patch adds a '-s module [id]' option to cryptodisk to allow
> it to use plugin provided passwords and the final one adds a sevsecret
> command to check for the secrets configuration table and provision the
> disk passphrase from it if an entry is found.  With all this in place,
> the sequence to boot an encrypted volume without user intervention is:
> 
> cryptomount -s efisecret -a
> source (crypto0)/boot/grub.cfg
> 
> Assuming there's a standard Linux root partition.
> 
> James

Is there a text document that defines the EFI secret table and its contents?

Best regards

Heinrich

> 
> ---
> 
> James Bottomley (2):
>    cryptodisk: add OS provided secret support
>    efi: Add API for retrieving the EFI secret for cryptodisk
> 
>   grub-core/Makefile.core.def    |   8 ++
>   grub-core/disk/cryptodisk.c    |  56 +++++++++++++-
>   grub-core/disk/efi/efisecret.c | 129 +++++++++++++++++++++++++++++++++
>   include/grub/cryptodisk.h      |  14 ++++
>   include/grub/efi/api.h         |  15 ++++
>   5 files changed, 220 insertions(+), 2 deletions(-)
>   create mode 100644 grub-core/disk/efi/efisecret.c
> 



Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mgGqV-0002Nu-Sf
	for mharc-grub-devel@gnu.org; Thu, 28 Oct 2021 21:38:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50560)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mgGqT-0002Nk-HZ
 for grub-devel@gnu.org; Thu, 28 Oct 2021 21:38:14 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123]:46010)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mgGqQ-00061V-Eu
 for grub-devel@gnu.org; Thu, 28 Oct 2021 21:38:13 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 6B2C93F193
 for <grub-devel@gnu.org>; Fri, 29 Oct 2021 01:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1635471485;
 bh=LBhdHsgu1O+73t5Eoqcuq172fVOHAaQcsKW8hsoewrw=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=fnwEXvFZ2wu2fsx1U092CMMPwwMaqtWidZ/qgHIhTqNc7/4OL+28KFeoOdfuAeEbO
 FnndJ/uHm9+2N5zLN6dwX6O53oF7LClzJWkQE+46ETOPnWqBx2CMVp7URa16Sz4icB
 v7tQL/fgJggE/25n2WtHF8qVM81MrqpEyEqwKgVkr8MShi/WC0segv+7ApXrgPriu4
 N4rRVa4JfQMeGWsIHHRjj23dbBSHSGnwlWx/Yyn1DagIrPqUys7N8JIAnUC5b2fjAt
 eQIB0EPxbwG8ffo3Zq3YWR+QnthuwS9zcehq64HhZVArTtuQJFRvEInuCVOu50YtIs
 luIqTfYEY9wFg==
Received: by mail-wm1-f72.google.com with SMTP id
 b81-20020a1c8054000000b0032c9d428b7fso2899904wmd.3
 for <grub-devel@gnu.org>; Thu, 28 Oct 2021 18:38:05 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:cc:references:from:in-reply-to
 :content-transfer-encoding;
 bh=LBhdHsgu1O+73t5Eoqcuq172fVOHAaQcsKW8hsoewrw=;
 b=lwcBAmYR4pNEATs8ht6JWU8vQA5Mqu3O1jpwmAZ7aVKR30mwzCniMmBVOMocKoou9f
 Qm08PDfhkvOAVt5wlSebZXEB0aYC+zQv6+oZRieVXOrvxoRQPCKLvT1qgdHksr+bOeC6
 mv4u6y46LUD8bYle4F+bwxJQb0GGboVoFIteZMl1lrJRAAsi/JRc3+jNxLZVbswVTsR4
 6OMjax+HpAf/M8wH+d0lQRZ6PMmKemUlH+rA6FEr9xmqhMq4AYFCLZ/MLJc9UP6QpQCh
 AdlOxUL2UzN1ZzFzdhUQ6/qdCeo7fwSou6LA1tZcVdBrj20yvIPPLSWZi9SsJVFHJCpY
 A9ow==
X-Gm-Message-State: AOAM532LdA+ulLW8Hs+NezsiUa+Oh/TP1tuNaDWa+G3Hr18bbZ3eXG/j
 i2dNphHwEY++9I18clfPetSxprFy12m/wnZhItw92X4Mz96QmNAuh7I56wYiHeZHp25UW5DOBZc
 CQj+u9QG3ue1alRwmAYyMXc6tVZkw
X-Received: by 2002:adf:ee04:: with SMTP id y4mr1884696wrn.0.1635471485040;
 Thu, 28 Oct 2021 18:38:05 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJxuX1plnmHoqPWRvOsyKhWuYxiMhlSn5iVdxkj+6gwLFeNM2MQKkbBRhDl1VHq7xGv5r3dH/A==
X-Received: by 2002:adf:ee04:: with SMTP id y4mr1884679wrn.0.1635471484858;
 Thu, 28 Oct 2021 18:38:04 -0700 (PDT)
Received: from [192.168.123.35] (ip-88-152-144-157.hsi03.unitymediagroup.de.
 [88.152.144.157])
 by smtp.gmail.com with ESMTPSA id f1sm4406079wrc.74.2021.10.28.18.38.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 28 Oct 2021 18:38:04 -0700 (PDT)
Message-ID: <ed330a66-f194-aead-6d41-051214fe7c33@canonical.com>
Date: Fri, 29 Oct 2021 03:38:03 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.1.2
Subject: Re: [PATCH v3 0/7] Add LoadFile2 and riscv Linux loader
Content-Language: en-US
To: Nikita Ermakov <arei@altlinux.org>
Cc: Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra
 <Atish.Patra@wdc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Leif Lindholm <leif.lindholm@linaro.org>, Fu Wei <tekkamanninja@gmail.com>,
 GRUB development mailing list <grub-devel@gnu.org>
References: <20211028203118.7908-1-arei@altlinux.org>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20211028203118.7908-1-arei@altlinux.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -71
X-Spam_score: -7.2
X-Spam_bar: -------
X-Spam_report: (-7.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-2.847,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 29 Oct 2021 01:38:14 -0000

On 10/28/21 22:31, Nikita Ermakov wrote:
> Hello,
> 
> This is the third version of the patch series. In v3 the series was rebased
> on top of the master branch.
> 
> This series contains patches to add support for LoadFile2 protocol to load
> initrd on EFI systems. Also it contains patches to load Linux kernel with EFI
> stub on riscv platforms and unites arm and riscv codes together into common
> loader code for EFI systems.

Thanks for rebasing. I found no difference to the rebasing I had done in 
my private repo and successfully used for testing.

Best regards

Heinrich


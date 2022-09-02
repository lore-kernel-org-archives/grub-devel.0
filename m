Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oU4ED-0006cF-9V
	for mharc-grub-devel@gnu.org; Fri, 02 Sep 2022 06:48:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56466)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oU4Dj-0006Zq-Mk
 for grub-devel@gnu.org; Fri, 02 Sep 2022 06:48:24 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122]:55314)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oU4Df-00072f-13
 for grub-devel@gnu.org; Fri, 02 Sep 2022 06:48:17 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 9A5FC3F482
 for <grub-devel@gnu.org>; Fri,  2 Sep 2022 10:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1662115692;
 bh=wXRBABW57CjLu68WIdhfXeKB9+M+9+QbTPZNMlZC0+M=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=MWDA7jAjWBxOkixhmy9tQYzYrRiI7/kcr/h13DRPtTZCSojeJruFUeRSECuSWZPVp
 cZzBe/8FuUByL+5wxphAp3BXsh5j4OixPrnmOMavEuwKNODz70neQdAY1jWeGrYI4a
 6DmUOVDu+bqhTOKVP2syEeA/+4ryLQ6j9PSvNBl/9rc7JcE9OT7+js3VnhIDK7eZ3i
 vonQhKpdi/P13koQBX7mj8o8z6YGDVoy/yRUUjUJOZy8ocjFDgOWe6TNSXqVC8PHPs
 gXMuvrlbz2VLh/GgHUU6aD5Oct23ghw4IJUcNVfclVxLndsp0BBcYXLy7T84aoVIm0
 R+qygVgozIRuQ==
Received: by mail-wm1-f72.google.com with SMTP id
 v67-20020a1cac46000000b003a615c4893dso1012780wme.3
 for <grub-devel@gnu.org>; Fri, 02 Sep 2022 03:48:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date;
 bh=wXRBABW57CjLu68WIdhfXeKB9+M+9+QbTPZNMlZC0+M=;
 b=1435L9twk0PLW3U14aA22iKIJsTgP4TPBidDFOawYCp99fkdS0kcOkebYQ1CfSRpFl
 1d6bAg6jXhg9OiA9wtUMijF0gOK/mSEMIUhbK/UyLJC0rWbi8z74vBhzXmyKJHK42yjF
 /xglr6Wlx4oWKVuw/mOyDB73TUWK9sZS9K8WFGYHzxYokJMryw7vZuw9HIc7i3OM0ZBU
 C4bqUevcXWC9/U7Hlth6nHazCqNOhS4kq0cF3BSi4/3wEhZCZyaET3R+xZAafg9Y65Ns
 zAi8pIL1w+x6DlVuy++uxwpSVcGtJ5K7fN55ahrhMvWyNA7MU6Z630FrD1LBb8w/tJ9d
 xHng==
X-Gm-Message-State: ACgBeo23Q5Fcqp0hK0FZiqmz2nCxb8PN4B8Ca2wmiJHz50m9Ijc4Y/ZQ
 DPP09MTs4C8dfzwhTw84FtSNoQ1BMh1xEIAMu2G4vsRlODy3+83LizAu9tsOTZ4JJ5A9XeWtQkU
 FyOGefujCJ5gGdQC5hqk6D36tpmyl
X-Received: by 2002:a05:6000:381:b0:221:7507:bb24 with SMTP id
 u1-20020a056000038100b002217507bb24mr17828991wrf.373.1662115692297; 
 Fri, 02 Sep 2022 03:48:12 -0700 (PDT)
X-Google-Smtp-Source: AA6agR4OW4r1DpxiWWxPgjq8H0saFvua92aHix5eXj9V6daOA+UASoxopnDyvjgi62Uuu8QLu0vFJw==
X-Received: by 2002:a05:6000:381:b0:221:7507:bb24 with SMTP id
 u1-20020a056000038100b002217507bb24mr17828976wrf.373.1662115692076; 
 Fri, 02 Sep 2022 03:48:12 -0700 (PDT)
Received: from [192.168.123.67] (ip-084-118-157-002.um23.pools.vodafone-ip.de.
 [84.118.157.2]) by smtp.gmail.com with ESMTPSA id
 u2-20020a5d5142000000b00225232154d7sm1198479wrt.110.2022.09.02.03.48.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 02 Sep 2022 03:48:11 -0700 (PDT)
Message-ID: <2be597b2-3df5-4957-2fe0-7c256efb5c77@canonical.com>
Date: Fri, 2 Sep 2022 12:48:10 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.1
Subject: Re: [PATCH v3 7/8] efi: implement LoadFile2 initrd loading protocol
 for Linux
Content-Language: en-US
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>, Nikita Ermakov
 <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Huacai Chen <chenhuacai@loongson.cn>,
 dann frazier <dann.frazier@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>, grub-devel@gnu.org
References: <20220818145135.2208251-1-ardb@kernel.org>
 <20220818145135.2208251-8-ardb@kernel.org>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20220818145135.2208251-8-ardb@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-List-Received-Date: Fri, 02 Sep 2022 10:48:39 -0000

On 8/18/22 16:51, Ard Biesheuvel wrote:
> Recent Linux kernels will invoke the LoadFile2 protocol installed on
> a well-known vendor media path to load the initrd if it is exposed by
> the firmware. Using this method is preferred for two reasons:
> - the Linux kernel is in charge of allocating the memory, and so it can
>    implement any placement policy it wants (given that these tend to
>    change between kernel versions),
> - it is no longer necessary to modify the device tree provided by the
>    firmware.
> 
> So let's install this protocol when handling the 'initrd' command if
> such a recent kernel was detected (based on the PE/COFF image version),
> and defer loading the initrd contents until the point where the kernel
> invokes the LoadFile2 protocol.
> 
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

Reviewed-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>


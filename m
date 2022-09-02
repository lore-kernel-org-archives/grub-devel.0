Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oU41Z-0006Lr-L4
	for mharc-grub-devel@gnu.org; Fri, 02 Sep 2022 06:35:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33494)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oU41W-0006JS-9T
 for grub-devel@gnu.org; Fri, 02 Sep 2022 06:35:44 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122]:54888)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oU41Q-0000Po-JC
 for grub-devel@gnu.org; Fri, 02 Sep 2022 06:35:42 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 391A93F466
 for <grub-devel@gnu.org>; Fri,  2 Sep 2022 10:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1662114934;
 bh=Cn4DhIMQjeLfr7JdDPgiRTbhxG/rFMBauRKouaYawnY=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=HhWG+visMJwyeXPC+691JvsH+gkJlFGMwr7gYml8MBLMm4nBvXaeuwIAGwo6TlwfN
 VIarcNl5cFERSwjsL515N5juQ2Lf7Gp8lYh7+3muyt6tuZg2EDDTuj1QgSQUqhV0Ti
 YNElNxi+3xpu7zPLZ4xlMXgvkTwj7cDDOqk6qiA9TAEdWGWQ5yVmPpxnXjkk9Mp7/I
 2j4sC+hSjASlrzakcV09rNHFBVKY2LDkPwk48FlhRT19Ay9Ww/Qnr0PYYO5ATzYF7y
 la9fOxsahoZRBW67ySDlrY/EeWJQ67jz0A4W161giZrfEauILDK7a8HzVtZidL0gNY
 sz96/uZe0LQow==
Received: by mail-wm1-f71.google.com with SMTP id
 n7-20020a1c2707000000b003a638356355so1001745wmn.2
 for <grub-devel@gnu.org>; Fri, 02 Sep 2022 03:35:34 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date;
 bh=Cn4DhIMQjeLfr7JdDPgiRTbhxG/rFMBauRKouaYawnY=;
 b=qgvV89AJwZOtUS0BguhgQ/7Pu4qZ6nKo/YUO6tANZtfJQzoIVh1c5NXMmbX+PlBE2f
 jX1WLSDC2EkWILcMwCadYznmbclSk2Mgq1GYY10RRurkjWkhESxf20zoJXoThgc+tx9S
 D7mbd0WsagXqk24TzQrubDJ/7FRHexjZbou45bMwiWc+w10qTR+2z6ke61/0pq/CSvxx
 tm8YC+6FcyumEVLVa5T0PONRnGhV11o2pv4ip3B4lP9TGSHlDv1nMxJX5GQoc5ooAuCX
 /KHQ4oJVChpTri9uPtKwaK1+i9cuFv30zgyESCdVrc61ROFHQiDkVqx+EcQ9t73Zwxt9
 Ny+w==
X-Gm-Message-State: ACgBeo3DxBEDp6WgcCRcfvX2meHUr5O58ToeLHkjSmdbQs5e8cUF+8cq
 FJhGla0p0xgtGqsNE50rxiLMFk+S6KoO9c1yflTAElDnp/dTJdXE9aDtmnQtA9FmzxuYZhVFZNd
 JWl06LDq6h6A2xSsBop0409LogMWA
X-Received: by 2002:a5d:534f:0:b0:226:eb0a:d2c5 with SMTP id
 t15-20020a5d534f000000b00226eb0ad2c5mr7201581wrv.302.1662114933880; 
 Fri, 02 Sep 2022 03:35:33 -0700 (PDT)
X-Google-Smtp-Source: AA6agR5RRESQkPHw3GmScpngEw9UbNfd7c5vqVZqiRjBML8T1D8Dn5W+SHaeNHa70NifBW+7PWX40A==
X-Received: by 2002:a5d:534f:0:b0:226:eb0a:d2c5 with SMTP id
 t15-20020a5d534f000000b00226eb0ad2c5mr7201565wrv.302.1662114933575; 
 Fri, 02 Sep 2022 03:35:33 -0700 (PDT)
Received: from [192.168.123.67] (ip-084-118-157-002.um23.pools.vodafone-ip.de.
 [84.118.157.2]) by smtp.gmail.com with ESMTPSA id
 ba10-20020a0560001c0a00b00226fa6cf1d3sm1172636wrb.7.2022.09.02.03.35.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 02 Sep 2022 03:35:32 -0700 (PDT)
Message-ID: <3a2a2bb3-8cf1-5548-ab95-bbdd74e4fc26@canonical.com>
Date: Fri, 2 Sep 2022 12:35:31 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.1
Subject: Re: [PATCH v3 6/8] efi/efinet: Don't close connections at fini_hw()
 time
Content-Language: en-US
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>, Nikita Ermakov
 <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Huacai Chen <chenhuacai@loongson.cn>,
 dann frazier <dann.frazier@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>, grub-devel@gnu.org
References: <20220818145135.2208251-1-ardb@kernel.org>
 <20220818145135.2208251-7-ardb@kernel.org>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20220818145135.2208251-7-ardb@kernel.org>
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
X-List-Received-Date: Fri, 02 Sep 2022 10:35:44 -0000

On 8/18/22 16:51, Ard Biesheuvel wrote:
> When GRUB runs on top of EFI firmware, it only has access to block and
> network device abstractions exposed by the firmware, and it is up to the
> firmware to quiesce the underlying hardware when handing over to the OS.

I guess you refer to ExitBootServices() here.

> 
> This is especially important for network devices, to prevent incoming
> packets from being DMA'd straight into memory after the OS has taken
> over but before it has managed to reconfigure the network hardware.

This is even more true considering that an EFI binary started by GRUB 
may return to GRUB and the user expects that all commands in the console 
are still usable.

> 
> GRUB handles this by means of the grub_net_fini_hw() preboot hook, which
> is executed before calling into the booted image. This means that all
> network devices disappear or become inoperable before the EFI stub
> executes on EFI targeted builds. This is problematic as it prevents the
> EFI stub from calling back into GRUB provided protocols such as
> LoadFile2 for the initrd, which we will provide in a subsequent patch.
> 
> So add a flag that indicates to the network core that EFI network
> devices should not be closed when grub_net_fini_hw() is called.
> 
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

Reviewed-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>


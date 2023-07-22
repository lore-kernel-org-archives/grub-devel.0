Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qNBoH-00012y-35
	for mharc-grub-devel@gnu.org; Sat, 22 Jul 2023 08:34:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1qNBoE-00012h-7m
 for grub-devel@gnu.org; Sat, 22 Jul 2023 08:34:06 -0400
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1qNBoB-00039H-9D
 for grub-devel@gnu.org; Sat, 22 Jul 2023 08:34:06 -0400
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-3fd2f298712so1453335e9.2
 for <grub-devel@gnu.org>; Sat, 22 Jul 2023 05:34:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=akeo.ie; s=google; t=1690029240; x=1690634040;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :to:cc:subject:date:message-id:reply-to;
 bh=gucIovezmfoLMYvhXyCgaN0YOTyFfPa7GUrb+yM+xus=;
 b=XG4ZxF9nPz3prArrkwge5vk4Y7f8U9nk3xUHNJeQw8LOFTKyckrxPDvyIMPFO37pNj
 ZdQ3ESoWentCnyBT2r5j5KFL65FCrP1QIkVY8ym8gZPZV0OKfARbJi0iFiuxmfz5E0sw
 LpPAENC7e4+g6uDKFG1u/ZF121bk4Q6xPB9Xc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1690029240; x=1690634040;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=gucIovezmfoLMYvhXyCgaN0YOTyFfPa7GUrb+yM+xus=;
 b=LkwRfHVQvn5vcdv9xOMQs9nWY2sg6XSvYu1Wgu1tkbv0oLFpyk32HqAdBlHlLcVFvP
 pNxuioCkAaENfyBTKF898tRRkWX0kEPC6Remulxk6QM8Zn8e8zIiXUvAsPuNAC6VRdHN
 xpBHu4Pd43nnecmruDAuwMMWtn19W96QkidOpX8WOXsWwo74NDGN/xrQafnE4l2RfqXc
 LJ8u78mHLy2Js+Ei6Qo7VU9rPtKoT1ovn+Q1xlRaxNsJ4aM7dRMC8vxVAjEPclRS0T9C
 N3JX8EUpcJRvjIfEuUI5NdiQkV1bZCxr263KZTCYMhrO3KkNJAfOsTYAWi+c0lean6zi
 RpOg==
X-Gm-Message-State: ABy/qLY8dCeKm8xefHBjStpODskugMGIXcSeBXYpPmK6nr1OmaIsGBMt
 I7XeT50VgRoR+L4GjPyTjHZ59UOf43TqpPKjA44=
X-Google-Smtp-Source: APBJJlG8tEUFIpj8LXqqToC4reratda/7+6Uk9hvMWPo4Pi28HZMORgNKMk0u7D3Szi1vROUrnWjBg==
X-Received: by 2002:a05:600c:b57:b0:3fb:ab76:164b with SMTP id
 k23-20020a05600c0b5700b003fbab76164bmr3018230wmr.13.1690029239610; 
 Sat, 22 Jul 2023 05:33:59 -0700 (PDT)
Received: from [10.0.0.104] (ip-84-203-14-170.broadband.digiweb.ie.
 [84.203.14.170]) by smtp.gmail.com with ESMTPSA id
 n19-20020a7bc5d3000000b003fc02e8ea68sm8181603wmk.13.2023.07.22.05.33.59
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 22 Jul 2023 05:33:59 -0700 (PDT)
Message-ID: <9176fa5d-a199-bfe7-a36a-3ba7396ba5ec@akeo.ie>
Date: Sat, 22 Jul 2023 13:33:58 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.13.0
Subject: Re: grub FTBFS on ia64: awk: ./genmoddep.awk: line 106: function
 asorti never defined
To: grub-devel@gnu.org
References: <473c3635068d314941bdbd13f4577c19fc766935.camel@physik.fu-berlin.de>
 <692a5774c7ccb70a16cfcb68faddd03d6dd4bc37.camel@physik.fu-berlin.de>
Content-Language: en-GB
From: Pete Batard <pete@akeo.ie>
In-Reply-To: <692a5774c7ccb70a16cfcb68faddd03d6dd4bc37.camel@physik.fu-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329; envelope-from=pete@akeo.ie;
 helo=mail-wm1-x329.google.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.091,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 22 Jul 2023 12:34:06 -0000

Hi Adrian,

On 2023.07.22 11:25, John Paul Adrian Glaubitz wrote:
> OK, seems like this was just related to mawk vs. gawk. Builds fine with gawk.

Yes, this is what I also reported in an earlier post to this list:
https://lists.gnu.org/archive/html/grub-devel/2023-07/msg00047.html

Regards,

/Pete



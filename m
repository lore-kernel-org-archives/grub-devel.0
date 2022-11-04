Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oql7j-00088i-1y
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2022 21:03:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1oql7h-00084y-0n
 for grub-devel@gnu.org; Thu, 03 Nov 2022 21:03:53 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1oql7e-0001yr-U9
 for grub-devel@gnu.org; Thu, 03 Nov 2022 21:03:52 -0400
Received: by mail-wr1-x435.google.com with SMTP id a14so5075896wru.5
 for <grub-devel@gnu.org>; Thu, 03 Nov 2022 18:03:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akeo.ie; s=google;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :to:cc:subject:date:message-id:reply-to;
 bh=OCEAweNY4tB/Wyu94E66c+c1VcWM/vMR0rWk7i8v0Kk=;
 b=M05AF7CPowzbZdkKf0JXFjT43KGREJLcA+MULNXbcWg7oU9pimN7GOtQ2TLhBzzeP5
 WshWVodQWm33T/npL+AgTZ2PRmVawUtQNJd/Fdec7pmjJemimgHINwEauhNa2s8MO1Bk
 hmo9ba8p5esJa33xtIUVOn4zGJZ4ez8Rb2KJI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=OCEAweNY4tB/Wyu94E66c+c1VcWM/vMR0rWk7i8v0Kk=;
 b=O6D8NYxLDrY/x4LvxxG9eJ4yOQmmkfwiTDEozTBHHvpsRTRvp9khlnRcl/qpD5PEVD
 /h7NRp1Co7aHxTSzjE/a3KsYLIfboi5bI755GWqQzqYFze1DDiaB2elxNOp+WDFKKpHk
 BgKBpzaZMnP3AGgUx4qp2BeiTGP22DU1UcMyTOBZhu7nWrelTJvAIQKB6K+4ev5FANQx
 5Vk/D4nH++kjT0xwIdZ2tenCLIgU5r3d1254Aoyis9iqbIRb6MZwRju8pxm9riL/n/sA
 VY7cmIQsvNSSLAz/I96ZeT00ctVZJD63EFGngrZSNNHHVHESDJQhpwat+B1NirNpsD6o
 LLbA==
X-Gm-Message-State: ACrzQf3ioIraUrKZuAhr6d8Ll7ig0BwpHvaEct09PZTWbYa9w1s+mS+X
 r+jZpNTY/kzhdgRu4ywp+0j5dQ==
X-Google-Smtp-Source: AMsMyM5lpE98E4ndiMMbgH1Gm1n+wwwyplM8z6Or7P09RW2uhwz5zuPTXcYIi3u3/dJUiF3ZgkBMUQ==
X-Received: by 2002:a5d:4143:0:b0:236:4b40:bbd1 with SMTP id
 c3-20020a5d4143000000b002364b40bbd1mr20339046wrq.26.1667523827660; 
 Thu, 03 Nov 2022 18:03:47 -0700 (PDT)
Received: from [10.0.0.104] (ip-84-203-56-74.broadband.digiweb.ie.
 [84.203.56.74]) by smtp.googlemail.com with ESMTPSA id
 j7-20020a05600c190700b003b477532e66sm10131494wmq.2.2022.11.03.18.03.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Nov 2022 18:03:47 -0700 (PDT)
Message-ID: <1e687185-2595-23fc-60dc-2f8fa13ea802@akeo.ie>
Date: Fri, 4 Nov 2022 01:03:45 +0000
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.4.1
Subject: Re: GRUB 2.12 release - update
To: Daniel Kiper <dkiper@net-space.pl>,
 Pete Batard via Grub-devel <grub-devel@gnu.org>
References: <20221026145209.l47qg4rjldxadp74@tomti.i.net-space.pl>
 <529d3d6c-0aea-f8ac-5099-a7c1668756d6@akeo.ie>
 <20221103175947.x5qx5w3zrcvtitvc@tomti.i.net-space.pl>
Content-Language: en-GB
From: Pete Batard <pete@akeo.ie>
In-Reply-To: <20221103175947.x5qx5w3zrcvtitvc@tomti.i.net-space.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435; envelope-from=pete@akeo.ie;
 helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 04 Nov 2022 01:03:53 -0000

Hi Daniel,

On 2022.11.03 17:59, Daniel Kiper wrote:
> Thank you for detailed explanation. I can consider your patches as more
> than "nice to have" but it may mean we will have to delay code freeze
> and maybe release date. To reduce impact on dates please be ready to
> reply to my comments as quickly as possible when I start reviewing your
> patches. Probably I will start doing that in a few weeks. I hope it
> is OK for you...

Thanks for reconsidering the priority. Much appreciated!

I'll be standing by for whenever you start reviewing. Feel free to also 
ping me privately if needed.

Regards,

/Pete


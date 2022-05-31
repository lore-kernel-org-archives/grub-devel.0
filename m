Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nw67E-0007Ai-K1
	for mharc-grub-devel@gnu.org; Tue, 31 May 2022 13:57:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39050)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1nw679-00076h-Ns
 for grub-devel@gnu.org; Tue, 31 May 2022 13:57:10 -0400
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a]:44591)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1nw66u-0002Xd-96
 for grub-devel@gnu.org; Tue, 31 May 2022 13:57:07 -0400
Received: by mail-pl1-x62a.google.com with SMTP id h1so4302954plf.11
 for <grub-devel@gnu.org>; Tue, 31 May 2022 10:56:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=message-id:date:mime-version:user-agent:subject:content-language:to
 :references:from:in-reply-to:content-transfer-encoding;
 bh=TA+wsBmvE6ShAptYG3fD6Yn7Ps1EsvMaL1rKl0iaDS4=;
 b=bMUNdDcrYDdYvjBbrf7Q5Wxu+DeJEAxlRip7G8Hh9hr51tM452EnPCBlPOpdkaSN6J
 anjC3Dm25BvoXIV+0rf7whS6fgVvxvVkbn47Hrta/DPj9mgUVIcRtWO+aHkjurm16Lor
 VwtgoGruGc94pD/LPjQvHtHDotRLY2syeSoMd6VVu+DvKY4MUsGGPy2snLPHElOz/V9h
 4bricU6/LM7QTSxESEUVQ2vgvetofmCYSdD0uKi1bdflDPuEKDq+NgbOBbAsVnbQSUPj
 xLkiammOyMQBlPsYUs3Q2eBKx6c1SnoU5wWo9hRjUU04GIPlbXaowa6aSUKi219gk412
 8MSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:in-reply-to
 :content-transfer-encoding;
 bh=TA+wsBmvE6ShAptYG3fD6Yn7Ps1EsvMaL1rKl0iaDS4=;
 b=oHtcFI0pyWzmvrwV/JTnGMA1UC5Jew32CoquG6Z9PUoyf+BZl7JiARShqg/mHS+j+7
 /sThwlumdXLlUdXa4GN7eOCWcqk+eKU8WggVCnThTwWfsgE1CNDE40eRn/znYNRvsUX9
 1MGEMc/WVod4sdppHUiYFQstztdhudqSJYSKKtJ2Esja+mqsC2BwnUgzhR0/k4tEXa92
 Qwm3smBDrXA3yzJbDhDzX94+FNlkjwuAertgCOXdvLSf4SdR0fU2pynqJpPneyVPiRFk
 hKFNL8NF/VeMr2Z8MECNDf4f9nZXkKRH+IVu1JswZ3PfQslpNqmj7WS6CpuP2dOH9GY7
 XfyQ==
X-Gm-Message-State: AOAM531mx/+TsbP8ofzdENW8DZ5X7vcI1BGs38IyWXyIIWGdJ1YNb+69
 3LvfuLX3y2Ww1I2f9CM/W3VXXVVPE8A=
X-Google-Smtp-Source: ABdhPJz8FpFK3f+vvh61zO8ZXEH8sjVfLGO+5OHy7esi1FFgZDZ1NUpy1KWeFu4A9CIgNKZRSvyiyw==
X-Received: by 2002:a17:90b:1e46:b0:1e0:10de:f8e4 with SMTP id
 pi6-20020a17090b1e4600b001e010def8e4mr30290633pjb.7.1654019810892; 
 Tue, 31 May 2022 10:56:50 -0700 (PDT)
Received: from [0.0.0.0]
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 v202-20020a6361d3000000b003f60a8d7dadsm1808737pgb.15.2022.05.31.10.56.49
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 31 May 2022 10:56:50 -0700 (PDT)
Message-ID: <8acf2d16-4d20-d515-e552-b772b7f4d0b6@gmail.com>
Date: Wed, 1 Jun 2022 01:56:48 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.1
Subject: Re: [PATCH v2 2/2] term/gfxterm: Preliminary HiDPI support
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20220531175347.55042-1-zhangboyang.id@gmail.com>
 <20220531175347.55042-2-zhangboyang.id@gmail.com>
From: Zhang Boyang <zhangboyang.id@gmail.com>
In-Reply-To: <20220531175347.55042-2-zhangboyang.id@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 31 May 2022 17:57:10 -0000

Hi,

[PATCH v2] now caches scaled bitmaps in each corresponding glyph. So it 
can be reused if same glyph is used many times.

Best Regards,
Zhang Boyang


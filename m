Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oXkMq-000112-Sk
	for mharc-grub-devel@gnu.org; Mon, 12 Sep 2022 10:24:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43050)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1oXkMp-00010r-Dl
 for grub-devel@gnu.org; Mon, 12 Sep 2022 10:24:55 -0400
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b]:35468)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1oXkMn-0000Uv-Ql
 for grub-devel@gnu.org; Mon, 12 Sep 2022 10:24:55 -0400
Received: by mail-pj1-x102b.google.com with SMTP id
 m10-20020a17090a730a00b001fa986fd8eeso12537226pjk.0
 for <grub-devel@gnu.org>; Mon, 12 Sep 2022 07:24:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:cc:references:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date;
 bh=CPRkjWb1cFPQTGeI74BLja0bLSdboWoTcXeTY9DzPWk=;
 b=a2WC/FZAzdGA7lA/2mfYnoQ3UBJ0OQBtAc59WF7miJ+zJ5fcf397ohw1qC7gEVqWno
 CQfOXVGELzWgH6mTE3BvDRaoLnZHx7l18rvq6BCSBHlWzQ/7uUqdAgYp2ziWkkEk+uOq
 TeuPVFG6FW3NQE8xkOtEmQBR0tGiWow3rgImxyGoUkvpzbWVzMDYlEWzyBqwGLlTxeU4
 pYjphDz++L2QhHjZIS1AiAuz8/l+2kqnLsyobV5cbjkRaNnkaNNFmq8cTCwJvKBFNUcX
 jRwrZEJWWSZTjqt82X4T6Dh2k8f5BAIN5pCnuNEfvW6cFbNZq2DY4Kxx0p66sDXuCydW
 Erkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:cc:references:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date;
 bh=CPRkjWb1cFPQTGeI74BLja0bLSdboWoTcXeTY9DzPWk=;
 b=1OR/aD46sGpiidhE8u4D/UG81Y7OgpBB5ec0RE9GDvfMNHcBUsKMod2A3gFQgz9d+H
 C2yfB0UktliKApX8Xsrx6tr+AVXGw7ZYqaqEP36xyl2+PAMLHv8eoRevjNCRhFSvCVm7
 prRTilPzeuvLwKTDhnfZUV1GyCzjgjQXrPW1m1DUFupIDlVvOAhh5EwZJTu1Bs+ZcmwN
 /DcwDOU/w+a6U1ySRgSO5gLMXp/1u3EsDsBz8meHJy2crnyo/r2/TQL06uykOafhiNmb
 IhcKaNoR+ATG6IWwk0Hi7IuufiDO8L9S3ZwgyHHFYahKNcCqsHj58GXT93CsrBH2FC57
 yGXA==
X-Gm-Message-State: ACgBeo3pUAfj/oolPTuT6SXXWCXKg/wpA2y4M+6teXLK+No3T53GiZ/1
 mTpN/QJL4sqruxRO5+XXJCQ=
X-Google-Smtp-Source: AA6agR74bWeSsYIR00NSajzAahl6iBkZtMBhM44Cg00zaEksxxBs9I3L9SXvyqGmR5NncKcgNn702g==
X-Received: by 2002:a17:902:ce85:b0:178:2402:1f7d with SMTP id
 f5-20020a170902ce8500b0017824021f7dmr9612274plg.81.1662992692394; 
 Mon, 12 Sep 2022 07:24:52 -0700 (PDT)
Received: from [0.0.0.0]
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 u14-20020a17090a2b8e00b001fd9c63e56bsm5215435pjd.32.2022.09.12.07.24.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 12 Sep 2022 07:24:52 -0700 (PDT)
Message-ID: <cfdf0ad8-f4aa-793b-2fee-c4798902e6f3@gmail.com>
Date: Mon, 12 Sep 2022 22:24:48 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.13.0
Subject: Re: Slow loading and GRUB work after commit 938c3760b
Content-Language: en-US
To: jim945 <jim945@mail.ru>
References: <cc5b5650-a8ff-7702-2578-e3b606f88fb8@mail.ru>
 <bce06a36-24eb-12aa-c967-8f3bf466f09a@gmail.com>
 <28f67c55-d011-3203-a03f-01827a860156@mail.ru>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Zhang Boyang <zhangboyang.id@gmail.com>
In-Reply-To: <28f67c55-d011-3203-a03f-01827a860156@mail.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pj1-x102b.google.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-2.153, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 12 Sep 2022 14:24:55 -0000


On 2022/9/12 19:29, jim945 wrote:
> 
> 
> After swapping "case 0:" and "case 1:" works fine.
> 

Thanks for the information! I wrote a (better) patch based on the result.

Best Regards,
Zhang Boyang


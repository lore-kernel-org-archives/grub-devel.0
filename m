Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mFYSO-0005rc-Uy
	for mharc-grub-devel@gnu.org; Mon, 16 Aug 2021 04:58:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48066)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mFYSN-0005rR-Nt
 for grub-devel@gnu.org; Mon, 16 Aug 2021 04:58:55 -0400
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121]:57182)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mFYSL-0004Xg-Ak
 for grub-devel@gnu.org; Mon, 16 Aug 2021 04:58:55 -0400
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPS id 0A6D9412B4
 for <grub-devel@gnu.org>; Mon, 16 Aug 2021 08:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1629104329;
 bh=MCwi4isgMRqFT6pvctRQznj32fmw1zmBiW29wfx3ot4=;
 h=Subject:To:Cc:References:From:Message-ID:Date:MIME-Version:
 In-Reply-To:Content-Type;
 b=v04xOoZW392UIeSBnMfJI/nSSEuQ7LZL3TN69N3M1UANLKFLIT0TTVw3VLxgoVm1j
 Pv0heVUrHVeNbGhOVoFo2e5TVOjrxBdwfwUdu2hgoB5bF2vZQCF07J6/rIJbFEamRy
 QJGwqC643ay7OqdhAmGaPUCcsEw58XH8MdL+L80jPPWDRHtil+Um7C3N6/HzzY+H4N
 Z8nfWyRUPpsuF5jpwvwL2HW+UwsQOXwfWvQX8HwuZxHf6My9Z0EtB3R1SlVGXIaw8+
 jZ3PahH7yN79u1CjepRl9diY7/YhIWWjXWVNiNoZcWXErtRIFNW2RCrObJVqhqzZIZ
 gCLB0NdYtcebA==
Received: by mail-wr1-f69.google.com with SMTP id
 q11-20020a5d61cb0000b02901550c3fccb5so5246559wrv.14
 for <grub-devel@gnu.org>; Mon, 16 Aug 2021 01:58:49 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=MCwi4isgMRqFT6pvctRQznj32fmw1zmBiW29wfx3ot4=;
 b=gJbk2pN3MF6a3Rypn/2/oiktCT2ff/at/yVjxUeh/9LOJLf8cT8gesaIN+bEie7Qkr
 O2yhSkP8nr3xVU/kzE4RQyjDaoPL/Bb44ikx+MVwt6oTvL5G6Iq28R884EeMZ9Nu2kVJ
 ItNDUq/06Q/Qo3OrotjmgxgAhfP/yxZkyoP2GIhKTgxxPs302c1adkH0/7fSWYodr0hz
 plYqbIffhvBtPTsRB6GDxypdaizu52pbcVS5Uo8Xk+n88FgDJlz9KkJ+labl3CLkLurS
 vn0daos15SOC2VTe+s+L40yRDzSQAHC/2oxVNkAYCdaYjL1gqsHmjiB9bDyPUateiWiJ
 w2Gg==
X-Gm-Message-State: AOAM533sBDuWp2TvS4iu09aqfZSTBRhjdgsOAsej6mSZJ5HhebLa9HGT
 2K0RG2DOGkjEdlEuMES+Bx0iTbWsYU/eyKbr+4TKoLZ9i2Ppf9P6q1pqJAAnk1um3m/P66PPUTn
 gYlY7YnulvlLXOhdkFeZUbwGJbbSa
X-Received: by 2002:a5d:49cd:: with SMTP id t13mr16975342wrs.217.1629104328798; 
 Mon, 16 Aug 2021 01:58:48 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJytJHS5PONdXAfNMXPk/KEeG8kmKDiIhxYRZ6mZfGyQwnJkaJte4JJBl4b7VDMdCPzuDyWCZw==
X-Received: by 2002:a5d:49cd:: with SMTP id t13mr16975327wrs.217.1629104328615; 
 Mon, 16 Aug 2021 01:58:48 -0700 (PDT)
Received: from [192.168.123.55] (ip-88-152-144-157.hsi03.unitymediagroup.de.
 [88.152.144.157])
 by smtp.gmail.com with ESMTPSA id h2sm9802688wmm.33.2021.08.16.01.58.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 16 Aug 2021 01:58:48 -0700 (PDT)
Subject: Re: [PATCH 0/2] efi: device tree fix-up
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Leif Lindholm <leif@nuviainc.com>,
 Grant Likely <grant.likely@arm.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Nikita Ermakov <arei@altlinux.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>
References: <20210204131558.1048-1-xypron.glpk@gmx.de>
 <175518e1-9d7a-0f69-41c7-042ba55bf87d@canonical.com>
 <20210802151842.2ycunjvbuulvwb34@tomti.i.net-space.pl>
 <67c43f0c-ff15-26d3-06a1-e00a553c0a07@canonical.com>
 <20210813202249.zwknppfd4lyoxmym@tomti.i.net-space.pl>
 <720C236D-B532-48F4-AD30-1B8DD88797E8@gmx.de>
 <CAMj1kXFb20khjaWEw3yVKxHT2q0-i4JJurfh5vREykvNRr=M1A@mail.gmail.com>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Message-ID: <fa8dcb35-84bb-8e1a-441d-57b4e8670699@canonical.com>
Date: Mon, 16 Aug 2021 10:58:47 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <CAMj1kXFb20khjaWEw3yVKxHT2q0-i4JJurfh5vREykvNRr=M1A@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -64
X-Spam_score: -6.5
X-Spam_bar: ------
X-Spam_report: (-6.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-2.147,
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
X-List-Received-Date: Mon, 16 Aug 2021 08:58:55 -0000

On 8/16/21 9:04 AM, Ard Biesheuvel wrote:
> On Sat, 14 Aug 2021 at 00:39, Heinrich Schuchardt <xypron.glpk@gmx.de> wrote:
>>
>> Am 13. August 2021 22:22:49 MESZ schrieb Daniel Kiper <dkiper@net-space.pl>:
>>> On Fri, Aug 13, 2021 at 06:22:49PM +0200, Heinrich Schuchardt wrote:
>>>> On 8/2/21 5:18 PM, Daniel Kiper wrote:
>>>>> Hi Heinrich,
>>>>>
>>>>> On Mon, Aug 02, 2021 at 03:00:55PM +0200, Heinrich Schuchardt wrote:
>>>>>> Hello Daniel,
>>>>>>
>>>>>> I sent this series when you were in the middle of getting GRUB-2.06 out.
>>>>>> Unfortunately I did not see any feedback yet. Could you, please, share your
>>>>>> thoughts.
>>>>>
>>>>> Sure, I will try to do that next week.
>>>>>
>>>>> Daniel
>>>>>
>>>>
>>>> The series conflicts with the RISC-V series patch
>>>> "linux: ignore FDT unless we need to modify it"
>>>> https://lists.gnu.org/archive/html/grub-devel/2021-06/msg00010.html
>>>>
>>>> My priority would be to have the RISC-V series merged first. Then I can
>>>> rebase my series upon it.
>>>
>>> OK...
>>>
>>>> But anyhow feedback for the concept of devicetree fixups will be helpful.
>>>
>>> At first sight it looks good to me. Though it would be nice if somebody
>>> more familiar with DT than I would check the patches too. Leif?
>>>
>>> Heinrich, are you aware that devicetree command is disabled when UEFI
>>> Secure Boot is enabled? I think you should take into account that
>>> somehow in the next version of the patches.
>>
>> I wonder why the devicetree command is disabled while the initrd command is not. For an attacker the initrd is much more attractive.
>>
> 
> The initrd is user space, whereas the DT affects the internal plumbing
> of the kernel.

If you are able to modify initrd, you will gain root access. Who would 
call this secure?

> 
>> For both the initrd and the dt it would be good to introduce signatures.
>>
> 
> How the kernel authenticates the initrd is out of scope for secure boot.

Does it authenticate initrd?

Best regards

Heinrich

> 
>> A devicetree before fixups is invariant and could be signed together with the kernel and checked against shims certificate database.
>>
>> Best regards
>>
>> Heinrich
>>



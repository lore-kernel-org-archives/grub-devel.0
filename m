Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oskuw-0002Ha-0G
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2022 08:14:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oskuu-0002HR-4r
 for grub-devel@gnu.org; Wed, 09 Nov 2022 08:14:56 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oskup-0006x2-Cr
 for grub-devel@gnu.org; Wed, 09 Nov 2022 08:14:55 -0500
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id BB1B7412C1
 for <grub-devel@gnu.org>; Wed,  9 Nov 2022 13:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1667999687;
 bh=5PBlxKPvVVjQ4NilDLQIDVEI9Ss+RSZRzQR+c+FuaXg=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=TTy4XbSwSuaRsgI7dBUHMPuCm7EtWdLD+kpXJ2xPRO8desBO7jL9+Pa3+yPrpch9+
 ygn0Ul1zd7d/zlmS2JNXrwCIzDAkmpdKh3nLbyaoDHGCD6PUJhRnaisdQ2dFzQWjgL
 1CohXRDm/wM6fyodwlXes7yugxrZdAjenRdX1FZIlhQrVWT2mzPywzpW8o9ZD/2mTA
 HpdtdnihCEVyT1eQQyp3DcTB1AEyOSM8dsUZvi7LHXi5XMA1qdFn8J49/IFqSl7QRR
 l4awf51x0K95CVQ6UbWMOyWZcR2rxb4wYi4uDpNzVvmvaKn+zdKne7qvXDPsP/CFgn
 /JQU1LJoElc8w==
Received: by mail-ed1-f69.google.com with SMTP id
 y20-20020a056402271400b004630f3a32c3so12703527edd.15
 for <grub-devel@gnu.org>; Wed, 09 Nov 2022 05:14:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=5PBlxKPvVVjQ4NilDLQIDVEI9Ss+RSZRzQR+c+FuaXg=;
 b=TzEs1jnWlh2TpnAUet7rQkJMxgK1f5aCzkm8EISLhFs67prdqdc7v/1K6gxX0pFfSb
 zbk3Mq5bgTB1RM3mNX3AqpDDcFaVAW0ZDKY0aydgPqwTdARNLe3P4NgZ4LrXiuVu5I6m
 95LZd7/9aKvYT+uZhs6NapOgS8vJPDzqxKFnFOQoqjaemTkDyEbx3EdcziFWsFruN92R
 kXPlT/1Qe6lW6ji1IkEizrxN+e69qsf+G8oASPdATLrK6LqkyfUqe4GZUZeHVzLHwrgc
 aJevTJNGpY/E8AbjI9CJbiYNFE72STZQ/UC5AEl9YYa/j41IQhH12aazVjL3ERadFtWQ
 jvlA==
X-Gm-Message-State: ACrzQf1TySjtM6FcJCm+Nw5Uz5hy3qTIal93ySaaaUB6JbWDLChKsihq
 5Un/ofb540VqTRAthUlhhUuowgZMckO6E4s76FwZ5sDyd4VZInAYGKtXPhvU+gqlaN4iUZ8ixls
 GblmbI7NvDMRfdoePcpq+F4s8RnOE
X-Received: by 2002:a17:907:a47:b0:79e:56dc:5373 with SMTP id
 be7-20020a1709070a4700b0079e56dc5373mr57502832ejc.148.1667999687389; 
 Wed, 09 Nov 2022 05:14:47 -0800 (PST)
X-Google-Smtp-Source: AMsMyM5CT49XiOK4ZllnnDWhTYGBnwEsVHbeKmzisyG2j1A4awunfrShVrmVpIZDk0UgI+W1lo0GlQ==
X-Received: by 2002:a17:907:a47:b0:79e:56dc:5373 with SMTP id
 be7-20020a1709070a4700b0079e56dc5373mr57502804ejc.148.1667999687039; 
 Wed, 09 Nov 2022 05:14:47 -0800 (PST)
Received: from [192.168.123.67] (ip-084-118-157-002.um23.pools.vodafone-ip.de.
 [84.118.157.2]) by smtp.gmail.com with ESMTPSA id
 17-20020a170906211100b00781be3e7badsm5925775ejt.53.2022.11.09.05.14.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Nov 2022 05:14:45 -0800 (PST)
Message-ID: <240513e8-8031-1685-2f27-2e2b4b813612@canonical.com>
Date: Wed, 9 Nov 2022 14:14:44 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.3.3
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
Content-Language: en-US
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Atish Patra <atishp@rivosinc.com>,
 grub-devel@gnu.org, Fu Wei <tekkamanninja@gmail.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Leif Lindholm <quic_llindhol@quicinc.com>
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
 <Y2uNIYMmMNbJr1Qo@qc-i7.hemma.eciton.net>
 <CAMj1kXEr6vOZHx+wQFy6f1AtpQfxAOHohf9arMoYMKg34xxy6g@mail.gmail.com>
 <Y2uWkYdGelqBQYw9@qc-i7.hemma.eciton.net>
 <CAMj1kXH2EWjNiV1G09zBwvCZL9txcfh=QeRqMDVVw_f5zpj3xA@mail.gmail.com>
 <Y2ufPInuQftRvM2i@qc-i7.hemma.eciton.net>
 <CAMj1kXGznJiKDHiVhUvNYKXN=mrwy9mLnHt55JSc5yNFWJr_2Q@mail.gmail.com>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <CAMj1kXGznJiKDHiVhUvNYKXN=mrwy9mLnHt55JSc5yNFWJr_2Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 09 Nov 2022 13:14:56 -0000

On 11/9/22 13:50, Ard Biesheuvel wrote:
> On Wed, 9 Nov 2022 at 13:38, Leif Lindholm <quic_llindhol@quicinc.com> wrote:
>>
>> On Wed, Nov 09, 2022 at 13:10:29 +0100, Ard Biesheuvel wrote:
>>>>>> The drawback to that is that not all EFI executables are destined for
>>>>>> the Linux loader. So while trying to boot them using the linux loader
>>>>>> is definitely user error, that change removed a potentially useful
>>>>>> user-visible error message.
>>>>>
>>>>> The new EFI zboot images don't have the arch specific magic numbers
>>>>> either, and those are Linux images too.
>>>>>
>>>>> So pretending that Linux EFI PE/COFF images are always hybrid images
>>>>> that could also boot in bare metal mode is no longer appropriate in
>>>>> any case,
>>>>
>>>> Is that true for arm32 as well?
>>>
>>> Is what true?
>>
>> That arm32 linux images containing an EFI stub do not always contain
>> the magic field?
>>
> 
> No, but I'm not sure how that matters. We will have a generic EFI
> loader for arm64, ARM and RISC-V, and shortly also for LoongArch.
> Those images may not have magic numbers because they do not support
> bare metal boot only EFI boot.
> 
> The fact that none of the images in the latter category happen to be
> arm32 seems hardly relevant to me.
> 
>>>> Certainly for arm64, *a* change was needed.
>>>
>>> RISC-V, arm64 and LoongArch now all use the same compressed format,
>>> which can decompress itself when executed as a EFI binary, or be
>>> decompressed by a non-EFI loader using the metadata in the header.
>>>
>>> So it might make sense for GRUB to be able to identify this image type
>>> specifically as well, but only if that information is useful in some
>>> way.
>>
>> In order to be able to indicate to a user, who may *not* be a kernel
>> developer, or even be aware of the concept of different types of
>> kernel images, that they picked the wrong image some other way than
>> the boot failing.
>>
> 
> OK, so that information *is* useful in some way. Fair enough.

In the U-Boot repository we had to add kernel signatures to the EFI 
header to be able to run test applications initrddump.efi and 
dtbdump.efi from GRUB. Running these via chainloader does not make sense 
as this would not expose device trees or intirds provided by GRUB.

> 
>>>>> and we should really just deal with the fact that the linux
>>>>> loader and the chainloader are mostly the same thing on EFI-only
>>>>> architectures.
>>>>
>>>> Architectures that only support *linux* booting via EFI.
>>>> Which arm32 isn't.
>>>
>>> I am not following you here.
>>>
>>>> *Dealing* with that would mean merging the linux- and chain-
>>>> loaders. Not dropping sanity checks and keeping both.
>>>
>>> The sanity check had to be dropped because not all EFI Linux images
>>> carry the magic number.
>>
>> No, the sanity check had to be *changed* because not all EFI Linux
>> images carry the magic number.
>>
>> If there really is no way to tell the EFI xboot kernel from any other
>> EFI executable for the same architecture, then:
>> - that's going to be reasonably annoying also from within the OS when
>>    using the file command.
>> - we have lost the ability to warn users they (or their cross-upgrade)
>>    picked the wrong file.
>>
> 
> There is. The zboot image header clearly spells out 'zimg', the
> compression type and the start and size of the compressed payload
> inside the EFI binary.
> 
>>> Whether or not the chainloader and the linux loader are the same thing
>>> is a different matter.
>>
>> You brought that point up, not me.
>> I agree the chainloader should not go looking for further magic.
>>
> 
> Ok, at least we agree on something :-)
> 
>>>> The change may have been the appropriate compromise, but it wasn't
>>>> treated as one.
>>>
>>> It is not a compromise. GRUB should not reason about whether or not a
>>> Linux EFI image is also bootable via the bare metal boot protocol
>>> which it does not implement.
>>
>> GRUB should, where reasonable, provide helpful messages to end users.
>>
>> That means a loader for a specific operating system should do basic
>> sanity checks to verify that the image is for that operating system
>> where at all possible. Otherwise, it should not be using an
>> os-specific loader.
>>
>> Of course, if the operating system decides that's an antifeature, it
>> can always choose to not provide identifiable images.
>>
> 
> In that case, we should add something to the PE headers of Linux
> kernels built for any architecture to identify it as such. And we
> should add the same thing to the zboot images, so they are
> identifiable both as a zboot image and as a linux kernel.

We should not require that the linux command only works for EFI binaries 
that are Linux kernels. Being able to load a device-tree via the 
devicetree command and then executing an EFI binary is useful for other 
operating systems too.

Putting a devicetree loader in front of GRUB like the AArch64 Laptop 
project did is not very attractive.

Best regards

Heinrich



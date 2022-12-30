Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pBEwf-00064s-Uo
	for mharc-grub-devel@gnu.org; Fri, 30 Dec 2022 07:57:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1pBEwd-00064L-NE
 for grub-devel@gnu.org; Fri, 30 Dec 2022 07:57:07 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1pBEwb-00073p-IE
 for grub-devel@gnu.org; Fri, 30 Dec 2022 07:57:07 -0500
Received: by mail-pj1-x1031.google.com with SMTP id ge16so18570479pjb.5
 for <grub-devel@gnu.org>; Fri, 30 Dec 2022 04:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Kvd/0InGhJRWGUFwLG2PqN55qZqYn1oWUTpWeUvTE+Q=;
 b=FtghhmL1NN0OfnzKNvprpvhNoknOZ7JJ/1EYUKihwZ33T7swu8YJXIpNHdJVUp0M/x
 27MtPjB+V4p2iwefPygqxFw1uiYnbECw4inuRUFYhZtnshaWyCvPAw3Amt6ifCI2LixU
 qaVFQpQIS/fQwSEkI9B3Jztn3GqloZIwlMKs6CaqtwMELzSQWIY+SnRzpsWA6wn/K4IS
 n7eT4xN5LizJh5w8U6KccynjIXluEFwcUyTKfDFAKP2e2WTuHSjH1oq6XDid1zIW1t+u
 Jt3TBhJ+arzKeSvPryY9Ysl00wOmkXDp7ZP/+kGI8jWKKr8yAYz+RrYSD4otPbBFXwn1
 rvmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Kvd/0InGhJRWGUFwLG2PqN55qZqYn1oWUTpWeUvTE+Q=;
 b=ujIFG/SaK3j0PnzLnf6d25bozWp3QtnAevxxw7rJI+DXW9f+dhKOOP/ZK+RJMazlLT
 SIqoaaTtXRDY8Vrk6yR4ZwAMupM+J9NL5kfcGTHBtXXrqQH5uIXj5aQMcTSGsFVnspZE
 qBcTo2WhBmTdheyxuNrDqpYvLqlMLp06Lo8Fn6akBt0jL/q8rs+RN8OxEtW5C+qdbHrA
 xlGulxYhifHbNkLmx0bl0G5RpRvYjOvRpLrOFu5xD9jh/Raamk/UnUkas077P3N7pHwH
 9bEY2TxaNf1rL6L6i66PrKUNwb7vqXDDQadXjqhF/rLKhnFaRypYDhqfHFm+KTUtJyoP
 xzpg==
X-Gm-Message-State: AFqh2ko7+3Z/N784Ux9KvWTNBq7CtgD7qwLvwJGg8BWTS1KNOHHxPi4t
 KmredpU6Khx6J2ZlGC8O43c=
X-Google-Smtp-Source: AMrXdXtsyQ/g0ydObzQtuydW00zzcQPCHa93e8S8++oZxPIUUYks7rQE3/UfVGOAV+XksG5eNL2UIg==
X-Received: by 2002:a17:90a:9e5:b0:219:f351:d55 with SMTP id
 92-20020a17090a09e500b00219f3510d55mr48034303pjo.44.1672405023475; 
 Fri, 30 Dec 2022 04:57:03 -0800 (PST)
Received: from [0.0.0.0]
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 c21-20020a17090aa61500b00219463262desm12803623pjq.39.2022.12.30.04.57.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 30 Dec 2022 04:57:03 -0800 (PST)
Message-ID: <e96655a1-a3f0-f70e-069f-77b3caa64a0a@gmail.com>
Date: Fri, 30 Dec 2022 20:56:59 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.6.1
Subject: Re: [PATCH] verifiers: Don't return error for deferred image
To: Leo Yan <leo.yan@linaro.org>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20221222111439.2653118-1-leo.yan@linaro.org>
 <824a569a-70db-b5ca-dd8b-b6c1cef0dc67@gmail.com>
 <Y6RMDzLQBpB9Elbc@leoy-yangtze.lan>
 <78bbedae-e96a-4467-5906-571d07c22cc7@gmail.com>
 <Y6lXoHd8oYBeahIF@leoy-yangtze.lan>
Content-Language: en-US
From: Zhang Boyang <zhangboyang.id@gmail.com>
In-Reply-To: <Y6lXoHd8oYBeahIF@leoy-yangtze.lan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pj1-x1031.google.com
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-1.146, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 30 Dec 2022 12:57:07 -0000

Hi,

On 2022/12/26 16:13, Leo Yan wrote:
> Hi Boyang,
> 
> On Thu, Dec 22, 2022 at 10:37:01PM +0800, Zhang Boyang wrote:
> 
> [...]
> 
>>>> On 2022/12/22 19:14, Leo Yan wrote:
>>>>> When boot from menu and the flag GRUB_VERIFY_FLAGS_DEFER_AUTH is set,
>>>>> grub returns error:
>>>>>
>>>>>     Booting a command list
>>>>>
>>>>>     error: verification requested but nobody cares: (hd0,gpt1)/Image.
>>>>>
>>>>>     Press any key to continue...
>>>>>
>>>>> In this case, the image should be deferred for authentication, grub
>>>>> should return the file handle and pass down to later firmware (e.g.
>>>>> U-Boot, etc) for authentication.
>>>>
>>>> This is probably not what verification framework designed to be. It seems to
>>>> be designed to verify files during GRUB is executing (e.g. check file
>>>> signature if UEFI Secure Boot is enabled).
>>>
>>> Good point.  We expect the solution is grub can defer authentication for
>>> an image and invokes EFI LoadImage service, then EFI loader can load
>>> and verify the image.
>>
>> Since you mentioned "authentication" and "verify", I guess you are
>> using/implementing some kind of secure boot mechanism. Is it an standard
>> UEFI Secure Boot implementation?
> 
> I don't read specification for standard UEFI secure boot, but from my
> very limited understanding, I don't think now I am using a standard
> UEFI secure boot sequence.
> 
> Anyway, I will explain more in below comments.
> 
>> The standard UEFI Secure Boot for Linux works like this (at least on x86):
>>
>> 1) Firmware verifies and loads shim (shimx64.efi), which is signed by
>> Microsoft. (https://github.com/rhboot/shim )
>>
>> 2) shim registers an EFI protocol, to provide an API for verifying files.
>>
>> 3) shim verifies and loads GRUB (grubx64.efi), using certificate embedded in
>> itself. The certificate is generated by vendor (e.g. Debian).
>>
>> 4) GRUB opens kernel image file and loads and executes that file. The key
>> point is, during grub_file_open() of the kernel image, the verifier
>> framework will call shim lock verifier, which calls the API provided by
>> shim, to verify the signature of kernel file. (grub-core/kern/efi/sb.c)
>>
>> In the above example, the kernel is loaded by GRUB, not shim, not EFI
>> firmware. GRUB calls the API provided by shim to verify the kernel.
>>
>> Another example is GRUB can also chainload Windows:
>>
>> 1) 2) 3) is same
>>
>> 4) GRUB invokes EFI firmware's LoadFile() and StartImage(). The verification
>> is completely delegated to EFI firmware. shim is not envolved.
>>
>> In this example, the verification is done by EFI firmware, and GRUB/shim has
>> no control of it. You can't even chainload GRUB itself because it's not
>> signed by Microsoft.
> 
> Very good summary, thanks a lot!
> 
>>> For more specific, now I am debugging U-boot EFI with grub, since U-boot
>>> EFI provides functionality for loading and authentication image (see
>>> efi_load_image() in [1]), this is my purpose to use U-boot EFI to
>>> authenticate kernel image (and even for initrd image).
>>>
>>
>> It seems efi_load_image() is just a wrapper of EFI firmware's LoadFile() and
>> there is no implementation of verification in U-boot?
> 
> This isn't right.  U-boot EFI service verifies image with below flow:
> 
>    efi_load_image()
>      `> efi_load_pe()
>           `> efi_image_authenticate()
> 
>> I'd like to ask what kind of image you are trying to boot/execute? If it is
>> an EFI application, I think you can "chainloader" it and forget U-boot (if
>> U-boot have no verification in it self).
> 
> We want to create a trust of chian:
> 
>    firmware -> U-boot -> GRUB -> Linux kernel image / initrd / grub.cfg
> 
> Comparing against you mentioned solution which uses shim to verify and
> load GRUB, we use U-boot to verify and load GRUB.  Therefore, in our
> implementation we don't use shim verifier for GRUB, and not for later
> Linux kernel image / initrd / GRUB config files.
> 

In my opinion, one problem that shim tries to solve is the so called 
"anti-tivoization" problem in GPLv3 which is used by GRUB2. A user can 
always configure his own shim to allow his own modified GRUB to be 
executed. If your firmware/U-boot doesn't allow user to execute user's 
modified GRUB, there might be a violation of GPLv3. IANAL but I think 
you might want to contact your legal department (if applicable).

>> Let me guess: You are using standard Secure Boot, and want to boot linux
>> kernel image directly signed by keys in EFI firmware, and your GRUB is
>> installed with --disable-shim-lock. If this is what you are doing, you might
>> run into the following situation:
>>
>> 1) During GRUB init, grub_efi_init() detects Secure Boot is enabled, so it
>> calls grub_lockdown(). [grub-core/kern/efi/init.c]
>>
>> 2) grub_lockdown() registers lockdown verifier. [grub-core/kern/lockdown.c]
>>
>> 3) grub_efi_init() also calls grub_shim_lock_verifier_setup(). However,
>> grub_shim_lock_verifier_setup() does nothing because of
>> "--disable-shim-lock" [grub-core/kern/efi/sb.c]
>>
>> 4) During GRUB load linux kernel, the lockdown verifier sets a flag
>> (GRUB_VERIFY_FLAGS_DEFER_AUTH) for kernel file, and expect shim lock
>> verifier to do the verification.
>>
>> 5) However, there is no shim lock verifier. As a security measure, it
>> reports the error "verification requested but nobody cares".
>>
>> So the root cause seems like --disable-shim-lock is broken?
> 
> Excellent analysis, and it's exactly an issue I am facing.
> 

Then I think the root cause is clear now. The problem now comes to 
solution. :)

>> As a workaround, you can use shim: build shim for you platform and install
>> GRUB with shim support.
>>
>> You can also submit a fix to --disable-shim-lock (recommended). However it
>> should be done very carefully. I'm afraid you can't remove the security
>> measure (i.e. the "verification requested but nobody cares") directly. I
>> think it is a good idea to add an EFI verifier (like shim verifier), which
>> use LoadImage() to do verification, and enable it if (and only if)
>> --disable-shim-lock is specified. You can talk to GRUB maintainers about
>> your proposal before coding.
> 
> Thanks a lot for the suggestion.  As you proposed to add an EFI
> verifier, this would be a candidate solution we should consider
> seriously, seems to me, this is a neat way to allow us to hook the
> verifier in U-boot and GRUB.
> 
> However, I found actually we have another choice (though it's not neat
> but it does work after I did some experiments).  We can enable GRUB's
> internal verifier 'gpg', thus we can sign grub.cfg / kernel image
> / initrd with the gpg key and GRUB will use 'gpg' verifier to load
> these images, please note, we sign these files with detached format so
> every file has a corresponding signature file with suffix '.sig'.
> 
> The tricky thing is the kernel image, since GRUB invokes EFI LoadImage()
> to load kernel image, and the kernel image has a self-contained
> signature, so finally the kernel image also will be authenticated by
> U-boot's EFI service.  This means the kernel image will be
> authenticated for twice, one is by GRUB's verifier and another is by
> U-boot's efi_load_image().
> 
> At least it's a pragmatic solution for me, I will check internally if we
> should move forward for using a central place (like U-boot) for all files
> authentication and it also can simplify the key management.
> 
>> The above is what I guess about what's happening. It might be wrong. Please
>> point out if there is something wrong.
> 
> I would like to step back a bit and ask a question: if GRUB doesn't
> enable any crypto verifier and it runs into grub_verifiers_open(), in
> current code grub_verifiers_open() prevents to load kernel image.  In
> this case, here I am confused why we cannot proceed to load kernel
> image?  Or I want to check with maintainers if this patch is still
> valid :)
> 

I think you can modify your patch to only enable that change if 
"--disable-shim-lock" is specified, thus the behavior of verifier 
framework is only changed in this specific situation.

I think another solution is to change lockdown verifier 
(grub-core/kern/lockdown.c), make it not set the 
GRUB_VERIFY_FLAGS_DEFER_AUTH flag if "--disable-shim-lock" is specified, 
so there is no need to change the verifier framework.

Nevertheless, both solution introduce fundamental changes, so I think 
you might want to write to maintainers to ask their opinion. :)

Best Regards,
Zhang Boyang

> Very appreciate your insight comments and suggestions!
> 
> Leo


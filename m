Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o4zt1-0001ht-AT
	for mharc-grub-devel@gnu.org; Sat, 25 Jun 2022 03:07:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53016)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1o4zsz-0001hZ-N7
 for grub-devel@gnu.org; Sat, 25 Jun 2022 03:07:17 -0400
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a]:46903)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1o4zsu-0002yG-Dz
 for grub-devel@gnu.org; Sat, 25 Jun 2022 03:07:17 -0400
Received: by mail-qv1-xf2a.google.com with SMTP id i17so7639877qvo.13
 for <grub-devel@gnu.org>; Sat, 25 Jun 2022 00:07:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=message-id:date:mime-version:user-agent:subject:content-language:to
 :cc:references:from:in-reply-to:content-transfer-encoding;
 bh=V53HgPE9kqk6gjHivtIPMO6pd7+3LGmi7B6e6b4BBK8=;
 b=TUm1XhiE7JeSRFebv640vgjpYmtUOkTnAHgfs+X7Nep6FB867GrmC1fkL3zGzHWo7Z
 ROXgByBgwvj0QLOmKJEL6ulR3o8xCF/SaNx2fvmJhNy7rChmAtxLaPvJT/JOTEnVBFud
 Zm4HSnPvMSY3+zBhOgz5bY9+SgRiwc48R4k1tB8CF9ZUa2YB9dP/5+g7N5S1D0MNB720
 Ipf+f03ePDQu1i70UeKuWS1C0qaBtazDCWXw0P7gEJdkh4eHrOBm0mW6h/EJ4AyrWwsh
 hPXufZymXJGpvck1t9BFLrO2C0b3XYDIzm+88WKkIV390MxW2hvmSKhAkHbD/yTNB1if
 Thpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:cc:references:from:in-reply-to
 :content-transfer-encoding;
 bh=V53HgPE9kqk6gjHivtIPMO6pd7+3LGmi7B6e6b4BBK8=;
 b=7vL6YrraelvxxxOqYVsR/RXaYMxFoi7GjaiabYpA0G4RdC41FB0y+ZDoQD1cbRhjob
 LfAbFwy9A06W7woNzm4hi6f5yi/NrOseY/fwmnp0dsNJGOxAzO6NFvjYod/2x2gwtgOH
 quXR4uZqVzprOmzscLC8kWjEyNMsUlNROfD7IN9w7Px9DuwhlGu5XA2QRdpOemymozqa
 TQ5OXtxd3QM01e536+nSqUG/LgrlLRJkXILMRhPK/MQ3EJ48G05csNYhZ0PvS3IwbrSv
 cJzU81jIIWKFNy6pqMnxC8WZVG/i+/QkL/uFwm5wj+AP4KAX0SMTpskdPn+IQGNGQ8Yi
 HK+w==
X-Gm-Message-State: AJIora9exDkvS0Cnanlk7Pt5aEb8ecqOY2FKd48bUqeKec3PghjvlXKl
 NGstYmRAGx9hE6HJR4y3Vm2FFbce/oM=
X-Google-Smtp-Source: AGRyM1tz6qd3NEiWO/OjvtOjKms4rfUGk+E0xY7KEq96wwSqGrIZK12beiykQJ0D6bGawJLDHnuz1Q==
X-Received: by 2002:a05:622a:1054:b0:306:3216:4f00 with SMTP id
 f20-20020a05622a105400b0030632164f00mr2099357qte.109.1656140831129; 
 Sat, 25 Jun 2022 00:07:11 -0700 (PDT)
Received: from ?IPV6:2602:47:d930:400:9002:16b2:bdbf:6f2b?
 ([2602:47:d930:400:9002:16b2:bdbf:6f2b])
 by smtp.gmail.com with ESMTPSA id
 az14-20020a05620a170e00b006a708baa069sm3579651qkb.101.2022.06.25.00.07.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 25 Jun 2022 00:07:10 -0700 (PDT)
Message-ID: <2bc8df34-431e-3b9f-469e-123ee8f71ad5@gmail.com>
Date: Sat, 25 Jun 2022 03:07:09 -0400
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.1
Subject: Re: [PATCH] configure.ac: warn if stack-protector not allowed
Content-Language: en-US
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, chris.coulson@canonical.com
References: <d700463b3350785961f55a4b4314e0e02549427e.1655244900.git.nvinson234@gmail.com>
 <20220624162850.ahxddr3hld6khxgx@tomti.i.net-space.pl>
 <8ccbc9dc-3327-f2ea-8309-17d88dce67c7@gmail.com>
 <20220624201152.06c72a52@crass-HP-ZBook-15-G2>
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <20220624201152.06c72a52@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf2a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001,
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
X-List-Received-Date: Sat, 25 Jun 2022 07:07:18 -0000

On 6/24/22 21:11, Glenn Washburn wrote:
> On Fri, 24 Jun 2022 14:12:44 -0400
> Nicholas Vinson <nvinson234@gmail.com> wrote:
> 
>> On 6/24/22 12:28, Daniel Kiper wrote:
>>> Adding Chris...
>>>
>>> On Tue, Jun 14, 2022 at 06:19:00PM -0400, Nicholas Vinson wrote:
>>>> Previous version of configure.ac would error out when
>>>> --enable-stack-protector was given and a selected GRUB platform did not
>>>> support the flag.  The new behavior is to warn that the flag is not
>>>> supported and force disable it for that platform.
>>>
>>> Could you explain why do we need this change? I think it is safer to
>>> fail in this case than warn.
>>
>> What happened is I tried to modify Gentoo's GRUB ebuild so it would
>> unconditionally pass --enable-stack-protector to configure. However, the
>> ebuild also has a GRUB_PLATFORMS variable which allows it to build for
>> multiple GRUB platforms simultaneously for. For me the value of that
>> variable is set to "pc efi-64". Therefore, when I tried to install GRUB
>> the build would fail because the GRUB "pc" platform does not support
>> --enable-stack-protector.
>>
>> This essentially means that for any wrapper script that has some
>> variation of:
>>
>>       for p in SELECTED_GRUB_PLATFORMS; \
>> 	do configure --enable-stack-protector \
>> 	--with-platform${P} ... || die; \
>>       done
>>       make
>>
>> will fail to build if SELECTED_GRUB_PLATFORMS contains a platform that
>> does not support SSP.
>>
>> Therefore, the only way to work-around this issue is to modify the above
>> for-loop, so it conditionally passes '--enable-stack-protector' to
>> configure.
>>
>> If I modify the above example to have the conditional list, its behavior
>> is effectively the same as the change I'm proposing (sans warning
>> message). However, it does mean that the list of SSP supported platforms
>> is now in 2 places. One in the configure script and one in my
>> hypothetical for-loop. Furthermore, if the second list is not properly
>> maintained it could mistakenly disable SSP for a platform that later
>> gained support for it.
>>
>> In this particular case, the safety of warn vs error is about the same
>> and switching the statement to warn makes it easier to automate building
>> multiple GRUB platforms while passing '--enable-stack-protector' to
>> configure.
> 
> I've run across this issue too and support doing something about it for
> the reasons listed here. I'm fine with the current implementation.
> However, I think a better solution would be to have
> '--enable-stack-protector=warn' issue a warning when it can not be
> enabled and '--enable-stack-protector' or
> '--enable-stack-protector=yes' be the current behavior.
> 
> Glenn
> 

Currently --enable-stack-protector accepts 'yes' and 'strong' as
arguments, and is used to select between '-fstack-protector' and
'-fstack-protector-strong'.

To keep that behavior and allow for the builder to choose between a
warning and an error might require a new switch.

Otherwise, I propose dropping -fstack-protector support and let
--enable-stack-protector=[yes,warn] always enable
-fstack-protector-strong.

Thanks,
Nicholas Vinson

>>
>> Thanks,
>> Nicholas Vinson
>>
>>>
>>>> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
>>>> ---
>>>>    configure.ac | 3 ++-
>>>>    1 file changed, 2 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/configure.ac b/configure.ac
>>>> index 57fb70945..9bdc102b2 100644
>>>> --- a/configure.ac
>>>> +++ b/configure.ac
>>>> @@ -1349,7 +1349,8 @@ if test "x$enable_stack_protector" = xno; then
>>>>        TARGET_CFLAGS="$TARGET_CFLAGS -fno-stack-protector"
>>>>      fi
>>>>    elif test "x$platform" != xefi; then
>>>> -  AC_MSG_ERROR([--enable-stack-protector is only supported on EFI platforms])
>>>> +  AC_MSG_WARN([--enable-stack-protector is only supported on EFI platforms])
>>>> +  enable_stack_protector=no
>>>>    elif test "x$ssp_global_possible" != xyes; then
>>>>      AC_MSG_ERROR([--enable-stack-protector is not supported (compiler doesn't support -mstack-protector-guard=global)])
>>>>    else
>>>> --
>>>> 2.35.1
>>>
>>> Daniel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel


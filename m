Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o4nno-0005sv-0u
	for mharc-grub-devel@gnu.org; Fri, 24 Jun 2022 14:13:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46522)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1o4nni-0005sU-1Z
 for grub-devel@gnu.org; Fri, 24 Jun 2022 14:13:05 -0400
Received: from mail-qv1-xf34.google.com ([2607:f8b0:4864:20::f34]:45927)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1o4nng-0007lE-FN
 for grub-devel@gnu.org; Fri, 24 Jun 2022 14:13:01 -0400
Received: by mail-qv1-xf34.google.com with SMTP id n15so5647903qvh.12
 for <grub-devel@gnu.org>; Fri, 24 Jun 2022 11:12:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=message-id:date:mime-version:user-agent:subject:content-language:to
 :cc:references:from:in-reply-to:content-transfer-encoding;
 bh=Z1m7Se4d3rUvcYzKrGLG65shD2gFBkXBpM7JQb6OVMQ=;
 b=bblHiGHaS1DtDg5Pv2cdV+61cigemH+4q7ovoUIPh5Ra/mJbbkKaS4KopGl9VSYI8K
 lFvvhzNjyKKGKybSvsibXw0rXtRuzbhJjoNK0g9E0KAFm72BS0DojQBaNO1Qwyi2+c8S
 6DJ7DNpQBsDZuuZuWcrznjwUmbuos26wicL6CFOSVylOVdmsp/CaoxNteoQt+pmCyf1T
 pXLgiyC5ZVkmUn56/XpAWkyLwN+lNTAikBXar6F/668PUew9EJx8n0A/UzdUu9eLseGb
 gsDBQ/ocb9VEKhVnXIaakZdvzTBQmSo51Zt3GatGOzoKx8ZUMaeLqiOlyAXGQsrmEj8s
 /3dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:cc:references:from:in-reply-to
 :content-transfer-encoding;
 bh=Z1m7Se4d3rUvcYzKrGLG65shD2gFBkXBpM7JQb6OVMQ=;
 b=ZZARqxPAxX1SBZyessPUyItCmm3JLQZZcp840R35HHDrgeZ3gV66h66UcDP94zglWd
 KEjk7IcSTW0mxGvYSmvVhQQ2dTP2l2cPstYtL0Gfk5qQvD9x2hDEhz4NC/dCITVu13+3
 5DSEncUxKIXxUyH9+RfAXHYYLCul4IqUjauj6LfvX0w6ZgpDDX+ARdK2CpL3LGnqLUYY
 g4SZhB3vJGTBygCw+6FhVV9y4pA8fXGIaHo8zWLDCJi7DQca7xJPl1XkRxubaxKAgfpz
 HZXG0yb+GgguYEBWtnoBAMpYaNOJtjdy+doM/LYNYtDErsIx7gfa7KX/Ty456Yn11TnP
 +oRw==
X-Gm-Message-State: AJIora9XAWKTk44eF/5N+HB7g5zB0btKB3B/sHps3tztU39jZZgJE+Uz
 HjVuyCch+LqCsSREOBLtL9GvlCD5o0M=
X-Google-Smtp-Source: AGRyM1s442jjnlsjjS559LOCTDeh/8oMCwTtVQDuuHdicsUsFNXF8WuBDxLx2iJ4Q1Pm+wlY6RQWKw==
X-Received: by 2002:a05:622a:1646:b0:305:955:9cf6 with SMTP id
 y6-20020a05622a164600b0030509559cf6mr165632qtj.407.1656094366186; 
 Fri, 24 Jun 2022 11:12:46 -0700 (PDT)
Received: from ?IPV6:2602:47:d930:400:9002:16b2:bdbf:6f2b?
 ([2602:47:d930:400:9002:16b2:bdbf:6f2b])
 by smtp.gmail.com with ESMTPSA id
 o8-20020ac841c8000000b00304e1709b1esm1777768qtm.43.2022.06.24.11.12.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 24 Jun 2022 11:12:45 -0700 (PDT)
Message-ID: <8ccbc9dc-3327-f2ea-8309-17d88dce67c7@gmail.com>
Date: Fri, 24 Jun 2022 14:12:44 -0400
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.1
Subject: Re: [PATCH] configure.ac: warn if stack-protector not allowed
Content-Language: en-US
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, chris.coulson@canonical.com
References: <d700463b3350785961f55a4b4314e0e02549427e.1655244900.git.nvinson234@gmail.com>
 <20220624162850.ahxddr3hld6khxgx@tomti.i.net-space.pl>
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <20220624162850.ahxddr3hld6khxgx@tomti.i.net-space.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f34;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf34.google.com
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
X-List-Received-Date: Fri, 24 Jun 2022 18:13:06 -0000

On 6/24/22 12:28, Daniel Kiper wrote:
> Adding Chris...
> 
> On Tue, Jun 14, 2022 at 06:19:00PM -0400, Nicholas Vinson wrote:
>> Previous version of configure.ac would error out when
>> --enable-stack-protector was given and a selected GRUB platform did not
>> support the flag.  The new behavior is to warn that the flag is not
>> supported and force disable it for that platform.
> 
> Could you explain why do we need this change? I think it is safer to
> fail in this case than warn.

What happened is I tried to modify Gentoo's GRUB ebuild so it would 
unconditionally pass --enable-stack-protector to configure. However, the 
ebuild also has a GRUB_PLATFORMS variable which allows it to build for 
multiple GRUB platforms simultaneously for. For me the value of that 
variable is set to "pc efi-64". Therefore, when I tried to install GRUB 
the build would fail because the GRUB "pc" platform does not support 
--enable-stack-protector.

This essentially means that for any wrapper script that has some 
variation of:

     for p in SELECTED_GRUB_PLATFORMS; \
	do configure --enable-stack-protector \
	--with-platform${P} ... || die; \
     done
     make

will fail to build if SELECTED_GRUB_PLATFORMS contains a platform that 
does not support SSP.

Therefore, the only way to work-around this issue is to modify the above 
for-loop, so it conditionally passes '--enable-stack-protector' to 
configure.

If I modify the above example to have the conditional list, its behavior 
is effectively the same as the change I'm proposing (sans warning 
message). However, it does mean that the list of SSP supported platforms 
is now in 2 places. One in the configure script and one in my 
hypothetical for-loop. Furthermore, if the second list is not properly 
maintained it could mistakenly disable SSP for a platform that later 
gained support for it.

In this particular case, the safety of warn vs error is about the same 
and switching the statement to warn makes it easier to automate building 
multiple GRUB platforms while passing '--enable-stack-protector' to 
configure.

Thanks,
Nicholas Vinson

> 
>> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
>> ---
>>   configure.ac | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/configure.ac b/configure.ac
>> index 57fb70945..9bdc102b2 100644
>> --- a/configure.ac
>> +++ b/configure.ac
>> @@ -1349,7 +1349,8 @@ if test "x$enable_stack_protector" = xno; then
>>       TARGET_CFLAGS="$TARGET_CFLAGS -fno-stack-protector"
>>     fi
>>   elif test "x$platform" != xefi; then
>> -  AC_MSG_ERROR([--enable-stack-protector is only supported on EFI platforms])
>> +  AC_MSG_WARN([--enable-stack-protector is only supported on EFI platforms])
>> +  enable_stack_protector=no
>>   elif test "x$ssp_global_possible" != xyes; then
>>     AC_MSG_ERROR([--enable-stack-protector is not supported (compiler doesn't support -mstack-protector-guard=global)])
>>   else
>> --
>> 2.35.1
> 
> Daniel


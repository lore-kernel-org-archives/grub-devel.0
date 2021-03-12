Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lKrWD-0003gs-Sg
	for mharc-grub-devel@gnu.org; Fri, 12 Mar 2021 18:48:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39876)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1lKrWC-0003gU-Ls
 for grub-devel@gnu.org; Fri, 12 Mar 2021 18:48:32 -0500
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333]:34067)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1lKrW9-0001Pc-VD
 for grub-devel@gnu.org; Fri, 12 Mar 2021 18:48:32 -0500
Received: by mail-ot1-x333.google.com with SMTP id n23so4363168otq.1
 for <grub-devel@gnu.org>; Fri, 12 Mar 2021 15:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=subject:to:cc:references:from:message-id:date:user-agent
 :mime-version:in-reply-to:content-language:content-transfer-encoding;
 bh=IbzbKBbBR3BJJ8XoZo8S6DcAagQHN3Gsh6xgmoMNZhw=;
 b=duqEGlEP/oz1lfBeZAaE4hg+Y8faNnG8k8jDnE6kC4mKDv5wydc7yNU9hRIL5M+XwH
 ZQzs9GDiRTvQrgaEfzIJOx+SJ6MA9jMN6Sm00jurXb0vu1yUDxHGk/JsW1EBsEH5T1ec
 Ahp0Ae78aq7UHXXLJ6OZkEIA0pOpyRejGno6UJwxOtzDihYb41e2OY7Fe8Zw206w2IvU
 +SiJbMSoBXjAXTRC6hQktYr3ifQo+FntJW+owsV1UevK33spDKQaym6Qw4FTc6Z10mDi
 Avgq9UoPVpZxktK0/BCislDWW3sxsyxpKj2NTsEaVjeKWZ3frk/UEFeQZgXZCtkPWvaF
 xbVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=IbzbKBbBR3BJJ8XoZo8S6DcAagQHN3Gsh6xgmoMNZhw=;
 b=PpSAe4RTxZ3ApRqJUJcp8WmKBXRw0bq9ytzz2EGXlkXC7C+v+2Cl8XMiaQ6YcHijAs
 B33fQfo5pCXuEDxz+HZVsjWUtkEdTAErh8y2+rc3J/DxpyRXQQWHUYaFKQ5KEpGibnDO
 JQ5eOqgFJCjy3Vdj1OB0i7xD93vzuvrSLHTcmmH6te+IFaL6Z/ShnwUZTBjMelARwsFY
 yBLzEr9koBcFSEQ3PI9YD0zNlmD+SS8awbx/2MAz/SAKONygoMVXJA3jcrOHig3SySJR
 mF1/lO9UEtlPaUtzgscIBO2bUQfV5VmXIvaFJpF5NZDPbbMU95P6CFGUHxbywR90Musk
 2fZA==
X-Gm-Message-State: AOAM532+x0Pmq3nwMyuv/LTf981cAIokTO5h0OoVCxoDvn4U3IFEHj/W
 gTRS9XguzNKtTH2+m/yl6c+J5jK9Xoo=
X-Google-Smtp-Source: ABdhPJx7eDdoTIzTcYDo/l6xUnDyJnjIQMD2lPCdHcWuyr/3f5KOGstGHaaWmhNhT8XsPZJULTJ0Yg==
X-Received: by 2002:a9d:74d0:: with SMTP id a16mr5163230otl.21.1615592908554; 
 Fri, 12 Mar 2021 15:48:28 -0800 (PST)
Received: from [192.168.0.91] (cpe-70-94-157-206.satx.res.rr.com.
 [70.94.157.206])
 by smtp.gmail.com with ESMTPSA id k68sm2215096otk.28.2021.03.12.15.48.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 12 Mar 2021 15:48:27 -0800 (PST)
Subject: Re: GRUB 2.06~rc1 released
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
References: <20210312195745.42xh57cmbk5lxspd@tomti.i.net-space.pl>
 <7784ab76-673e-23b4-80d7-6a8a9456bf8d@gmail.com>
 <20210312171530.405df327@crass-HP-ZBook-15-G2>
From: Bruce Dubbs <bruce.dubbs@gmail.com>
Message-ID: <95f2e6a5-1715-389b-73fe-6d3dea97369a@gmail.com>
Date: Fri, 12 Mar 2021 17:48:27 -0600
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20210312171530.405df327@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::333;
 envelope-from=bruce.dubbs@gmail.com; helo=mail-ot1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 12 Mar 2021 23:48:32 -0000

On 3/12/21 5:25 PM, Glenn Washburn wrote:
> Hi Bruce,
> 
> On Fri, 12 Mar 2021 15:30:01 -0600
> Bruce Dubbs <bruce.dubbs@gmail.com> wrote:
> 
>> On 3/12/21 1:57 PM, Daniel Kiper wrote:
>>> Hi all,
>>>
>>> The GRUB maintainers are proud to announce the GRUB 2.06~rc1 that
>>> has been just released.
>>
>> Congratulations.
>>
>> For LFS, we do a very simple build in a sparse environment.  Here are
>> a few observations.
>>
>> We use:
>>
>> ./configure --prefix=/usr          \
>>               --sbindir=/sbin        \
>>               --sysconfdir=/etc      \
>>               --disable-efiemu       \
>>               --disable-werror
>>
>> That works cleanly.  However there are two files that generate
>> warnings:
>>
>> ./grub-core/script/parser.y:92.1-12: warning: deprecated directive:
>> ‘%pure-parser’, use ‘%define api.pure’ [-Wdeprecated]
>>      92 | %pure-parser
>>         | ^~~~~~~~~~~~
>>         | %define api.pure
>>
>> ./grub-core/script/parser.y: warning: fix-its can be applied.  Rerun
>> with option '--update'. [-Wother]
>>
>> grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function
>> ‘do_setkey’: grub-core/lib/libgcrypt-grub/cipher/rijndael.c:229:9:
>> warning: suggest braces around empty body in an ‘if’ statement
>> [-Wempty-body] 229 |         ;
>>         |         ^
>>
>> grub-core/lib/libgcrypt-grub/cipher/rijndael.c:352:21: warning:
>> comparison of integer expressions of different signedness: ‘int’ and
>> ‘unsigned int’ [-Wsign-compare]
>>     352 |       for (i = 0; i < keylen; i++)
>>         |                     ^
>>
>> It seems that the above is run twice by make, but the fixes are
>> trivial.
> 
> I'm curious, what compiler and version are you using?

$ gcc --version
gcc (GCC) 10.2.0

$ bison --version
bison (GNU Bison) 3.7.5

>> For make check, I get 43 failures.  Many appear to be due to our
>> sparse environment.  In most cases I think these tests should be SKIP
>> instead of FAIL, but I'll follow up with a more detailed report later.
> 
> I'm looking forward to the report. I think ideally the tests should use
> a very minimal common set of utilities (with some obvious exceptions
> like qemu and mkfs.*). The tests should only SKIP if its not an
> appropriate test for the configured target. More likely, they should
> ERROR to indicated that there was a failure to run the test, not a
> failure of what the test was testing. This lets the tester know that
> there's likely an environmental issue that needs to be fixed to get
> tests working as they should.

That's an interesting perspective.  To my mind the failure of a test can 
be due to a problem with the grub code, the grub test, or the 
environment of the test system.  In my case I'm sure that most of the 
failures, if not all, are due to the test environment.  In my full 
environment, I only have qemu-system-x86_64, so I'll need to fix that. I 
should have everything else needed, but need to double check.

   -- Bruce



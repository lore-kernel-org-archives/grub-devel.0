Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHBCf-00085i-Jh
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 15:01:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35614)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1lHBCX-000851-SQ
 for grub-devel@gnu.org; Tue, 02 Mar 2021 15:01:02 -0500
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331]:40795)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1lHBCV-0001DR-EB
 for grub-devel@gnu.org; Tue, 02 Mar 2021 15:01:01 -0500
Received: by mail-ot1-x331.google.com with SMTP id b8so21211908oti.7
 for <grub-devel@gnu.org>; Tue, 02 Mar 2021 12:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=subject:to:references:from:message-id:date:user-agent:mime-version
 :in-reply-to:content-language:content-transfer-encoding;
 bh=QIxqgYZ3fRbAZtpJHdozMfXLFG0DG5dy9Pfc1cbNHYI=;
 b=RScQT8Z0LHOuSuTDAkYRoNyGXnUmQ1PxgxbzKqv5ti8IsnG1sYtMPlDWcQQPYipS4o
 ZHvK9nAsOpClmttjbiJES6TcYZ3yaL6XSt4qq16gLhfHLkdeH1HVPfZIFjDJJfA6megb
 7/VLvnzdPnrwnVadR1kDaOm1Kt4JdqnMTlOFTq9U9HyoNabDwYy30i2uBTfjj9kpLBY7
 NEa0B2V7BjduWd4qYapJ+bTA/vH94z3flYhda2SeSfDuJZYuO1TcuuDxLkXSDVDGCrOQ
 DK936Faw4wWZuf90o7/HJrM+x6pyNEh0WqQ6sSFqNp0Fk8yvjd9jaVhGx14tw7J8FwjQ
 PUUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=QIxqgYZ3fRbAZtpJHdozMfXLFG0DG5dy9Pfc1cbNHYI=;
 b=tTLqHpi8laUFBzc8nl+FAwXUT6DXjuC20g+P0C31uGwpdN/EaljCpvhIpAdZg/4vfK
 Mk9Kwwi9SVO4GsTjN8IAaz+Ldhu7Yq/tup5o5v4AJ7oWVNei2OiNANbOnGMWapDpYjr7
 Sco1k9K5F7Kh0NbidgPIOPe3F9AZn7VAArEBUcP3wj6/FndTCOvs7QwQDB9HQPincx4S
 IJmwefS6lNntjgl4yukUZI9RbDHsi9Wf4uh4OHAkjYZU4fbeJGbEq7G0DcCg+AYXV1ZS
 NMPvx7WxcYeeyo6QmkoDAEMHB1qziOVeXrW9ysKtE5x5uZK8JOFEWdNp9+LsWLZs8/yT
 tO0g==
X-Gm-Message-State: AOAM530ItlRh41DUErBe5JQcvH+oTHo+eFY+dR6v1O+1wFqmqa4RGdjR
 uOCHMVtZ+j2RDJpe1ADd4VtenUAHDDM=
X-Google-Smtp-Source: ABdhPJzbOn24YqctnWpi84zNRTaNE4QTun1d9Js6hqSeUoRbmBFnpHZR1ySw0xcS5yPiyJbaXyxuuw==
X-Received: by 2002:a9d:6048:: with SMTP id v8mr19296272otj.58.1614715257366; 
 Tue, 02 Mar 2021 12:00:57 -0800 (PST)
Received: from [192.168.0.91] (cpe-70-94-157-206.satx.res.rr.com.
 [70.94.157.206])
 by smtp.gmail.com with ESMTPSA id t145sm2194811oie.10.2021.03.02.12.00.56
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 02 Mar 2021 12:00:56 -0800 (PST)
Subject: Re: [SECURITY PATCH 000/117] Multiple GRUB2 vulnerabilities -
 2021/03/02 round
To: grub-devel@gnu.org
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <438b7657-f167-63fe-1989-90b5eac8ec31@physik.fu-berlin.de>
From: Bruce Dubbs <bruce.dubbs@gmail.com>
Message-ID: <58b56c0b-1f94-7a64-7423-15e65835ef6c@gmail.com>
Date: Tue, 2 Mar 2021 14:00:56 -0600
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <438b7657-f167-63fe-1989-90b5eac8ec31@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::331;
 envelope-from=bruce.dubbs@gmail.com; helo=mail-ot1-x331.google.com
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
X-List-Received-Date: Tue, 02 Mar 2021 20:01:03 -0000

On 3/2/21 1:37 PM, John Paul Adrian Glaubitz wrote:
> Hi Daniel!
> 
> On 3/2/21 7:00 PM, Daniel Kiper wrote:
>> The BootHole vulnerability [1][2] announced last year encouraged many people to
>> take a closer look at the security of boot process in general and the GRUB
>> bootloader in particular. Due to that, during past few months we were getting
>> reports of, and also discovering various security flaws in the GRUB ourselves.
>> You can find the list of most severe ones which got CVEs assigned at the end of
>> this message. The patch bundle fixing all these issues in the upstream GRUB
>> contains 117 patches.
> 
> Huge thanks and kudos to everyone involved fixing all these vulnerabilities!
> 
> Given the amount of patches, wouldn't it make sense to push an RC candidate
> for 2.06 in the near future so that distributions can start shipping the pre-
> release and avoiding to carry this large amount of patches?

It makes sense to not rely on distros to do the job of GRUB.  It's time 
to get on a release schedule and stick to it.  Very complex packages 
like gcc, glibc, and binutils are on a six month schedule.  Why not GRUB?

 From https://ftp.gnu.org/gnu/grub/:
grub-1.99.tar.gz	2011-05-14
grub-2.00.tar.gz	2012-06-27
grub-2.02.tar.gz	2017-04-26
grub-2.04.tar.gz	2019-07-05
grub-2.06.tar.gz        202?-??-??

If you are waiting for perfection, you will never get there.

   -- Bruce


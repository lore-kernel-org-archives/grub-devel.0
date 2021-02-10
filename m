Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l9zMA-0004lb-Uy
	for mharc-grub-devel@gnu.org; Wed, 10 Feb 2021 18:57:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51622)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1l9zM9-0004lS-F9
 for grub-devel@gnu.org; Wed, 10 Feb 2021 18:57:13 -0500
Received: from mail-il1-x130.google.com ([2607:f8b0:4864:20::130]:42340)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1l9zM2-0003aY-Lv
 for grub-devel@gnu.org; Wed, 10 Feb 2021 18:57:13 -0500
Received: by mail-il1-x130.google.com with SMTP id z18so3560632ile.9
 for <grub-devel@gnu.org>; Wed, 10 Feb 2021 15:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=mhcFr2nl9ftGaeXqeVushrE8ngrJLY5G/EfhZvtktzs=;
 b=xTCLApbfcQkfVrzl4OW8VJGFPuOUsO/Cr3uP2UpmYqPmV1J6bsGpcaHjD5Ty2QpiSS
 qtcMTOihjySLa9Ddls7P5XxPXEam9DTdgpMEw95LTLxUbdd1yj0fCBft+GbrKbIQZFPj
 E2mdXNSim5enC/kEJciPqVp0XkXoIFmzMvEG2IKlUwEIJsx5Ugjgdpe+FVumTV7lRIl7
 qUW3IgH4Rm0uYKTD4AiqzBjsCldUVgOEEYC5dnRm5g0jG+6Ya6Tv0jzirJmaIUgnzz/1
 Lk46JmzYVHAK+UO1kpc0qBrZFd3+sOQI3fLB0Qvw/edDrkAJj29lT6at1esYmEQWI//q
 NcXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=mhcFr2nl9ftGaeXqeVushrE8ngrJLY5G/EfhZvtktzs=;
 b=bOUfw3LtwNKvpjl9VpWB3yoo7UXANteE9TjDtUqmOibqV/s6FG2vXqx3Wn5PHTlTsz
 zVpqz7yfLgG6RZaaw5F6ovqh3A1fua6huFGGFOuKRXlQyvgkED9qUsfNx5BE5E7TEB/O
 Xy+z2NXFSgEp8mEk8qyoKV1Pb4aQKOYWZphvm8DOak2qx8p0PGeXDEnvv4BlEeuhyrMA
 HwotN6SRIgRskudSgLQVJC/GCDtm0JPZluaZn46w+GmzDkO63WuWwy2kniaLSLjK0/t2
 WG6yRk4Lo+UFHQ/Z6xClI9ay7HrfFTqxHufjn3dRl88nNyAPZ1FTZiXfZZfSgkBbDArj
 tU1g==
X-Gm-Message-State: AOAM533+Nn8FrCd7qotFAxYTAydHV8d8ifer9QLJn662TFSV04lgOioZ
 0xJTaB31nVB6WpQajNZ0gUEWJUr8+poPfw==
X-Google-Smtp-Source: ABdhPJxroD4FUOAOAXNpKn0xCrkZTLWekaqPvierXz3irSXFMts+Pyn1c4flBl4EMtO/V2GMCdU/DA==
X-Received: by 2002:a05:6e02:de3:: with SMTP id
 m3mr3450130ilj.107.1613001425138; 
 Wed, 10 Feb 2021 15:57:05 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id b1sm1623061iob.42.2021.02.10.15.57.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 10 Feb 2021 15:57:04 -0800 (PST)
Date: Wed, 10 Feb 2021 17:57:00 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Collecting GRUB 2.06 test results
Message-ID: <20210210175700.6adffd52@crass-HP-ZBook-15-G2>
In-Reply-To: <d593c97c-2192-d2e9-9a1a-b02f6bcfec7c@physik.fu-berlin.de>
References: <8e104d39-daca-9e8f-a47a-124ed7e47085@physik.fu-berlin.de>
 <50631906-0e1a-7651-59db-f1c3c5b00cb2@physik.fu-berlin.de>
 <20210210132159.0d75a82a@crass-HP-ZBook-15-G2>
 <d593c97c-2192-d2e9-9a1a-b02f6bcfec7c@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::130;
 envelope-from=development@efficientek.com; helo=mail-il1-x130.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 10 Feb 2021 23:57:13 -0000

On Wed, 10 Feb 2021 20:29:41 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> Hello Glenn!
> 
> On 2/10/21 8:21 PM, Glenn Washburn wrote:
> > Thanks for this these tests. Are you running these tests on the
> > same architecture that you're testing? Or, for instance, running the
> > tests for all architectures on say x86_64?
> 
> Those were all tested on native hardware with a few exceptions:
> 
> - 32-bit PowerPC tests were run on a 64-bit PowerPC machine
> - 32-bit MIPS tests were run on a 64-bit MIPS machine
> 
> I do have an iBook G4 and could run the 32-bit PowerPC tests there.
> 
> (Now I'm actually not sure anymore whether I ran the 32-bit PowerPC
>  tests on the G4, but I can still do that. The machine is next to
>  me, just currently powered off).

Ok, I'm glad you're running the tests on native hardware and in that
case I'm not surprised most of the qemu tests aren't running because I
assume that qemu is not on most of the non x86 platforms. Perhaps we
should have the tests show as SKIPPED when the appropriate qemu binary
can not be found.

> > I'd like to note that it appears that these tests do not perform
> > most of the various filesystem tests.
> 
> I ran the tests with "make check" (or "make test"), I did not make
> any modifications. If some tests were not run that's because GRUB does
> not enable them on the target in question.

That's technically true, but not the whole story. GRUB is not enabling
the filesystem tests because you don't have your target environment
setup such that the tests will be enabled. The filesystem tests require
filesystem tools (eg. e2fsprogs for ext* fs tests). You might try
installing the prerequisites needed by the tests, and then seeing if
they run.

> > Also, I believe mips arch is not being tested here. And it appears
> > that none of the qemu tests for mipsle are being run due to not
> > having qemu for that arch installed.
> 
> What do you mean by "here"?

I mean that it appears to me that you don't have tests for the mips
arch, only mipsle. I'm not very familiar with mips, so I may be
confusing. My understanding is that there are big and little endian
variants of the mips architecture, and 32 vs 64 bit variants. I
understand mipsle to indicate the little-endian variant, but GRUB
supports the big endian variant as well. It seems to me that you only
have test logs for the 32 and 64 bit little endian variants.

> > None of the qemu tests are being run for most of the architectures
> > (I also haven't figured out how to get them to run on most
> > architectures). But I have gotten the qemu tests to run for arm and
> > arm64, which they are not running in your tests. What is especially
> > odd, is that for armhf grub-shell is looking for 'qemu-system-i386'
> > and not finding it. But it should be looking for the arm qemu
> > variant.
> > 
> > For completeness, The risc architecture is not being tested either.
> > Yes, I know most tests fail because of a bug. Are we considering it
> > an unsupported platform because its unusable, even though it can be
> > built?
> 
> I currently do not have access to a RISC-V machine yet. I have
> preordered one and also applied for a developer machine from SiFive,
> but I haven't gotten any yet.
>
> > Where is the list of architectures "supported" by GRUB? Or is it all
> > the ones allowed to be built by master?
> 
> You can see that by looking at the configure.ac. It's basically all
> targets that build more than just the utilities.

Great, that's what I was thinking. I notice that it appears you're not
testing every supported target, just one target from each architecture.
For instance, you're not testing and i386 build of the ieee1275 or efi
platforms. 

Since you're not using qemu on the non-x86 platforms, I'm not sure if
testing the various platforms of other architectures would be worth
while (eg. arm-coreboot and arm-efi). Perhaps someone more
knowledgeable than I can weight in.

Glenn


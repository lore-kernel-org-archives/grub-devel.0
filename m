Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIumM-0003hr-2Q
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2021 11:25:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52546)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mIumK-0003he-0I
 for grub-devel@gnu.org; Wed, 25 Aug 2021 11:25:24 -0400
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b]:43734)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mIumF-0004NM-Ne
 for grub-devel@gnu.org; Wed, 25 Aug 2021 11:25:23 -0400
Received: by mail-pl1-x62b.google.com with SMTP id n12so3106029plk.10
 for <grub-devel@gnu.org>; Wed, 25 Aug 2021 08:25:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:subject:in-reply-to:references:date:message-id:mime-version;
 bh=fZKvnCthGGsCkalhherZtSuco++H/08VrFUX9puCp7Y=;
 b=E6m4RS1NTOGnBzpx7hOdvwLq0cPtH+YOUtjG7rk0zqBOewQ+6UFxrlWVXNLskAoEPD
 RckNWWmD2hLn/b9ZcXWuEQdP9fc24GrttiEYCAiXgpi/FOGCeh1x7N8jSf7o7fvkcTO9
 6j0hqWsoVUW1fWETZQ61Z/Igq2gnvBcqUMCfc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=fZKvnCthGGsCkalhherZtSuco++H/08VrFUX9puCp7Y=;
 b=fZcx567A3XAXTikECs29YSF3VoJYj3dF1HWFojBid7hXFQS3XNOlp1EAsdl/SOgYlE
 xRBLDMDdirzfHImaZj1sucLRhnD7cuBJouOfaIrGRvElVg1e6FARaXquIZIj89DIR0Bi
 xEeQKTy6xO5zY++NbePoGjG3QSOrZrQfhqo+u66nwAfL441YOJ3S/2omO60YNfbY2Kf0
 j7MdUyIK4OxAWifLnI15s6T2xmxzeJLH2MUuXMvF74PSV9w/BPpIwV+KOlN1pn2Sxdby
 IgY5WH990AHfb2OyGaQmlofnWV/LVc/z+SdGmRYnKr1AesXNu8exVDZq8CBtrQlmRcuh
 QbIQ==
X-Gm-Message-State: AOAM530KXQCnyKFDJcRdOXQMA0GFb7idWapej86Mbgb/hP1er4/uqdVQ
 948Jg9eonLQEPxjUwEwKQXDBAA==
X-Google-Smtp-Source: ABdhPJxptewObsiDzGlk/A9P3nagzlXv2GBz2TTrnwB4ujMjaEE0s1D2l2aTPq2FUoQ46/FuLIzHlQ==
X-Received: by 2002:a17:903:10d:b0:136:df1:74ed with SMTP id
 y13-20020a170903010d00b001360df174edmr8856699plc.11.1629905117705; 
 Wed, 25 Aug 2021 08:25:17 -0700 (PDT)
Received: from localhost ([2001:4479:e200:df00:f194:dcad:4a94:3d9])
 by smtp.gmail.com with ESMTPSA id o6sm50592pjk.4.2021.08.25.08.25.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Aug 2021 08:25:16 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>, The development of GNU GRUB
 <grub-devel@gnu.org>
Subject: Re: [RFC PATCH 0/7] Support writing grub modules in Rust
In-Reply-To: <6a29dff2-0361-b252-2da8-0d2e5d3ced8f@gmx.de>
References: <20210824133243.3296813-1-dja@axtens.net>
 <6a29dff2-0361-b252-2da8-0d2e5d3ced8f@gmx.de>
Date: Thu, 26 Aug 2021 01:25:13 +1000
Message-ID: <875yvt8s2u.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=dja@axtens.net; helo=mail-pl1-x62b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 25 Aug 2021 15:25:24 -0000

Heinrich Schuchardt <xypron.glpk@gmx.de> writes:

> On 8/24/21 3:32 PM, Daniel Axtens wrote:
>> grub is a trusted component of the secure boot process, including
>> "traditional" GPG-based secure boot, UEFI-based secure boot, and the
>> WIP secure boot process using appended signatures. Most of grub is
>> written in C and has suffered from a number of memory-unsafety issues
>> in the past, something about which many of us have very distinct and
>> unpleasant memories!
>>
>> Rust is a systems programming language suitable for low-level
>> code. Rust can provide strong compile-time guarantees about memory
>> safety. It also is reasonably easy for Rust code to interoperate with
>> C.
>>
>> Grub's modular design may work in our favour here. Potentially
>> vulnerable components such as image and file-system parsers are
>> written as individual modules. Can we progressively rewrite these
>> modules in a safer language?
>>
>> This patch set provides my efforts so far in making this possible.
>>
>> It allows a module written almost entirely in Rust to be built and
>> run (in qemu) on x86_64-{emu,efi}, arm64-efi and powerpc-ieee1275.
>>
>> It still needs work, but it's at the stage where it's not entirely
>> trivial, and where I want to start getting more feedback on it.
>>
>> There are a few comments on things that need to be changed further on
>> in the series, but I think the biggest overarching change we probably
>> want to move towards doing more of what the Rust for Linux (kernel)
>> project has done: drop Cargo and build everything (except tests)
>> directly with rustc. This is a pain because Cargo is magic, but it
>> will resolve some hairy issues.
>>
>> (For example, currently on x86_64 platforms you can't have multiple
>> Rust modules because each defines a __rust_probestack intrinsic
>> despite my attempts to disable it. IMO that's a rustc bug and I have
>> reported it. But, there are other intrinsics that Rust code could
>> validly call, and we don't want implementations linked into each
>> module, we want the modules to call into the kernel. This is - as far
>> as I can tell - impossible to do with Cargo builds; we need finer
>> control.)
>>
>> Another big issue where we want to follow the Rust for Linux project
>> is how to handle failing allocations: by default in Rust that kills
>> your program (!), a situation which is entirely unacceptable for the
>> linux kernel. It's also unacceptable in Grub, so we should figure out
>> how they avoid it and learn from them.
>>
>> I have proposed a Linux Plumbers talk in the systems boot stream to
>> discuss this further. I'd also welcome on-list discussions.
>>
>> (Now, back to addressing the review comments on my previous patch
>> series!)
>
> Hello Daniel,
>
> riscv64 is one of the architectures supported by GRUB. Why is it missing
> in your series?

I simply didn't try it. I figured the 4 platforms I tried were
sufficient to demonstrate things and that people who were interested in
other platforms could create their own target.json files and post them.

It's probably easy enough to add support as LLVM and Rust support riscv64.

You could try creating a riscv64-efi.json yourself based on:

rustc +nightly -Z unstable-options --target=riscv64-unknown-linux-gnu \
--print target-spec-json > grub-core/lib/rust/targets/riscv64-efi.json

and then modify the resultant json file to disable hard float etc, set
singlethread mode, set necessary code model flags, etc. (You can compare
the target.json files for other targets to see what I mean.)

Kind regards,
Daniel

>
> Best regards
>
> Heinrich
>
>>
>> Daniel Axtens (7):
>>    emu: support grub_memalign
>>    Rust: module build infrastructure
>>    Rust: add a slightly more idiomatic wrapper around command handling
>>    Rust: add the rust_hello module
>>    powerpc: Support Rust
>>    x86_64-efi: Support Rust
>>    arm64-efi: Support Rust
>>
>>   .gitignore                                    |  1 +
>>   Makefile.util.def                             |  6 ++
>>   conf/Makefile.common                          |  1 +
>>   configure.ac                                  | 71 +++++++++++++++++++
>>   gentpl.py                                     | 28 +++++++-
>>   grub-core/Makefile.am                         | 20 ++++++
>>   grub-core/Makefile.core.def                   |  9 +++
>>   grub-core/commands/rust-hello/.gitignore      |  1 +
>>   grub-core/commands/rust-hello/Cargo.lock      | 24 +++++++
>>   grub-core/commands/rust-hello/Cargo.toml      | 16 +++++
>>   grub-core/commands/rust-hello/src/lib.rs      | 57 +++++++++++++++
>>   grub-core/commands/rust-hello/wrap.c          |  8 +++
>>   grub-core/kern/emu/mm.c                       |  6 ++
>>   grub-core/lib/rust/bindings.h                 |  4 ++
>>   grub-core/lib/rust/conftest/Cargo.lock        |  7 ++
>>   grub-core/lib/rust/conftest/Cargo.toml        | 10 +++
>>   grub-core/lib/rust/conftest/src/lib.rs        | 10 +++
>>   grub-core/lib/rust/grub/.gitignore            |  1 +
>>   grub-core/lib/rust/grub/Cargo.toml            |  8 +++
>>   grub-core/lib/rust/grub/src/command.rs        | 50 +++++++++++++
>>   grub-core/lib/rust/grub/src/lib.rs            | 64 +++++++++++++++++
>>   grub-core/lib/rust/targets/arm64-efi.json     | 27 +++++++
>>   .../lib/rust/targets/powerpc-ieee1275.json    | 28 ++++++++
>>   grub-core/lib/rust/targets/x86_64-efi.json    | 27 +++++++
>>   grub-core/lib/rust/targets/x86_64-emu.json    | 27 +++++++
>>   include/grub/dl.h                             | 21 +++++-
>>   include/grub/mm.h                             |  2 -
>>   tests/test_rust.in                            | 19 +++++
>>   28 files changed, 547 insertions(+), 6 deletions(-)
>>   create mode 100644 grub-core/commands/rust-hello/.gitignore
>>   create mode 100644 grub-core/commands/rust-hello/Cargo.lock
>>   create mode 100644 grub-core/commands/rust-hello/Cargo.toml
>>   create mode 100644 grub-core/commands/rust-hello/src/lib.rs
>>   create mode 100644 grub-core/commands/rust-hello/wrap.c
>>   create mode 100644 grub-core/lib/rust/bindings.h
>>   create mode 100644 grub-core/lib/rust/conftest/Cargo.lock
>>   create mode 100644 grub-core/lib/rust/conftest/Cargo.toml
>>   create mode 100644 grub-core/lib/rust/conftest/src/lib.rs
>>   create mode 100644 grub-core/lib/rust/grub/.gitignore
>>   create mode 100644 grub-core/lib/rust/grub/Cargo.toml
>>   create mode 100644 grub-core/lib/rust/grub/src/command.rs
>>   create mode 100644 grub-core/lib/rust/grub/src/lib.rs
>>   create mode 100644 grub-core/lib/rust/targets/arm64-efi.json
>>   create mode 100644 grub-core/lib/rust/targets/powerpc-ieee1275.json
>>   create mode 100644 grub-core/lib/rust/targets/x86_64-efi.json
>>   create mode 100644 grub-core/lib/rust/targets/x86_64-emu.json
>>   create mode 100644 tests/test_rust.in
>>


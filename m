Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k8TC1-0008FD-4Q
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2020 14:52:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37314)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k8TBy-0008DE-Gr
 for grub-devel@gnu.org; Wed, 19 Aug 2020 14:52:10 -0400
Received: from mail-qk1-x744.google.com ([2607:f8b0:4864:20::744]:46141)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k8TBt-0004mc-8m
 for grub-devel@gnu.org; Wed, 19 Aug 2020 14:52:10 -0400
Received: by mail-qk1-x744.google.com with SMTP id d14so22565426qke.13
 for <grub-devel@gnu.org>; Wed, 19 Aug 2020 11:52:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=MW0eqgFWF3bDuorKDaRkqO5PnMc+V9Fe4STNwtUhXpw=;
 b=mxXFB+7cuUevJUrY6sxpqGYllG6+8y6D0TfoICmnen9uZVO6kl5fp2OiHH04uW1Hj+
 xTXhi+0kI6DaOcsNe5wN+3aUvXAs3VYcTMnhVsRabv0OatznbP4iIuAADPvsMN/aDGV0
 RMzyR4IX1s+wQSZbT1FrUtxsQS7xkHFVRxN/SveiV2Jp7vEOVgZx12T224tx89PNearB
 bVNhQrsm7JGgMtYwmdlJ/Hh3T4FCkQKrc0yNSwHlWB2nZ/pp1wAMulN/egC2LjN+BFro
 PBrkI3MXGrNs8QVEvUerznM9Ep7X909mE8uE2rkB8e0opxbmbh3GetUrfLWWIbMF0pwO
 AWXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=MW0eqgFWF3bDuorKDaRkqO5PnMc+V9Fe4STNwtUhXpw=;
 b=hMbcqFL4LNrj9lX0RCQuPoFItGIKieoFUQl3gHCHJzHaxxUkz0tstw/9ubboKgCFDK
 77ymYMjTSkrtG5q2ZmMHJRkxdNmlyAv0p1d6bkMMhQVyeIM2fwJOFXJZeoZk4OezJ1ni
 ItN6KCz/inJrbOPBJz9TkCICgx/dYNlOrhKaidsIARhVcN/429qU13EWwSJlAYjqnTfi
 x4oUmeLV9zaEosW2Q8Pg5JKMHcZX+NVBT2MuBTAPmTedhkJ9xuvXiwsirMuXCrn+afLp
 M8bGSzfKoztATzL0ysGgyNm4h1YxdCP6cgrye8rMgOl3aOJNtmIHjUqx1FUyjFFssR1k
 fFcA==
X-Gm-Message-State: AOAM530r+P2edLSd+gwWsnYpRU3gdg/zP1DPM1EY7kyjDGBZoLXYoaXg
 5tidDjG5ysp1rhGz4854iTGIvQ==
X-Google-Smtp-Source: ABdhPJxUSepu/ChCRPIapzkeRXctZstNS+t1zn+g1o0ipivlf2+d/LAjDj+WY0HhylqUywM9ncgDkw==
X-Received: by 2002:a05:620a:789:: with SMTP id
 9mr22741998qka.199.1597863123543; 
 Wed, 19 Aug 2020 11:52:03 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id q126sm24188485qke.34.2020.08.19.11.52.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Aug 2020 11:52:03 -0700 (PDT)
Date: Wed, 19 Aug 2020 13:51:44 -0500
From: Glenn Washburn <development@efficientek.com>
To: Naveen Chaudhary <naveenchaudhary2010@hotmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, "bug-grub@gnu.org"
 <bug-grub@gnu.org>
Subject: Re: GRUB build failure
Message-ID: <20200819135144.051984a8@crass-HP-ZBook-15-G2>
In-Reply-To: <MN2PR14MB2990A9AE992CA2B4AF2D9BAFA25D0@MN2PR14MB2990.namprd14.prod.outlook.com>
References: <MN2PR14MB29901D4F8C71BE0C5AF6736FA25D0@MN2PR14MB2990.namprd14.prod.outlook.com>
 <MN2PR14MB2990A9AE992CA2B4AF2D9BAFA25D0@MN2PR14MB2990.namprd14.prod.outlook.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::744;
 envelope-from=development@efficientek.com; helo=mail-qk1-x744.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Wed, 19 Aug 2020 18:52:11 -0000

On Wed, 19 Aug 2020 10:30:34 +0000
Naveen Chaudhary <naveenchaudhary2010@hotmail.com> wrote:

> Hi,
> 
> I figured out that I should add "--disable-werror" to the configure.
> 
> After this I was able to build successfully.

Hmm, interesting. I also compile on ubuntu (upgrade to 20.04) with no
added CFLAGS and do not have this problem.  In the configure, I see
detection for disabling PIE compiling/linking.

checking whether `gcc' has `-fPIE' as default... yes
checking whether linker accepts -no-pie... yes
checking whether linker accepts -nopie... no
checking whether linker needs disabling of PIE to work... no

And compiler options -fno-PIE and -fno-pie and linker option -no-pie
are used.

I don't think building with PIE is useful nor the norm for grub (maybe
I'm wrong?).  Do you have those configure lines?  Perhaps this is
related to your compiler version?  I'm using gcc version 9.3.0 (Ubuntu
9.3.0-10ubuntu2).

If you're doing development, perhaps you can use CFLAGS="-fno-PIE
-fno-pie" and LDFLAGS='-no-pie' instead of "--disable-werror".



> ________________________________
> From: Naveen Chaudhary
> Sent: Wednesday, August 19, 2020 3:54 PM
> To: bug-grub@gnu.org <bug-grub@gnu.org>; grub-devel@gnu.org
> <grub-devel@gnu.org> Subject: GRUB build failure
> 
> Hi,
> 
> Host : Ubuntu 18.04.3 LTS
> GCC : gcc (Ubuntu 7.3.0-16ubuntu3) 7.3.0
> uname : Linux vm 5.0.0-27-generic #28~18.04.1-Ubuntu SMP Thu Aug 22
> 03:00:32 UTC 2019 x86_64 x86_64 x86_64 GNU/Linux
> 
> I have clone the GRUB2 from https://github.com/rhboot/grub2 today and
> the HEAD points to e7b8856f8be3292afdb38d2e8c70ad8d62a61e10 (linux:
> Fix integer overflows in initrd size handling).
> 
> I followed the below steps to compile after cloning :
> $ ./bootstrap
> $ ./autogen.sh
> 
> $ export EFI_ARCH=x86_64
> 
> $ ./configure --with-platform=efi --target=$EFI_ARCH
> --program-prefix=""
> 
> $ make
> 
> 
> I get the below error :
> 
> 
> Making all in grub-core
> 
> make[2]: Entering directory
> '/home/naveen/Desktop/workspace/grub2/grub-core' make  all-am
> make[3]: Entering directory
> '/home/naveen/Desktop/workspace/grub2/grub-core' gcc -std=gnu99 -Os
> -m64 -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts
> -Wcomment -Wdeprecated-declarations -Wdisabled-optimization
> -Wdiv-by-zero -Wfloat-equal -Wformat-extra-args -Wformat-security
> -Wformat-y2k -Wimplicit -Wimplicit-function-declaration
> -Wimplicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute
> -Wmultichar -Wparentheses -Wreturn-type -Wsequence-point -Wshadow
> -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-pragmas -Wunused
> -Wunused-function -Wunused-label -Wunused-parameter -Wunused-value
> -Wunused-variable -Wwrite-strings -Wnested-externs
> -Wstrict-prototypes -g -Wredundant-decls -Wmissing-prototypes
> -Wmissing-declarations  -Wextra -Wattributes -Wendif-labels
> -Winit-self -Wint-to-pointer-cast -Winvalid-pch
> -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla
> -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros
> -Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs
> -Wmissing-prototypes -Wmissing-declarations -Wformat=2
> -freg-struct-return -mno-mmx -mno-sse -mno-sse2 -mno-sse3 -mno-3dnow
> -msoft-float -fno-dwarf2-cfi-asm -mno-stack-arg-probe
> -fno-asynchronous-unwind-tables -fno-unwind-tables -fno-ident
> -mcmodel=large -mno-red-zone -fno-stack-protector -Wtrampolines
> -Werror   -ffreestanding   -m64 -Wl,-melf_x86_64 -Wl,--build-id=none
> -nostdlib -Wl,-N -Wl,-r,-d   -o disk.module lib/disk_module-disk.o
> /usr/bin/x86_64-linux-gnu-ld: -r and -pie may not be used together
> collect2: error: ld returned 1 exit status Makefile:27605: recipe for
> target 'disk.module' failed make[3]: *** [disk.module] Error 1
> 
> 
> 
> Can someone please direct me what am I missing and why I get this
> error.
> 
> 
> Regards,
> 
> Naveen
> 


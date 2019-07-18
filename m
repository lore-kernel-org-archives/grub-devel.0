Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1ho9jv-0001U3-TT
	for mharc-grub-devel@gnu.org; Thu, 18 Jul 2019 12:58:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46110)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1ho9jt-0001QQ-GU
 for grub-devel@gnu.org; Thu, 18 Jul 2019 12:58:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1ho9js-0002Pd-Bo
 for grub-devel@gnu.org; Thu, 18 Jul 2019 12:58:41 -0400
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:42179)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ho9js-0002P0-2F
 for grub-devel@gnu.org; Thu, 18 Jul 2019 12:58:40 -0400
Received: by mail-ed1-x544.google.com with SMTP id v15so31080975eds.9
 for <grub-devel@gnu.org>; Thu, 18 Jul 2019 09:58:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=q24Nlym4pwIy2/Y8wd0CGulfKfQ465ZMmLjiZjJflpc=;
 b=j0Ddu9jL+eqjaZX0d5Xqo8K2Bc7bOe5x0/tf9zVo3WnRYotAbPYEgkVOfyAlr0fuk9
 fojQsqDePtShc28WfZDIzdYLrcShEKplYT5jyCeFpwhjWNSob21Np7xDDnCSJJ6RIz/F
 m16st5Cd34I8v7wzyJl90vE+cQ0HLVrKrpVjsqYu+HISXUMLRWOL1Dtruvgoe/TR0Sd2
 QP/BXfZEKPP37S9mGsKW3yTyMTLDvCg9Ro1ya5ifnR7pZgSmRfA4c1fzBvXJMQFEisTo
 ZV4hlRQh1cwT2g85tNKTjbWbAP8JJLJ142eZqlxDFtJ5876p228pnjOdUKC7M+HyUpmq
 bLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=q24Nlym4pwIy2/Y8wd0CGulfKfQ465ZMmLjiZjJflpc=;
 b=qAo/JLCn5t0LF0d+Phm7j0/fSym4tijMXk8UWdiuz9Stn54S4rNUH6yUouqvhhTkA1
 qAEFZpoUKl5hqA3GIj58VfOLX8HN30wwzicqkif11YoAu773PIToOR9RwpD8vJlWCcyu
 LkXY6rU5CytxMgxPgiF81L6Y2MdGD1VqVj1F3yQO56MFaaA4gsd86r+Cbtb4iPAKSANX
 o7pEcERMm5pcAy8vrBpA/1wJzAZePfC+CrYWFBFa81PZb4Z/F5aaxj655n7VrAp+Bt0x
 7SdRUVGbhEXqihWcaNmUD5yQx4ijlNe4mERsCiBPmdHXo31UdfATkuFKl7nPfm+cSjKz
 5p0w==
X-Gm-Message-State: APjAAAVpTcFh+AaskX7ATWcV1R9tHcDr6PCZqmFuCyeEfKNdgVaVFDIH
 lwvlICMurOQY1OSB6ycHDdOQ+Pb++lYwi1ZXVAfCO4Mw
X-Google-Smtp-Source: APXvYqwQr8mq1ZsfmPsPpMpx74QDBB0qVZRajV0rL4ee5TsJIHJbO17QuJYEmCMqMCKjs8Fd0mX7EeNowRJ7XHWOCkA=
X-Received: by 2002:a50:b6c7:: with SMTP id f7mr40833106ede.275.1563469118359; 
 Thu, 18 Jul 2019 09:58:38 -0700 (PDT)
MIME-Version: 1.0
References: <20190604102734.1525-1-agraf@csgraf.de>
In-Reply-To: <20190604102734.1525-1-agraf@csgraf.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 18 Jul 2019 18:58:27 +0200
Message-ID: <CAEaD8JMqfAQRaidBJiYK=pqdatuBsn02HJQVurTsiJr-95XgoA@mail.gmail.com>
Subject: Re: [PATCH v3 00/10] Travis fixes
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::544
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
X-List-Received-Date: Thu, 18 Jul 2019 16:58:42 -0000

LGTM for the whole series. I do care about mips and ia64 but I think
it's fine to disable them for now and iterate from there

On Tue, Jun 4, 2019 at 12:30 PM Alexander Graf <agraf@csgraf.de> wrote:
>
> This patch set collects a few fixes for Travis CI since the initial
> commit was applied:
>
>   - catch up with the tree
>   - fix targets that need a board specified
>   - make mkimage loop more robust
>   - add QEMU tests for ARM and AArch64 EFI targets
>   - add ARM Thumb mode tests
>   - verify that on demand module and config loading from TFTP works
>   - disable MIPS/IA64 tests
>   - add arm_thumb test
>
> That way we should hopefully catch even more problems going forward.
>
> v1 -> v2:
>
>   - add ARM Thumb mode tests
>   - verify that on demand module and config loading from TFTP works
>   - use local gnulib (saves ~3m git checkout time)
>
> v2 -> v3:
>
>   - add arm_thumb target
>   - disable MIPS/IA64
>   - Use 19.03 release firmware files
>   - add comments to why we still use the system gnulib
>
> Alexander Graf (10):
>   travis: Run bootstrap instead of autogen.sh
>   travis: Fix sparc64 test
>   travis: Fix mips QEMU target
>   travis: Fix arm coreboot test and make loop more robus
>   arm coreboot: Use common directory path
>   travis: Add smoke tests for arm and aarch64
>   travis: Add ARM thumb target to tests
>   travis: Test module loading from tftp as well
>   travis: Disable MIPS target
>   travis: Disable IA64 target
>
>  .travis.yml    | 67 +++++++++++++++++++++++++++++++++++++++++++++-------------
>  util/mkimage.c |  4 ++--
>  2 files changed, 54 insertions(+), 17 deletions(-)
>
> --
> 2.16.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko


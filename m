Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jTUrC-0006W2-Pn
	for mharc-grub-devel@gnu.org; Tue, 28 Apr 2020 14:21:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49704)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <atishp@atishpatra.org>) id 1jTUrA-0006Va-6K
 for grub-devel@gnu.org; Tue, 28 Apr 2020 14:21:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <atishp@atishpatra.org>) id 1jTUr9-0006jc-Cu
 for grub-devel@gnu.org; Tue, 28 Apr 2020 14:21:19 -0400
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:44054)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@atishpatra.org>)
 id 1jTUr8-0006jQ-RV
 for grub-devel@gnu.org; Tue, 28 Apr 2020 14:21:19 -0400
Received: by mail-wr1-x442.google.com with SMTP id d17so25846052wrg.11
 for <grub-devel@gnu.org>; Tue, 28 Apr 2020 11:21:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=atishpatra.org; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=r8P3eUZwN6Zl0DvwhrT6Sjcuzz5rj9u2XBvRTwAYPVc=;
 b=ReubZqmvU7e9800kB6Fw2knlHybOdH0ckQ8HcUcjHNEMnnvZdYt8cPoalu3vIM+VDl
 fHm+bOCRcbQ4fZbwDOK6uCiYMbZ9izmGc6QreUd3ILwT6ulnT8JdXIqXHjHAf+5UrbPm
 xNo3+R/5ALB64eWsI+i08knTleU/e+uJg6RRE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=r8P3eUZwN6Zl0DvwhrT6Sjcuzz5rj9u2XBvRTwAYPVc=;
 b=dRLgX8zAPWgBd3hTEIbUg3fuLAHXN3SCDa110sU9iwWrwOJcnsJcu7QNK8NwWudi4I
 XrE4nAnzNHqwsq425Ywx4P1tNBQuQwD8VhfI3fTda8PhGogtxKdW337NYBk0SatlB0wE
 ThkPVgXRf/FooDlnA0IGfrVQsP5Dfka/9D2aERBcFHUlDt+DDAA1d0cpfINI+Xg+z6G5
 rzKntGDUPx25OuR7yoV77ux4qWJulrXcnpdDALbyB6M7smGHMfKnnNM8rERpCHRiH5C5
 yF6ABR9LgaCy8UXMM/Jl6J5cDNA3FEygMDcD3c1uHKaxxjIl+FLMmw8AQbnAbXDB8wz0
 yDvA==
X-Gm-Message-State: AGi0PuYQVXdM3yoRGwl3wpzmepQyptOFvbstYT0rdHn30ojneqESkbyE
 BNwvZJ20t1RHEnVPVZLg47S5DqjY6ZKchMZfAROve864tQ==
X-Google-Smtp-Source: APiQypK6tVZHqoqAKO5V54jWZhwX24Ox9XdWh/QMqJK3t0OA0Rwk2YlGe5qPHRoGkT2WrYjnfk51tqcHRwXjA2bAOTM=
X-Received: by 2002:adf:ee05:: with SMTP id y5mr33212882wrn.176.1588098076234; 
 Tue, 28 Apr 2020 11:21:16 -0700 (PDT)
MIME-Version: 1.0
References: <20200426194007.382925-1-atish.patra@wdc.com>
 <CAMj1kXHbK0FDgGM_krd9evY8AgyuOTuToyiiSj_EfrP3t4Nqtg@mail.gmail.com>
 <20200427110106.r2jqkaeheiw3lunl@tomti.i.net-space.pl>
 <68c6f6a8-6c13-f2f4-f2ca-287c3f5330f4@gmx.de>
 <CAMj1kXE7wyMb4nENAKxCqx+J7rZ9QdtB-Kv1qsvmayLn7z6B+g@mail.gmail.com>
 <0C4E5FD2-6DE1-4A42-84E1-2202F62E04A5@gmx.de>
 <CAMj1kXFF268icK-+5YeTFSZk+UfRZgYL3N-oB5ckZ4O_ErRsmg@mail.gmail.com>
 <CAMj1kXGrpYG2jZCz8VFYnNz9SsjRZMV5aym=oKs5Hwek9oE7vQ@mail.gmail.com>
 <28180641-DF47-48A2-A675-1351B83FA073@gmx.de>
 <4A85F54A-DF7D-4178-9407-4A97E7529A9E@gmx.de>
 <CAMj1kXEvZpdiN_dtt4saC9_USB_NaFA=3FG7E1zxq9q4tvXEpQ@mail.gmail.com>
In-Reply-To: <CAMj1kXEvZpdiN_dtt4saC9_USB_NaFA=3FG7E1zxq9q4tvXEpQ@mail.gmail.com>
From: Atish Patra <atishp@atishpatra.org>
Date: Tue, 28 Apr 2020 11:21:05 -0700
Message-ID: <CAOnJCUKY8sfa5ph9qS42v1zuX4a1jYx3PHB7RbuNnL8XARmGrg@mail.gmail.com>
Subject: Re: [PATCH RFC/RFT 0/3] Add grub loader support for RISC-V Linux
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Daniel Kiper <dkiper@net-space.pl>, Atish Patra <atish.patra@wdc.com>,
 David Abdurachmanov <david.abdurachmanov@sifive.com>, 
 Leif Lindholm <leif@nuviainc.com>, Alexander Graf <agraf@csgraf.de>,
 Chester Lin <clin@suse.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::442;
 envelope-from=atishp@atishpatra.org; helo=mail-wr1-x442.google.com
X-detected-operating-system: by eggs.gnu.org: Error: [-] PROGRAM ABORT :
 Malformed IPv6 address (bad octet value).
 Location : parse_addr6(), p0f-client.c:67
X-Received-From: 2a00:1450:4864:20::442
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
X-List-Received-Date: Tue, 28 Apr 2020 18:21:21 -0000

On Mon, Apr 27, 2020 at 3:11 PM Ard Biesheuvel <ardb@kernel.org> wrote:
>
> On Mon, 27 Apr 2020 at 23:16, Heinrich Schuchardt <xypron.glpk@gmx.de> wrote:
> >
> > Am April 27, 2020 8:58:57 PM UTC schrieb Heinrich Schuchardt <xypron.glpk@gmx.de>:
> > >Am April 27, 2020 8:52:43 PM UTC schrieb Ard Biesheuvel
> > ><ardb@kernel.org>:
> > >>On Mon, 27 Apr 2020 at 22:47, Ard Biesheuvel <ardb@kernel.org> wrote:
> > >>>
> > >>> On Mon, 27 Apr 2020 at 22:47, Heinrich Schuchardt
> > >><xypron.glpk@gmx.de> wrote:
> > >>> >
> > >>> > Am April 27, 2020 7:39:38 PM UTC schrieb Ard Biesheuvel
> > >><ardb@kernel.org>:
> > >>> > >On Mon, 27 Apr 2020 at 21:36, Heinrich Schuchardt
> > >><xypron.glpk@gmx.de>
> > >>> > >wrote:
> > >>> > >>
> > >>> > >> On 4/27/20 1:01 PM, Daniel Kiper wrote:
> > >>> > >> > On Mon, Apr 27, 2020 at 08:15:41AM +0200, Ard Biesheuvel
> > >>wrote:
> > >>> > >> >> On Sun, 26 Apr 2020 at 21:40, Atish Patra
> > >><atish.patra@wdc.com>
> > >>> > >wrote:
> > >>> > >> >>>
> > >>> > >> >>> This series adds grub loader support for RISC-V Linux.
> > >>Thanks to
> > >>> > >the awesome
> > >>> > >> >>> initial RISC-V support added by Alex, we just needed a
> > >>loader for
> > >>> > >RISC-V to
> > >>> > >> >>> load and execute Linux using UEFI protocol.
> > >>> > >> >>>
> > >>> > >> >>> Fortunately, ARM64 Linux loader is written in an
> > >>architecture
> > >>> > >agnostic manner
> > >>> > >> >>> so thatgeneric RISC-V can easily reuse the loader code.
> > >>Thus, the
> > >>> > >first patch
> > >>> > >> >>> just moves the ARM64 code to common code. I have compile
> > >>tested
> > >>> > >for
> > >>> > >> >>> ARM64/ARM32. Even though it doesn't introduce any
> > >functional
> > >>> > >change
> > >>> > >> >>> for ARM/ARM64, any real testing will be helpful.
> > >>> > >> >>
> > >>> > >> >> May I suggest that we not blindly adopt the ARM code here,
> > >>but
> > >>> > >> >> instead, use the new initrd loading protocol that removes
> > >the
> > >>need
> > >>> > >for
> > >>> > >> >> GRUB to modify or even know about the device tree at all?
> > >>> > >>
> > >>> > >> Does this protocol exist in EDK2 by now?
> > >>> > >>
> > >>> > >
> > >>> > >Yes. It exists as a shell command, and as a load option for OVMF.
> > >>> > >
> > >>> > >> In U-Boot there is a basic implementation which can provide a
> > >>single
> > >>> > >> initrd image with a hardcoded file name. The file_path argument
> > >>> > >passed
> > >>> > >> to U-Boot is ignored due to Ilias' security concerns when he
> > >>wrote
> > >>> > >the
> > >>> > >> patch.
> > >>> > >>
> > >>> > >> GRUB is only needed if we have multiple kernels to choose from
> > >>with
> > >>> > >> distinct initial ramdisks.
> > >>> > >>
> > >>> > >> Please, describe what you expect the initrd loading protocol to
> > >>do
> > >>> > >when
> > >>> > >> called from GRUB. How will the ramdisk fitting the kernel
> > >chosen
> > >>in
> > >>> > >GRUB
> > >>> > >> be identified?
> > >>> > >>
> > >>> > >
> > >>> > >The same what GRUB's 'initrd' command does. Whichever initrd you
> > >>> > >select with it is the one that gets returned by the protocol.
> > >>> >
> > >>> > Will GRUB provide the absolute device path in parameter file_path?
> > >>> >
> > >>>
> > >>> Which parameter 'file_path" is that?
> > >>
> > >>Ah, I guess you mean the LoadFile2 argument? That is always
> > >>end-of-device-path in this case, since the initrd device path only
> > >>consists of the vendor media GUID.
> > >>
> > >>The thing to keep in mind here is that the OS does not *choose* an
> > >>initrd, it simply loads the one that the bootloader has staged for it.
> > >
> > >How should U-Boot know which initrd fits the kernel chosen by the user
> > >in GRUB? That information exists in grub.cfg only.
> > >
> > >If GRUB cannot provide this information, what is GRUB's added value in
> > >the boot process?
> >
> > Hello Ard,
> >
> > Did I misunderstand you and you want to provide a LOAD_FILE2 implementation in GRUB and not use the one in the firmware?
> >
>
> Yes. If you use GRUB, it is provided by GRUB. Otherwise, it can be
> provided by U-Boot or EDK2.
>

Thanks for the discussion. I got clarification as well.
I will work on adding LOAD_FILE2 support in GRUB.

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards,
Atish


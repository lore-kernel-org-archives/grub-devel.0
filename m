Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jTkq9-0002Bk-IH
	for mharc-grub-devel@gnu.org; Wed, 29 Apr 2020 07:25:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47846)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <leif@nuviainc.com>) id 1jTkpe-0001nR-GQ
 for grub-devel@gnu.org; Wed, 29 Apr 2020 07:25:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <leif@nuviainc.com>) id 1jTknR-0008U2-TO
 for grub-devel@gnu.org; Wed, 29 Apr 2020 07:24:50 -0400
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341]:55474)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <leif@nuviainc.com>) id 1jTknR-0008TS-9m
 for grub-devel@gnu.org; Wed, 29 Apr 2020 07:22:33 -0400
Received: by mail-wm1-x341.google.com with SMTP id e26so1590273wmk.5
 for <grub-devel@gnu.org>; Wed, 29 Apr 2020 04:22:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nuviainc-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to:user-agent;
 bh=u7+tMqa/IkgCRFjydwXRRpR/dLB8/LE9xm+VGD0a7co=;
 b=PCj0uPPHnncRzYS0CAVoSygrHTSnJNHt7EvosFVItPTnloePN5N7XhmZ7xRsWCio4i
 YmnGUP3ZtCCILrlu0nIVFyQ5EngVgMzte5JbUiJpk7Vac57WVdMH4Hd5DR5xnIf9JOBO
 KX8s1VFVlc/zMqi9nKmAXYXYhwBylKd94hU62jaJmBZLpMiTijBTgpERGZFMavKwKS1V
 eTnQ1StGKe4o26lrBoj89IFgRb4FG7yOyqvlqZgI52PMMJfRGG79RxBbI5CDe2JQ27RP
 ob7cw0xZq7lxoXZKLiHJ3qKpChAs7X86tkfN2Z/wzmO72dvRitx4speGjPssrc1Bxc8l
 Spaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to:user-agent;
 bh=u7+tMqa/IkgCRFjydwXRRpR/dLB8/LE9xm+VGD0a7co=;
 b=FHSK2tSUE8f/+YQerMkRgvEUi52LWDX6NOB/OkmL1akFgN87knhD2Wjy9OsboOa0U5
 c98z/AjV01JpXHvm71SDXocMJaHYysDtywbz9SgivE3a1nkxNxv9/Hn8Quac83JGp4a2
 sMkNTPM4jhMcoFAxTLi42jsqWZHYjZASWyOkjGliNW89/BwC7p2T1Q3ipqVJuZujoIkU
 BqU20Vht/HFZ5x4sIz9oVnGWSV5zM13yXA34aRRySYMHSJRaGL3EnQwaps3lMB+oJNxb
 BRTLm4isKdfy+UuwTs4f/4EXWYJiF9WSV7XjbY9RZ/R2s55Ws/+r2lvoMAjHHC2JlV8W
 0dcw==
X-Gm-Message-State: AGi0PubJ8czwUqZWeR0B1etGJyqL5D6TApIAvyYBv3JrfC+ecx+v801h
 OjQbF38L03zEuMW20j2+3aMUwg==
X-Google-Smtp-Source: APiQypIFtP59ab3pw4L1Z2AmdW6PmPw94xHwIV8DrIRtsW7L3kvX6tHFWP8zqax7ESTqnUN05vuusA==
X-Received: by 2002:a1c:5403:: with SMTP id i3mr2947299wmb.10.1588159351093;
 Wed, 29 Apr 2020 04:22:31 -0700 (PDT)
Received: from vanye ([2001:470:1f09:12f0:b26e:bfff:fea9:f1b8])
 by smtp.gmail.com with ESMTPSA id m8sm31126301wrx.54.2020.04.29.04.22.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Apr 2020 04:22:30 -0700 (PDT)
Date: Wed, 29 Apr 2020 12:22:28 +0100
From: Leif Lindholm <leif@nuviainc.com>
To: Atish Patra <atishp@atishpatra.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Daniel Kiper <dkiper@net-space.pl>, Atish Patra <atish.patra@wdc.com>,
 David Abdurachmanov <david.abdurachmanov@sifive.com>,
 Alexander Graf <agraf@csgraf.de>, Chester Lin <clin@suse.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [PATCH RFC/RFT 0/3] Add grub loader support for RISC-V Linux
Message-ID: <20200429112228.GG21486@vanye>
References: <20200427110106.r2jqkaeheiw3lunl@tomti.i.net-space.pl>
 <68c6f6a8-6c13-f2f4-f2ca-287c3f5330f4@gmx.de>
 <CAMj1kXE7wyMb4nENAKxCqx+J7rZ9QdtB-Kv1qsvmayLn7z6B+g@mail.gmail.com>
 <0C4E5FD2-6DE1-4A42-84E1-2202F62E04A5@gmx.de>
 <CAMj1kXFF268icK-+5YeTFSZk+UfRZgYL3N-oB5ckZ4O_ErRsmg@mail.gmail.com>
 <CAMj1kXGrpYG2jZCz8VFYnNz9SsjRZMV5aym=oKs5Hwek9oE7vQ@mail.gmail.com>
 <28180641-DF47-48A2-A675-1351B83FA073@gmx.de>
 <4A85F54A-DF7D-4178-9407-4A97E7529A9E@gmx.de>
 <CAMj1kXEvZpdiN_dtt4saC9_USB_NaFA=3FG7E1zxq9q4tvXEpQ@mail.gmail.com>
 <CAOnJCUKY8sfa5ph9qS42v1zuX4a1jYx3PHB7RbuNnL8XARmGrg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOnJCUKY8sfa5ph9qS42v1zuX4a1jYx3PHB7RbuNnL8XARmGrg@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: pass client-ip=2a00:1450:4864:20::341;
 envelope-from=leif@nuviainc.com; helo=mail-wm1-x341.google.com
X-detected-operating-system: by eggs.gnu.org: Error: [-] PROGRAM ABORT :
 Malformed IPv6 address (bad octet value).
 Location : parse_addr6(), p0f-client.c:67
X-Received-From: 2a00:1450:4864:20::341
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
X-List-Received-Date: Wed, 29 Apr 2020 11:25:20 -0000

Hi Atish,

On Tue, Apr 28, 2020 at 11:21:05 -0700, Atish Patra wrote:
> > > Hello Ard,
> > >
> > > Did I misunderstand you and you want to provide a LOAD_FILE2
> > > implementation in GRUB and not use the one in the firmware?
> >
> > Yes. If you use GRUB, it is provided by GRUB. Otherwise, it can be
> > provided by U-Boot or EDK2.
> 
> Thanks for the discussion. I got clarification as well.
> I will work on adding LOAD_FILE2 support in GRUB.

I had promised to look into that, but my paperwork with the FSF is
still pending. Feel free to contact me for bouncing ideas or whatever.

As for this set - the changes to the kernel header structs and naming
should be non-controversial, and will be required for a final unified
loader anyway. Could you possibly break those out as a separate set,
which could then be merged earlier?

Best Regards,

Leif


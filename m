Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gNUQ7-0007PF-Ou
	for mharc-grub-devel@gnu.org; Thu, 15 Nov 2018 22:03:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48988)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gNUQ5-0007P5-Iz
	for grub-devel@gnu.org; Thu, 15 Nov 2018 22:03:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gNUQ4-00082C-H5
	for grub-devel@gnu.org; Thu, 15 Nov 2018 22:03:45 -0500
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:36570)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gNUQ2-00080Y-PY
	for grub-devel@gnu.org; Thu, 15 Nov 2018 22:03:43 -0500
Received: by mail-ed1-x541.google.com with SMTP id f23so9202549edb.3
	for <grub-devel@gnu.org>; Thu, 15 Nov 2018 19:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=peS77Bw8bKo11B3uqN2qW9l6JFXv9UzoFdvw/5V0LY4=;
	b=EXCuIh8fIdfYz79XXXwr6MQGIuzhk6BbaP0lyn9q3MzFCXQ2V0cR7jF8pCcd55yE3j
	wgL7YyU6x9Jzycq+y4IGvzfJUhqLDQF0/QuEOeTu4OS+6UCqNn3wpRsa+95t8mVNosLz
	oJlwQ/Idfpz9TQH58wBCpibZgN+Big5R19HKEUEySFNDUKhdF7dwetZ2bviqwSNm/9Hp
	h1PHB10FB32kYJZBKwTbYl1Wzv1cHcgyLCXqxuz7np1TBuRU3BDJCWtdvAWUUrH/zSfO
	l7EkL4l47ZcYnt62uMxfjhvxQJrSFeJf9cnLqYXChJKXWVjtyF8sNGf5RCDH5OX0/SsZ
	SRxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=peS77Bw8bKo11B3uqN2qW9l6JFXv9UzoFdvw/5V0LY4=;
	b=DcIRJAUBYpFVxRKEounc7QWo7mzkAVRhCr4mSR13uln1WJcXLJ6M8sZnFakeilSePr
	8twA7URN2nq/CSsz5EdpTdn4ZA7SJJljU9morhhZWgvOu2b7TKJNwwYDGoKJVZ7huUdZ
	IjxhF+kjLbDTmYMV4EIwIijCAHhssV4+GuQ3BUT2u6N2DDM17+xGjxeRheCE5kucBEH4
	RWeDm/pN1JgJAZ2fVyZr3uI37QYp8kTvxDxTmLKhHxfXgDtMtTNb7FoB4tbdNjpTuR7X
	vr0Ey1z36F2ouILw6NJd3ri0s/RXfj+m8atoP7nlCoNQyBCOvMpYqecI/IsEAyarRsYo
	3EeA==
X-Gm-Message-State: AGRZ1gJyteJVU93y9+e5uJLRy46JQC6qSv9WDdWfp+vlBfi2ekoS1AyU
	Gv4IUiAT2thuiAhEcKzyDff5EqVgG7uAQo7uOc8=
X-Google-Smtp-Source: AJdET5dG16PNipbDSX6QGbR2PD//kswguPt7bbYIyA8ArcXrmB+Vw7Wus71644dgT67KxfPOT2ZyUl29jfk82Jb/bus=
X-Received: by 2002:a17:906:7c52:: with SMTP id
	g18-v6mr2465666ejp.77.1542337416252; 
	Thu, 15 Nov 2018 19:03:36 -0800 (PST)
MIME-Version: 1.0
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-10-agraf@suse.de>
	<CAEUhbmV6GUGRWthdmC7Cv4V2F0Eo3eODejx82VuSOV0w-dhB6Q@mail.gmail.com>
	<mvm1s7nhe55.fsf@suse.de>
	<CAEUhbmUs84uZDUnEp8yxg8JdX0Bo2Fz7rELSdkxq1CXMrcqCPA@mail.gmail.com>
	<9b7a7163-83a8-cc2c-4a82-f65619fcc4e3@suse.de>
	<CAEUhbmXM5krUbgTEDAxu8TyN+FhS+uZLRaZtvsUy0_MjzBP99g@mail.gmail.com>
	<7622ea12-a031-c4b1-fe73-1e10731c5cff@suse.de>
In-Reply-To: <7622ea12-a031-c4b1-fe73-1e10731c5cff@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Fri, 16 Nov 2018 11:03:24 +0800
Message-ID: <CAEUhbmWoJLOCeOjF9vQG1aOYdbTmK70y_W-ZSzXtFO2c=ungKg@mail.gmail.com>
Subject: Re: [PATCH v2 09/10] RISC-V: Add to build system
To: Alexander Graf <agraf@suse.de>
Cc: schwab@suse.de, grub-devel@gnu.org, leif.lindholm@linaro.org, 
	pjones@redhat.com, paul.walmsley@sifive.com,
	david.abdurachmanov@gmail.com, 
	atish.patra@wdc.com, mchang@suse.com, Alistair.Francis@wdc.com, 
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>, greentime@andestech.com, 
	rickchen36@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::541
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 16 Nov 2018 03:03:46 -0000

Hi Alex,

On Thu, Nov 15, 2018 at 6:02 PM Alexander Graf <agraf@suse.de> wrote:
>
>
>
> On 15.11.18 02:48, Bin Meng wrote:
> > Hi Alex,
> >
> > On Thu, Nov 15, 2018 at 1:02 AM Alexander Graf <agraf@suse.de> wrote:
> >>
> >> On 11/14/2018 04:34 PM, Bin Meng wrote:
> >>> On Wed, Nov 14, 2018 at 11:28 PM Andreas Schwab <schwab@suse.de> wrote:
> >>>> On Nov 14 2018, Bin Meng <bmeng.cn@gmail.com> wrote:
> >>>>
> >>>>> - use riscv32-* toolchain to build riscv64 target (-m64 required)
> >>>>> - use riscv64-* toolchain to build riscv32 target (-m32 required)
> >>>> riscv does not use -m64/-m32.
> >>>>
> >>> Ah, yes! I was brain-dead. I actually wanted to say
> >>>
> >>> - use riscv32-* toolchain to build riscv64 target (riscv32 cpu detected)
> >>> - use riscv64-* toolchain to build riscv32 target (riscv64 cpu detected)
> >>>
> >>> and before I hit 'send', I changed it to -m32/-m64. Sorry for the wrong message.
> >>
> >> So what would you expect instead?
> >>
> >
> > I was expecting using the riscv32-* toolchain we can still build grub
> > for riscv64 (or using riscv64-* toolchain to build riscv32), i.e. the
> > similar way to what current U-Boot build for targets like x86, riscv.
>
> Can you please post a patch on top of my series for that? I'm not sure
> how that would work :).

I have looked at the autoconf, and it seems that such configuration
cannot be done without adding a new configure option for grub to
override the $target_cpu which was automatically guessed from the
toolchain triples by autoconf.

Guess we have to leave such "limitation" :)

Regards,
Bin


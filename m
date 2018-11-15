Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gN6lV-0008PM-6p
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 20:48:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51077)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gN6lT-0008PG-AA
	for grub-devel@gnu.org; Wed, 14 Nov 2018 20:48:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gN6lS-0005ai-NT
	for grub-devel@gnu.org; Wed, 14 Nov 2018 20:48:15 -0500
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:46523)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gN6lS-0005aS-Hs
	for grub-devel@gnu.org; Wed, 14 Nov 2018 20:48:14 -0500
Received: by mail-ed1-x544.google.com with SMTP id b34-v6so15313872ede.13
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 17:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=Xe7DnRgBSYBUAhCsb/ALMuwzjpPb7nzbO6qGyyHYhfg=;
	b=InMyy3OT14Y4LcGCdFTv5gilGeZqD/ehR05oIkS+xB6k0XANKgxPsdACffCu+aY5JX
	YpMOnwDYbjUbOxVt3kfWWkf0+larrfFh3ugWRR13YM28HdYaJQ+dliej0ya4oqsFsMJm
	xKKgDh8Cta2SZ2acpzPxg+EZQV4ei1LpxHYoUJz/BWhfsILOcb+RxI6ndeN+2Vkm5aKM
	A0TtadsHlDCSnybtL3xSjKoraOyW1W9jWTcbZmBG3kyil4mG0sI58gvOal0x3QBPqrLV
	WXo6hlUY3P7PGRc8vMxo4StDEzhJFcsHc3n9k5FDdju1hFZ03i4wy3MSneVl+ZbN8YYb
	OaPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=Xe7DnRgBSYBUAhCsb/ALMuwzjpPb7nzbO6qGyyHYhfg=;
	b=FfaTpsB5Igs7aJMJfxBR/yUwTEYg0dLcfohSwFgC7wOr8Od1vI8xcCCPk/CeWNXeUP
	LG95hoyU3c4HJyMNOsTnwZjDpVpfc4isDK+NKQ8oA2MhXGav7TPrBO/F87OVYFgDuT6U
	L9rCgFKCST+COT9WrhCOV8ZeSnu/ZP9VCjh9e3JYdC+IIX92uu+p8MhAzMTd30JoIiQg
	Sq9M4lAFct/f6vy7jSh33iWb/IwZpfosu9FSpeXUxR2q0U3+TeM+E2ANz3B+0VbIaPwz
	KKgCkwcvna7Ylg7AwzoAgtC3mung9zpHZcVfilwYKUJbO09J/7NodDXT3ZuyUSrnQTJX
	8O1w==
X-Gm-Message-State: AGRZ1gIMrD8BWx0ETM8IDLgxp6tFcXtncndOqdKhLtThDEABd60mWX1x
	YcMKk1I6XWJ9S/E94/CtfULe9QApQccCuqF135U=
X-Google-Smtp-Source: AJdET5czLcaQXPE0Aybytns1iiGCv3FMdDxtWU7Ojx+POlWIPw0aXkfVPMsep3GV2HLPNt9lRTcIq1yX29Q9liPPb+U=
X-Received: by 2002:a50:de47:: with SMTP id
	a7-v6mr3919107edl.245.1542246493513; 
	Wed, 14 Nov 2018 17:48:13 -0800 (PST)
MIME-Version: 1.0
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-10-agraf@suse.de>
	<CAEUhbmV6GUGRWthdmC7Cv4V2F0Eo3eODejx82VuSOV0w-dhB6Q@mail.gmail.com>
	<mvm1s7nhe55.fsf@suse.de>
	<CAEUhbmUs84uZDUnEp8yxg8JdX0Bo2Fz7rELSdkxq1CXMrcqCPA@mail.gmail.com>
	<9b7a7163-83a8-cc2c-4a82-f65619fcc4e3@suse.de>
In-Reply-To: <9b7a7163-83a8-cc2c-4a82-f65619fcc4e3@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Thu, 15 Nov 2018 09:48:01 +0800
Message-ID: <CAEUhbmXM5krUbgTEDAxu8TyN+FhS+uZLRaZtvsUy0_MjzBP99g@mail.gmail.com>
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
X-Received-From: 2a00:1450:4864:20::544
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
X-List-Received-Date: Thu, 15 Nov 2018 01:48:16 -0000

Hi Alex,

On Thu, Nov 15, 2018 at 1:02 AM Alexander Graf <agraf@suse.de> wrote:
>
> On 11/14/2018 04:34 PM, Bin Meng wrote:
> > On Wed, Nov 14, 2018 at 11:28 PM Andreas Schwab <schwab@suse.de> wrote:
> >> On Nov 14 2018, Bin Meng <bmeng.cn@gmail.com> wrote:
> >>
> >>> - use riscv32-* toolchain to build riscv64 target (-m64 required)
> >>> - use riscv64-* toolchain to build riscv32 target (-m32 required)
> >> riscv does not use -m64/-m32.
> >>
> > Ah, yes! I was brain-dead. I actually wanted to say
> >
> > - use riscv32-* toolchain to build riscv64 target (riscv32 cpu detected)
> > - use riscv64-* toolchain to build riscv32 target (riscv64 cpu detected)
> >
> > and before I hit 'send', I changed it to -m32/-m64. Sorry for the wrong message.
>
> So what would you expect instead?
>

I was expecting using the riscv32-* toolchain we can still build grub
for riscv64 (or using riscv64-* toolchain to build riscv32), i.e. the
similar way to what current U-Boot build for targets like x86, riscv.

Regards,
Bin


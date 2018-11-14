Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMwrh-0006KH-Ee
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 10:14:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48685)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqM-0005Yo-7x
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqL-0006j1-81
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:38 -0500
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:42065)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gMwqL-0006ax-0O
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:37 -0500
Received: by mail-ed1-x542.google.com with SMTP id j6so8962055edp.9
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 07:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=z3NwGLTpfx8zI3t4yAAcJA3f+nEDVPDweQt4P5r6jeA=;
	b=QLg97fPeWrtiEDNcT5QmIjGBtXW0XCr1D9lzVErmT1KaerXnnVKJmUCsnPioRwJNra
	rHKSZmhhF3EJZiJTDxDa1eVXVhiMC7PML0wQPMK4zircSbtm4f/Hb+wLBZL3ZurFxAJ4
	e6QFYyKTjl5wXpMRvvWyog/0MYqRbeTyOyxPQKgNI98v0ZbDJXNB35NbGEtAzTD+AKrX
	r4OpVrwQojk/DODLc22/vP0xMRp04o69Qr78GGtGfcq10G6vv0hSCkri4mG87gdZAkps
	dArWT30Fe2tGuRgPd/XRD7wkScLmrq8XiVmPSMI9+a+RuBt5Nc0ncwdDii+zVshnWDp2
	C50A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=z3NwGLTpfx8zI3t4yAAcJA3f+nEDVPDweQt4P5r6jeA=;
	b=Y1pv9fj8ZKtqvZFOdR5tHsMDZZDJSoff+nr9FabK9hjFy7PtXeiV2QZVEbNdHgVFb/
	i5X1AOkVnd2iWMeywWTkQQ7XbP0+9+iX44LlD06TY8Vowa/Hrb6Q4N7qR9audd7N9Dg2
	0R9euXxo9lLMFvu6OayuTsr4xy5Yci8m+rJAveDUqlcPls/i5juZ/PvDcs/M6C77/s89
	Yty78r8W9llqHG0Yvx6u1AvwdGYIWPeFA6Y07zUh5WbYjZRyNJ154pHU5wCD2QijKTLl
	0CSCRARwHn4bbT0Qxpp+U/D68T9Rr0tTsnUD6nYP7QzvnKMWEDQCOVNe9bmNYsSuGJ6b
	HBIg==
X-Gm-Message-State: AGRZ1gLdh0cWodBGZWHj1caHsz7/VwHqIhFuPX2aFohxuiFx1n585LTm
	UOPvB10aM+E3WDOT2TKdmebHSz5zpt7oZPTEiR0=
X-Google-Smtp-Source: AJdET5eToAjA3JalOiFx8aMS+sc16Xata0U83fj+AL8YQcF9vFlIn2vt2AleJklYEu3VqW/N+4Y8F0tPKHT1wOgPoK8=
X-Received: by 2002:a17:906:518b:: with SMTP id
	y11-v6mr2275628ejk.184.1542208351578; 
	Wed, 14 Nov 2018 07:12:31 -0800 (PST)
MIME-Version: 1.0
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-5-agraf@suse.de>
In-Reply-To: <20181114131138.43713-5-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Wed, 14 Nov 2018 23:12:20 +0800
Message-ID: <CAEUhbmV7wq8yPiBgVqB8-e36mYPE_J6BGYaa=vueN-cB9PwqPA@mail.gmail.com>
Subject: Re: [PATCH v2 04/10] RISC-V: Add setjmp implementation
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, leif.lindholm@linaro.org, pjones@redhat.com, 
	paul.walmsley@sifive.com, david.abdurachmanov@gmail.com,
	atish.patra@wdc.com, 
	schwab@suse.de, mchang@suse.com, Alistair.Francis@wdc.com, 
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>, greentime@andestech.com, 
	rickchen36@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::542
X-Mailman-Approved-At: Wed, 14 Nov 2018 10:13:57 -0500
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
X-List-Received-Date: Wed, 14 Nov 2018 15:12:40 -0000

On Wed, Nov 14, 2018 at 9:11 PM Alexander Graf <agraf@suse.de> wrote:
>
> This patch adds a 32/64 capable setjmp implementation for RISC-V.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>  grub-core/lib/riscv/setjmp.S  | 82 +++++++++++++++++++++++++++++++++++++++++++
>  include/grub/riscv32/setjmp.h | 27 ++++++++++++++
>  include/grub/riscv64/setjmp.h | 27 ++++++++++++++
>  3 files changed, 136 insertions(+)
>  create mode 100644 grub-core/lib/riscv/setjmp.S
>  create mode 100644 include/grub/riscv32/setjmp.h
>  create mode 100644 include/grub/riscv64/setjmp.h
>

Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Tested via 'bootefi' command from U-Boot on QEMU riscv64
Tested-by: Bin Meng <bmeng.cn@gmail.com>


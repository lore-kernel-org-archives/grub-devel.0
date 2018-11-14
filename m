Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMwrg-0006IS-0m
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 10:14:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48704)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqO-0005bZ-Rq
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqL-0006jW-Fx
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:38 -0500
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:39455)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gMwqL-0006em-73
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:37 -0500
Received: by mail-ed1-x541.google.com with SMTP id b14so11439918edt.6
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 07:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=krjJ+KZ6op0e9bwonVCnoucyYwmlPTcJjnRbEbf7jmg=;
	b=T28wbaWPerpP5+RIAxuOAChYuUXDAYrrFFgdeEr2x9dDRPogtJWqS5FzdSv1czGrR1
	yNzPHNA2TBypSvVoHiezDFJt20PUJn2bFp/vushwOlpoUNjGs3AHtlgaF+qokrvYsi/P
	R2QFl4a26ZI2qyzCP9uNBm9+uQH9+AyQWDoCI77qbSKn9/7E2uKxYzlx9g4dyCfeBk4C
	yEYhyqvMCCL7/PmzqvCNN3gdpBAUQ3Pld4zhJezUyNTcAQllkKQPl+l+gNjC2WOlNylJ
	k3/qwEzb8wy6i0KTPSmzXm32fq7lRRmHpuXWQi1iQML4g7Ex7+KT8XmbsrY6IqU6LCzo
	wwRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=krjJ+KZ6op0e9bwonVCnoucyYwmlPTcJjnRbEbf7jmg=;
	b=W9Kzq4uG0jWhbJgY3zd1HIJJ334TvK0lG1PmknYUIXtslntt5m/X1IAzkYfCHMVrJe
	I+RnLhu8SPwC6dqH9Zfl9ueLm9+Y2Sg3bCg+o+Jchfk9aqcq/TILE7Tbpr8LWluyVuQu
	tIbrFdLPuscd3f49TJTodyCi70kq7VmDKe3wyVPzDimpyNbs+wgmsDDHQ5wHiEo61bXw
	OFD2FD/7nCH1F0SsNjawLppUqrMI5ofPk5YjXWgHyJkul+ovvMFazzeUqBdNJ0wCCOCY
	Z+sxmeHnHTYuJAVM69UJ/SIGuotVJUVWWbqk67Og+UTrbhGku4n0E6matBdTv+EnkUbJ
	KxPw==
X-Gm-Message-State: AGRZ1gI2XqO2XDtf/sJseQCClTaVAYgrOgq0aLqCCY35dUmRn86AIpty
	diEKF8ZhDUOA5F4IKamiS8N89hyn+7EiEMdrYbc=
X-Google-Smtp-Source: AJdET5eT4F9waOurL1N/iruq5RTCcMBLI5nbWcq73Inh1bheg+MGirLZRjtDXIUCpTN/6CAFVXz5oM1e2KYu80Lf+1Y=
X-Received: by 2002:a50:de47:: with SMTP id
	a7-v6mr2458367edl.245.1542208354828; 
	Wed, 14 Nov 2018 07:12:34 -0800 (PST)
MIME-Version: 1.0
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-6-agraf@suse.de>
In-Reply-To: <20181114131138.43713-6-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Wed, 14 Nov 2018 23:12:23 +0800
Message-ID: <CAEUhbmWPqUw-LVZYPed5SCcCgMz5SR7Q4puANTy3vrsi9Uej1A@mail.gmail.com>
Subject: Re: [PATCH v2 05/10] RISC-V: Add early startup code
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
X-Received-From: 2a00:1450:4864:20::541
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
X-List-Received-Date: Wed, 14 Nov 2018 15:12:41 -0000

On Wed, Nov 14, 2018 at 9:11 PM Alexander Graf <agraf@suse.de> wrote:
>
> On entry, we need to save the system table pointer as well as our image
> handle. Add an early startup file that saves them and then brings us
> into our main function.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>  grub-core/kern/riscv/efi/startup.S | 49 ++++++++++++++++++++++++++++++++++++++
>  1 file changed, 49 insertions(+)
>  create mode 100644 grub-core/kern/riscv/efi/startup.S
>

Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Tested via 'bootefi' command from U-Boot on QEMU riscv64
Tested-by: Bin Meng <bmeng.cn@gmail.com>


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMwrg-0006JC-Fn
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 10:14:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48682)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqM-0005Yk-6y
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqL-0006ir-5q
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:37 -0500
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:35020)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gMwqK-0006Yx-PI
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:37 -0500
Received: by mail-ed1-x542.google.com with SMTP id x30so9237122edx.2
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 07:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=r3aB1Vcq0Aila/mrNbwPftLnHyg+rDkOkE0eOxdjysg=;
	b=cG8OXrdvhdhOJiFuXj8wGMmfjsA4vzP1tNiAVCRtXzg/RNeqfD0jP9+4ct/BPlC8f7
	7tMJyPIFFJW6qoEgSXiFqUg+6VgB57TRZEeYl7+g17ixN1jXimO5TTn0OyvZQMWCrFr+
	tZ5koqsvj+Q3YMxIwYRd5inMolQPsjANqIXIlvt+muMQhBrIBHf2n1n3kj7YByRn8RrW
	lsDOCmbRApVd++iyCdJm0dyb9vcICXbyhYy49tynUD/5l6hrCe0KScceAcp1K6rwGi+h
	XziG6+WjXJzEYOW8jPfHrvUG1v6tdN7b7whWueCKEOxHbv9d6uWDbBRpjC2F7yMRBtxW
	4jbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=r3aB1Vcq0Aila/mrNbwPftLnHyg+rDkOkE0eOxdjysg=;
	b=EmSroXRtTnWdtj2gT21MbkxZf/lOswBpmekCokcBK4okSFxQprYcEVmopHXZv6Ka+P
	ozGPoqJoZjdK1fcJPvvXU6e2RfUOWxpneRrkv/deE2anpkaS29G1Hs7dzVEQc/O0zzvB
	2yw3wo7qAV2SU0mAE2szkF9UlzhsEXqBhfPtyEKoc/7ufw00sLgdebY8NYlvssYShd3B
	GLuNVwZaATuaBo843Au0l8RBBMhzCCoahcoy8JrHYKq3uf00DaefBw9Fop37lMjyXw8a
	1hqdeE5abmw5NFdKQjAxDuU1VyV/RgiJfYx47ZUdCq2APq9kXLCLWeZuFhGydREmppLI
	uzEg==
X-Gm-Message-State: AGRZ1gKRVnRRxlaXlGPLwJhGx7qvFYUt9DEazvM/q3lx/R0bD7l2lbaS
	bwo+JhPWKlcImQuquEviUtDiuQ2bls4BRQVM63g=
X-Google-Smtp-Source: AJdET5eAlJ/sGOGcOqRwRpGNkD+x756BHx4hsolIWS9gKmjUFkZgaC7CLEpz0VPGfHzbgpQNe+9E9ZgU0u7YrlrmSbM=
X-Received: by 2002:a50:bac6:: with SMTP id x64mr2553860ede.191.1542208347803; 
	Wed, 14 Nov 2018 07:12:27 -0800 (PST)
MIME-Version: 1.0
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-4-agraf@suse.de>
In-Reply-To: <20181114131138.43713-4-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Wed, 14 Nov 2018 23:12:16 +0800
Message-ID: <CAEUhbmV6wPNNygHW1LUrDRU0e1zWgexwuc1G_mK0moW8zfhz1w@mail.gmail.com>
Subject: Re: [PATCH v2 03/10] elf.h: Add RISC-V definitions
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
X-Mailman-Approved-At: Wed, 14 Nov 2018 10:13:56 -0500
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
X-List-Received-Date: Wed, 14 Nov 2018 15:12:39 -0000

On Wed, Nov 14, 2018 at 9:11 PM Alexander Graf <agraf@suse.de> wrote:
>
> The RISC-V ABI document outlines ELF header structure and relocation
> information. Pull the respective magic numbers into our elf header
> so we can make use of them.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>  include/grub/elf.h | 59 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 59 insertions(+)
>

Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Tested via 'bootefi' command from U-Boot on QEMU riscv64
Tested-by: Bin Meng <bmeng.cn@gmail.com>


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY84T-0007vu-9Q
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 07:57:41 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57219)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hY84Q-0007tP-F5
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:57:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hY82X-00007p-Kr
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:55:43 -0400
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:43440)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hY82W-0008UD-RO
	for grub-devel@gnu.org; Tue, 04 Jun 2019 07:55:41 -0400
Received: by mail-wr1-x442.google.com with SMTP id r18so6490121wrm.10
	for <grub-devel@gnu.org>; Tue, 04 Jun 2019 04:55:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=R3GSHVfCFoAaAqrOCWYeUXOodCl+HnXEfQUlpwzJ4Kc=;
	b=pgL10e4+IxWgbjjiadsUK+BOYn1zyYUd5oxf0gnMOV8lszYY9VSuVbIG2k3KUH8mIi
	n0H1p5m/gTOoTOBJXWsuP5WG6F9dvrz36zmGxLZ5sm+lj6CpUtRNtdLY5GQnf4GGYjjJ
	YLN/MCR7YLih6DEjVUbcDcMDbIAHucWN751I5d7ZvMRfp1zIAzMLOsB87mhD3Snf4FsJ
	h8m5VZhPUnsjtN+MK1ilTgqgJ335TAomFJzmtrW5nT8l+Wb/dF/jGE3xNNFV3FAfapky
	chmuJzLuLEEiYic0go1tUD9DvTStTlXyEeNqT7VlY0OlX48hIQApwJZitiEqsbRipT44
	ASdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=R3GSHVfCFoAaAqrOCWYeUXOodCl+HnXEfQUlpwzJ4Kc=;
	b=crj+ieIjqhFjdAXZDCZLmY+cV+y4i9dgzy/kk/O6HcAIHpHDyz3292dTwHgvkCfmz/
	PKeupa++spnWVRjPehYw9oPYx7Th2j2+/NobKZ0PajReykzv2/TFcDZAYp+tkL0sFme5
	rlP/vaVhxWvg6ry/3WPNv7eJjXJGqpLSFTme/Zs24jd5XgEUNt6+0aXVJI2Rf2QEKrfM
	KkYmtmlASlVRIKg4W2p0D6LsWoT/vYB5nLuSYP7bsY6S5TLaJlwOwVSyJQs0voS9Qze0
	XjzNOX4MnMPsGRx5trgSQPsMZViKqxoTGoiV/QW0sU4QrEpcGrSdPkqIWXebDkNH7uzX
	4heA==
X-Gm-Message-State: APjAAAXsLLQ8m3xFL286GmzBAFnM1F8Yz+CIPgD5ssE111yPjwXySEaX
	WHitx+pV4nz3oGojAsxSYpdtWg==
X-Google-Smtp-Source: APXvYqwlgS8552+LWlWwjzx5QGzM2ZfiVme7JtSwe3wHWFPkcmJQAPBkLtpfZYIK8+ho9mxN5Al05A==
X-Received: by 2002:a05:6000:104e:: with SMTP id
	c14mr9809824wrx.71.1559649336254; 
	Tue, 04 Jun 2019 04:55:36 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	f2sm18847283wme.12.2019.06.04.04.55.35
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 04 Jun 2019 04:55:35 -0700 (PDT)
Date: Tue, 4 Jun 2019 12:55:34 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@csgraf.de>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 06/10] travis: Add smoke tests for arm and aarch64
Message-ID: <20190604115533.bdt76qposbnca5er@bivouac.eciton.net>
References: <20190604102734.1525-1-agraf@csgraf.de>
	<20190604102734.1525-7-agraf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190604102734.1525-7-agraf@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::442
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
X-List-Received-Date: Tue, 04 Jun 2019 11:57:39 -0000

On Tue, Jun 04, 2019 at 12:27:30PM +0200, Alexander Graf wrote:
> We've had an arm regression in grub recently where grub would not even
> be able to boot up anymore. So let's include arm and aarch64 in our
> simple "hello world" smoke tests as well.
> 
> For OVMF on ARM to work, we need a newer version of QEMU, add a PPA
> dependency for it.

On the whole, this looks good. *But* the default arm target here is now
armv5t, which is a very different beast from armv7-a (enabled in a
separate patch).

I'm not saying we need to do a full
- armv5t
- armv6
- armv7-a (A32/T32)
- armv7-a (A32 only)
matrix from day 1, but I think it's worth being explicit about which
instruction set we are tasting (also in case the default changes with
future toolchain releases, or we decide to switch where we get our
toolchains from).

So could you add a CFLAGS=-march=armv5t to the arm test?

/
    Leif

> Signed-off-by: Alexander Graf <agraf@csgraf.de>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> ---
> 
> v2 -> v3:
> 
>   - Use 19.03 release firmware files
> ---
>  .travis.yml | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/.travis.yml b/.travis.yml
> index 7945efa14..d6b827960 100644
> --- a/.travis.yml
> +++ b/.travis.yml
> @@ -11,6 +11,8 @@ language: c
>  
>  addons:
>    apt:
> +    sources:
> +    - sourceline: 'ppa:jacob/virtualisation'
>      packages:
>      - libsdl1.2-dev
>      - lzop
> @@ -32,6 +34,8 @@ before_script:
>    - for i in $CROSS_TARGETS; do
>          ( cd /tmp/cross; wget -t 3 -O - https://mirrors.kernel.org/pub/tools/crosstool/files/bin/x86_64/8.1.0/x86_64-gcc-8.1.0-nolibc-$i.tar.xz | tar xJ );
>      done
> +  - if [[ "$GRUB_TARGETS" == *"arm64-efi"* ]]; then wget http://releases.linaro.org/reference-platform/enterprise/firmware/open-source/19.03/release/qemu-aarch64/QEMU_EFI.fd -O QEMU_EFI.aarch64.fd; fi
> +  - if [[ "$GRUB_TARGETS" == *"arm-efi"* ]]; then wget http://releases.linaro.org/reference-platform/enterprise/firmware/open-source/19.03/release/qemu-arm/QEMU_EFI.fd -O QEMU_EFI.arm.fd; fi
>  
>  script:
>    # Comments must be outside the command strings below, or the Travis parser
> @@ -71,7 +75,9 @@ script:
>    - ( for target in $GRUB_TARGETS; do grub-mkimage -c grub.cfg -p / -O $target -o grub-$target echo reboot normal || exit; done )
>  
>    # Run images we know how to run.
> -  - if [[ "$GRUB_TARGETS" == *"x86_64-efi"* ]]; then qemu-system-x86_64 -bios /usr/share/ovmf/OVMF.fd -m 512 -no-reboot -nographic -net nic -net user,tftp=.,bootfile=grub-x86_64-efi | tee grub.log && grep "hello world" grub.log; fi
> +  - if [[ "$GRUB_TARGETS" == *"x86_64-efi"* ]]; then qemu-system-x86_64                          -bios /usr/share/ovmf/OVMF.fd -m 512 -no-reboot -nographic -net nic -net user,tftp=.,bootfile=grub-x86_64-efi | tee grub.log && grep "hello world" grub.log; fi
> +  - if [[ "$GRUB_TARGETS" == *"arm64-efi"* ]];  then qemu-system-aarch64 -M virt -cpu cortex-a57 -bios QEMU_EFI.aarch64.fd     -m 512 -no-reboot -nographic -net nic -net user,tftp=.,bootfile=grub-arm64-efi  | tee grub.log && grep "hello world" grub.log; fi
> +  - if [[ "$GRUB_TARGETS" == *"arm-efi"* ]];    then qemu-system-arm     -M virt -cpu cortex-a15 -bios QEMU_EFI.arm.fd         -m 512 -no-reboot -nographic -net nic -net user,tftp=.,bootfile=grub-arm-efi    | tee grub.log && grep "hello world" grub.log; fi
>  
>  matrix:
>    include:
> -- 
> 2.16.4
> 


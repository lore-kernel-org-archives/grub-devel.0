Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQTsH-0006Ek-Br
	for mharc-grub-devel@gnu.org; Tue, 14 May 2019 05:37:29 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41346)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hQTsE-0006Dk-Di
	for grub-devel@gnu.org; Tue, 14 May 2019 05:37:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hQTsD-0001sN-5Y
	for grub-devel@gnu.org; Tue, 14 May 2019 05:37:26 -0400
Received: from mail-wr1-x441.google.com ([2a00:1450:4864:20::441]:35325)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hQTsC-0001pv-U6
	for grub-devel@gnu.org; Tue, 14 May 2019 05:37:25 -0400
Received: by mail-wr1-x441.google.com with SMTP id w12so18408812wrp.2
	for <grub-devel@gnu.org>; Tue, 14 May 2019 02:37:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=mAdHuqcW8Arr5CZh2hy2D2pt7OVOHYUNXtgRcE5kx5s=;
	b=oAgMBEtBrhIbgTNl9LFe/7455/VPBc8E+jmpc/ub1fm7TkhvbqD2dGnw2Ti2q57KzU
	bBxBn/tAr4DpfMmpcW+PJduwpXnYZYUY2WeRSHC2vMuOYiku3lhtJRaX6cXtPgqM8LFT
	1kPMIuqIGub0oOBizub/6wS7sRUZCtVinCJphN1b/QwIV/vjagyelhRA7gUNAL2a7LAx
	T2nE99ASLmkIJBu5uf1JeeTuJIyKnU9yTRK1FsYFNHPcn/b39Grv2V1o1hZfKGgfsWy8
	zB6Q3lTTUZPRfxFje7q4APST5YTeds5OAZCl6HapSCyGdS3Fxv5XK7MDm5MB7VON24l6
	+tCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=mAdHuqcW8Arr5CZh2hy2D2pt7OVOHYUNXtgRcE5kx5s=;
	b=Vi5/+33s/jDOFmnIfR6pfBEXHNstua9zYkDWV7L2SnclDR8+yWZRHKO2s+/9tVA3dy
	xrPYNgYbWBATk48/6+6+GkKp/awaTRuyToxO0koFeKgdnhnifPrVKCH1qMKivPin3YTh
	fb3+6Snjs0UXh44tS4d3wqzqVYkL2kYSAsQ+ILwc/1z4c/VQ48wRTfbujHjRGqFIGIG3
	xQXtygomK3Bj+305yO8qliW+SReUWYt/9Q1HVQuF/IBbg5av1ekyMbgpma8DwjQwtVD3
	k5U7qJP3+Hheyr/zoKbA3qloLOW3RG3s+z30XvMuMHhemojdTGevv3nHtO5Y8tYl0KE2
	4Ghw==
X-Gm-Message-State: APjAAAVrNRL8J3ToqjVOKDJdmkHtAHnouOIfyx/isk6fQ9tgd1JaNr64
	wFY+y77mMgYeD97p7SRbs8zsqXhJdRc=
X-Google-Smtp-Source: APXvYqwt1uO7cbQarVOCM2MziUEoUKYUKXs3ZblEbNgNScxa9Vbcgnq+yYgAGC31WU+6dKZvns/3Ug==
X-Received: by 2002:adf:cf05:: with SMTP id o5mr5188875wrj.262.1557826641120; 
	Tue, 14 May 2019 02:37:21 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	u125sm6135832wme.15.2019.05.14.02.37.20
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 14 May 2019 02:37:20 -0700 (PDT)
Date: Tue, 14 May 2019 10:37:18 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alexander Graf <agraf@csgraf.de>
Subject: Re: [PATCH v2 6/8] travis: Add smoke tests for arm and aarch64
Message-ID: <20190514093717.4icaigflmskowutr@bivouac.eciton.net>
References: <20190502065537.25636-1-agraf@csgraf.de>
	<20190502065537.25636-7-agraf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190502065537.25636-7-agraf@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::441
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
X-List-Received-Date: Tue, 14 May 2019 09:37:27 -0000

Just noticed this hadn't been merged, so time for a comment :)

On Thu, May 02, 2019 at 08:55:35AM +0200, Alexander Graf wrote:
> We've had an arm regression in grub recently where grub would not even
> be able to boot up anymore. So let's include arm and aarch64 in our
> simple "hello world" smoke tests as well.
> 
> For OVMF on ARM to work, we need a newer version of QEMU, add a PPA
> dependency for it.
> 
> Signed-off-by: Alexander Graf <agraf@csgraf.de>
> ---
>  .travis.yml | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/.travis.yml b/.travis.yml
> index 2722f3a3a..8571d9f1c 100644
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
> +  - if [[ "$GRUB_TARGETS" == *"arm64-efi"* ]]; then wget http://snapshots.linaro.org/components/kernel/leg-virt-tianocore-edk2-upstream/3525/QEMU-AARCH64/RELEASE_GCC5/QEMU_EFI.fd -O QEMU_EFI.aarch64.fd; fi
> +  - if [[ "$GRUB_TARGETS" == *"arm-efi"* ]]; then wget http://snapshots.linaro.org/components/kernel/leg-virt-tianocore-edk2-upstream/3525/QEMU-ARM/RELEASE_GCC5/QEMU_EFI.fd -O QEMU_EFI.arm.fd; fi

Probably don't want to use images from snapshots - they get garbage
collected after a few months.
http://releases.linaro.org/reference-platform/enterprise/firmware/open-source/19.03/release/qemu-aarch64/QEMU_EFI.fd
and
http://releases.linaro.org/reference-platform/enterprise/firmware/open-source/19.03/release/qemu-arm/QEMU_EFI.fd
aren't going anywhere, so are possibly better options.

/
    Leif

>  
>  script:
>    # Comments must be outside the command strings below, or the Travis parser
> @@ -69,7 +73,9 @@ script:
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
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


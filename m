Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gNful-0003FY-HO
	for mharc-grub-devel@gnu.org; Fri, 16 Nov 2018 10:20:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43992)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gNfui-0003E5-Qf
	for grub-devel@gnu.org; Fri, 16 Nov 2018 10:20:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gNfuh-00080r-Ve
	for grub-devel@gnu.org; Fri, 16 Nov 2018 10:20:08 -0500
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444]:33097)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gNfuh-0007zj-Gi
	for grub-devel@gnu.org; Fri, 16 Nov 2018 10:20:07 -0500
Received: by mail-wr1-x444.google.com with SMTP id u9-v6so25264097wrr.0
	for <grub-devel@gnu.org>; Fri, 16 Nov 2018 07:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=YtHpOxvOTuiCX5OW6ZBXIMEexZ4lUNpAWvWOQzlOZdw=;
	b=iv8GwRBDbTx3ChdL9tn+lOACY5OUsRZe7pCRHQuGhMQLm8ULNpkhqaUckCUigmzioQ
	yCobP9bhTNvhpgathgzBXtft6oYPQGXIzTJu+DABK0MOVbfpWkcbyIkTt9wXG4fVzFxI
	HR36RAgMr/wqXY5/r2hxcU1QOtQHZ54OdG9Bs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=YtHpOxvOTuiCX5OW6ZBXIMEexZ4lUNpAWvWOQzlOZdw=;
	b=Lhaj7J8XhZ1+7iLFpoZreXqHOX3YcB46x2z8lRbAXLATiHRe6lZ/B44mt6r/a0YRpM
	dS/U73vKS9dsPqO1oU32PQnaWGAwkmpIEUnbp2Q4YroaB8KMi6SIXNMDiXmvtGErj84X
	7cwJIwk8RL6lR53K+DxN7HokrI6kjBtYxEprpXYljOmwyR43diV96wWJoqKCHTuMolsg
	DWk8dmYUYpM6MwW/O8tKxLfdqqTeh+iRNxWmPqL0gE2JXWTUiI+YuCdd6sKGDm48tCfB
	INta9jPzpujz4IDnnrBqosDnHsFfExxNgO0Uhxv6JRq8Upkyy/qXKzVX5wMvLlCgE6G6
	czRg==
X-Gm-Message-State: AGRZ1gKX82d0U77ygnfvV0jq468mFamkfZ/RUx7vDogG1QRDXj9oUI3C
	5Z+yuI3Ze8TevZNYYmKTNuGBnw==
X-Google-Smtp-Source: AJdET5ctwZSaC+dzs93mHBhBJro7JbJKqsgqAzfXsCszLmZlHRjR7HSJKk4M/9IKElg3p1phWBvFwg==
X-Received: by 2002:adf:a20a:: with SMTP id
	p10-v6mr9719502wra.249.1542381605808; 
	Fri, 16 Nov 2018 07:20:05 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	o15sm13829862wrp.12.2018.11.16.07.20.04
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 16 Nov 2018 07:20:04 -0800 (PST)
Date: Fri, 16 Nov 2018 15:20:03 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Fu Wei <fu.wei@linaro.org>,
	Julien Grall <julien.grall@arm.com>
Subject: Re: [PATCH 0/5] Fix non-x86 builds after verifiers framework merged
Message-ID: <20181116152002.z7pmy3pkiv3tg5xj@bivouac.eciton.net>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<20181116140522.kr2nqpgug57gxtfa@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181116140522.kr2nqpgug57gxtfa@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::444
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
X-List-Received-Date: Fri, 16 Nov 2018 15:20:09 -0000

On Fri, Nov 16, 2018 at 03:05:22PM +0100, Daniel Kiper wrote:
> On Wed, Nov 14, 2018 at 07:29:14PM +0000, Leif Lindholm wrote:
> > The verifiers framework caused some breakage for non-x86
> > platforms that need fixing.
> >
> > Basically, this boils down to:
> > - Add an include guard for verify.h.
> > - Add a new file type for device tree blobs.
> > - Fix an error added to arm64/linux.c.
> > - Add file types to grub_file_open calls.
> >
> > Note: only the common and arm64 fixes have actually been tested.
> >
> > Fu Wei, Julien - can you guys have a look at fixing arm64/xen_boot.c?
> > I'm not 100% certain how multiboot should be handled.
> >
> > Cc: Fu Wei <fu.wei@linaro.org>
> > Cc: Julien Grall <julien.grall@arm.com>
> > Reported-by: Alexander Graf <agraf@suse.de>
> 
> Thanks a lot! Pushed!
> 
> By the way, have you cross compiled GRUB2 ARM stuff on x86? I would
> like to add ARM builds to my test suite and I do not want to reinvent
> the wheel.

Yeah, when I started in 2012, we didn't exactly have arm64 hardware :)

(And sometimes these days I'm still on x86.)

--target=aarch64-linux-gnu or --target=arm-linux-gnueabihf "just
works" with the caveat that 32-bit defaults to the U-Boot API version,
so needs --with-platform=efi for building the UEFI (including U-Boot)
flavour.

Several distros package cross compilation toolchains for both above
targets. Otherwise, latest (gcc 8) can be found at
https://developer.arm.com/open-source/gnu-toolchain/gnu-a/downloads
and less bleeding edge ones can be found under
https://releases.linaro.org/components/toolchain/binaries/

My smoke test is building an image with grub-mkstandalone and loading
a distro kernel/initrd in qemu with EDK2 images from
https://releases.linaro.org/reference-platform/enterprise/firmware/18.02/release/

qemu-system-arm -M virt -cpu cortex-a15 -m 1024M -bios QEMU_EFI.fd -hda fat:rw:fatdir/ -nographic -net none
qemu-system-aarch64 -M virt -cpu cortex-a57 -m 1024M -bios QEMU_EFI.fd -hda fat:rw:fatdir/ -nographic -net none

(I do that even when building/testing natively.)

/
    Leif


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQUJV-0001bd-JX
	for mharc-grub-devel@gnu.org; Tue, 14 May 2019 06:05:37 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50987)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hQUJM-0001WA-Rp
	for grub-devel@gnu.org; Tue, 14 May 2019 06:05:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hQUJH-0006qr-6F
	for grub-devel@gnu.org; Tue, 14 May 2019 06:05:26 -0400
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:47094)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hQUJB-0006PK-GA
	for grub-devel@gnu.org; Tue, 14 May 2019 06:05:19 -0400
Received: by mail-wr1-x442.google.com with SMTP id r7so659543wrr.13
	for <grub-devel@gnu.org>; Tue, 14 May 2019 03:05:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=96dIYukRUxTZpucEj7fc0QP4P9I76mlDfCM0F6PyB5w=;
	b=GDPikekfrLx2pz5rcnXHD9m5+Rzr7yecxmUNiSobwlMGWGCOMJtGNhQeE3TghuvgbH
	vTg+lw5T6qxwdAIfz4kT13u1QyYRvwx0jemeOgtdXQhVMgh3wMU5RpbwIKXxyI4zCpDw
	IhcwBKsgHwQULRJg97VQpr4aBo0V6vn1fO4SkvezOdIr4g6hIraMjCzPb5GM7neGNL/R
	k5Z64i5lzUCimr199/1lrOIEeTJz/lkEhNGdb781NJvOKxO2TlHyCshSH5ptxMhm1pok
	RmtaHl9vcqvlRUB2dDsDEfcQP9ioNoKUI7Gh5tdUHZQLYN3QGJTEKwi/6l64LsezVclP
	3oFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=96dIYukRUxTZpucEj7fc0QP4P9I76mlDfCM0F6PyB5w=;
	b=diInM/rsmBALznhwmiTog2E7BAGVh6z6u0yaAgwQRzijj1fJiDCVg6kYUkk2BPauu7
	vGKeoXgrTf7ZatPnPY3PBEgb6L7sEXQNd8V4A+5e37DEuNere1aK+6r/w3PjrOX5Yt52
	dpqUoBSJ1RO6XOJRRJxY6Vy7fi/BLKPQU0O/Iazq7p1CneqVkEP0w6PgKjordZOvcH10
	A+dX6n6HvuAX3ydevjChqC8jpkEAn7PfSnajzHsE+0a3U60A2Vq1fy1tRMc9Ui31Qgtz
	LbjZZfuCKidOT2JmsPR6iMXlrA6d9KaqctEvMnH9nVW+5ZuikHtKCXoeFwc1H0ve4K7n
	CzNg==
X-Gm-Message-State: APjAAAUlQCJNimdtae85qg3dU5aSQd4U+vx+u3AhmoC0xbRvt4tpIjt+
	o6Lv2HpTiHVtXHLqXAbZEzVuDNf/RWA=
X-Google-Smtp-Source: APXvYqyX/qZBXF/zgWq/z2CYh9IAjMSuH1rmdf5ct+1HDFmj8x37Rzpj3QotiokuKh3JfFahmsD1sg==
X-Received: by 2002:adf:afdf:: with SMTP id y31mr18620466wrd.315.1557828307120;
	Tue, 14 May 2019 03:05:07 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	n2sm27801791wra.89.2019.05.14.03.05.06
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 14 May 2019 03:05:06 -0700 (PDT)
Date: Tue, 14 May 2019 11:05:04 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alexander Graf <agraf@csgraf.de>
Subject: Re: [PATCH v2 7/8] travis: Add ARM thumb target to tests
Message-ID: <20190514100504.glgnspe26wkf3vet@bivouac.eciton.net>
References: <20190502065537.25636-1-agraf@csgraf.de>
	<20190502065537.25636-8-agraf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190502065537.25636-8-agraf@csgraf.de>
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
X-List-Received-Date: Tue, 14 May 2019 10:05:35 -0000

Comment here as well:

On Thu, May 02, 2019 at 08:55:36AM +0200, Alexander Graf wrote:
> We hit an error case which only got triggered on ARM Thumb code. So
> let's make sure we test that combination as well.

This is the default for at least several and possibly most ARMv7-A
distributions/prebuilt toolchains.

So while a good idea, if you want to specifically force instruction
set use, the opposite case needs to be set up with -marm.

> Signed-off-by: Alexander Graf <agraf@csgraf.de>
> ---
>  .travis.yml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/.travis.yml b/.travis.yml
> index 8571d9f1c..d8f6170e6 100644
> --- a/.travis.yml
> +++ b/.travis.yml
> @@ -106,6 +106,11 @@ matrix:
>        env:
>          - GRUB_TARGETS="arm-coreboot-vexpress arm-efi arm-uboot"
>          - CROSS_TARGETS="arm-linux-gnueabi"

But, wait...
arm-linux-gnueabi is the softfloat (v5te) toolchain - if we want to
test that, fine - but we definitely need to test arm-linux-gnueabihf.

First of all, I would expect that this toolchain will not use T32
(Thumb-2) instructions by default, so much of the code will end up
being compiled as A32 anyway.

/
    Leif

> +    - name: "arm_thumb"
> +      env:
> +        - GRUB_TARGETS="arm-coreboot-vexpress arm-efi arm-uboot"
> +        - CROSS_TARGETS="arm-linux-gnueabi"
> +        - TARGET_CFLAGS="-mthumb"
>      - name: "arm64"
>        env:
>          - GRUB_TARGETS="arm64-efi"
> -- 
> 2.16.4
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


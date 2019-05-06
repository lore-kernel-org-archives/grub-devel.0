Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hNiDc-0005Rw-GP
	for mharc-grub-devel@gnu.org; Mon, 06 May 2019 14:20:04 -0400
Received: from eggs.gnu.org ([209.51.188.92]:53759)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hNiDa-0005Rn-Ia
	for grub-devel@gnu.org; Mon, 06 May 2019 14:20:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hNiDZ-0000ea-Fy
	for grub-devel@gnu.org; Mon, 06 May 2019 14:20:02 -0400
Received: from mail-it1-x142.google.com ([2607:f8b0:4864:20::142]:39976)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <neil@nmacleod.com>) id 1hNiDY-0000dW-P0
	for grub-devel@gnu.org; Mon, 06 May 2019 14:20:01 -0400
Received: by mail-it1-x142.google.com with SMTP id g71so6393121ita.5
	for <grub-devel@gnu.org>; Mon, 06 May 2019 11:20:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=nmacleod-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=bhSC1EP1VhjNeWYtVrhUr2IxWv+9qKMaK1n7exOc7WI=;
	b=sWNAyuTKc6i5zBVmzpLOnKeyC83IsmTRrfZ2f1Uvh5mzUDRJaxEIgn+2fmOZxe313Y
	pLChl2c5hsOLKK6ekrCn5V2E3poxmM19X4si8jlSnJpXLVeYz7c6sO3doownnz2cK19n
	DjBT0urwizaCXoLIS5J6qdfdpPHcnp64vctJzIO+ZSamdeezJ3fwCfv8aT8XRLUX+5Qi
	adR3YZo/AbcZcXLtCmXSVvz+wo8+DmSp5spluAX+/jnvicxxfLtNo1FJuh+P+VgMTfyP
	JABxEwdY0lgC5q805j/FOxdOaz7ecH+XrDb6cr9QEc3+jM/reI873J3HU+U4vtWkDrwY
	4IDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=bhSC1EP1VhjNeWYtVrhUr2IxWv+9qKMaK1n7exOc7WI=;
	b=jbccJDkUjVksnoD9EV9lYy5sVHWFfBhVSGXzGLuXd07uVRgZ4sZZzV2V2N8txrWB0m
	JZ5RcjAr1yM1UXcVfI0y4Y89v4FqBfruNjdxigLD3i9v3Wh4AP0v4MfEKJEurlEswfN3
	0Kp+rm59u+ao5Kb6O6trI250L50LfFw0cL3oBL2SMDBsQ+DYARjFjnY4n6AplLmVecla
	LMqppj4W6nnX7nvA+jv8BZEulgQQC2FW6yiyzYy29IoAwcCFcscVeEQSmbzkJtgnqT6A
	sKTMNt0DOLadYiVFlMtBed/bTvxBjANTex5mwoxYHfzJcnsc7qTrMJefSa6ovJrcJUdE
	6jIQ==
X-Gm-Message-State: APjAAAUczbfV+5z7RbuEEbpd5m/2Bw9u8rtKcUUTsQIu4eGlsIMWJEVz
	/SH6VlzyFTzzEgvjMFys2c+Vu2Cma7C6UXlbh8vt/Q==
X-Google-Smtp-Source: APXvYqwCaVTDm+hN/LMqP3oLp0vSV6kDL0/2f0TJ3Gyo16/FKXHVxku+YO1xjgr4wTfQHR61NF0vBtakQl8PhJWxFxI=
X-Received: by 2002:a02:5143:: with SMTP id s64mr19953122jaa.54.1557166798615; 
	Mon, 06 May 2019 11:19:58 -0700 (PDT)
MIME-Version: 1.0
References: <CAFbqK8kGy1RuMOBMsqRRiOjX-eVYfru7WKyV27p+MqNpBAxWZQ@mail.gmail.com>
	<cb630a6f-4fcf-435e-c277-dae749661ba1@physik.fu-berlin.de>
In-Reply-To: <cb630a6f-4fcf-435e-c277-dae749661ba1@physik.fu-berlin.de>
From: Neil MacLeod <neil@nmacleod.com>
Date: Mon, 6 May 2019 19:19:43 +0100
Message-ID: <CAFbqK8moaFr3v=TO+Wa62=7EHz0mx6DNDAdrMC9brMKrtRFYXg@mail.gmail.com>
Subject: Re: gcc9.1 and f2fs
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::142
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
X-List-Received-Date: Mon, 06 May 2019 18:20:03 -0000

Thanks Adrian - testing with your patch now, will be another hour or
so until the build is complete (cross-compiling environment with own
toolchain etc.)

Just a correction, I'm testing with
4dd4ceec023111a4ccf69f8de6fa0885c6847a35 (current HEAD) - looks like I
cut & pasted a rev from a different repo in my original post!

Regards
Neil

On Mon, 6 May 2019 at 18:59, John Paul Adrian Glaubitz
<glaubitz@physik.fu-berlin.de> wrote:
>
> On 5/6/19 7:15 PM, Neil MacLeod wrote:
> > Does anyone have a patch?
>
> Try the attached patch.
>
> Adrian
>
> --
>  .''`.  John Paul Adrian Glaubitz
> : :' :  Debian Developer - glaubitz@debian.org
> `. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
>   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


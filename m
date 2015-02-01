Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YHti4-0006wm-Vv
	for mharc-grub-devel@gnu.org; Sun, 01 Feb 2015 07:33:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42870)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YHti1-0006ug-3x
	for grub-devel@gnu.org; Sun, 01 Feb 2015 07:33:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YHthx-0004On-UQ
	for grub-devel@gnu.org; Sun, 01 Feb 2015 07:33:01 -0500
Received: from mail-we0-f179.google.com ([74.125.82.179]:51268)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YHthx-0004Oj-PF
	for grub-devel@gnu.org; Sun, 01 Feb 2015 07:32:57 -0500
Received: by mail-we0-f179.google.com with SMTP id q59so34472107wes.10
	for <grub-devel@gnu.org>; Sun, 01 Feb 2015 04:32:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=15dbu+H4sXRHJSMETK1cultkADGH28XcRRg8EmSM148=;
	b=SCKTuqqs4s4MntfznzbMtBCJoLGFHBHfoLmVgFVpTDYSKovBQIwOcWBk+oavVj5TUN
	3vvBFGXM8MHBcs63uvmkvAN54u9jYaDfptEdwfZpUDQXQZQGGlODXnFstCub3B9hiFX1
	2vcEKxfielkyZx4GEH7GfeAP1nbMqyzBqkRiD8F9VJUhozitjHG3gOJ5ZhtPgR2vJftS
	hCV2WU9VSeI2YNWVKtW47cLVFVMftRtYW3+xrutVP22lKcTgdwV3KQchh5gcLlUkpAPU
	5koS0imOXgWTJAqZUjC7MeZtu4g24s0BabjegiyAmhdTjSdEC645NGq0JIvBiMfn7CGk
	nviA==
X-Gm-Message-State: ALoCoQm1FawNT5bayTEP0MaF87N7+M0U2sUrNusKV/mkAPlOoNEzaLRocU/zLHbBMHUk09Q1VuAc
X-Received: by 10.180.75.102 with SMTP id b6mr13583232wiw.75.1422793976714;
	Sun, 01 Feb 2015 04:32:56 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id u17sm15169617wij.2.2015.02.01.04.32.55
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Sun, 01 Feb 2015 04:32:55 -0800 (PST)
Date: Sun, 1 Feb 2015 12:32:53 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: R_ARM(_THM)_MOVT_ABS(_NC) support
Message-ID: <20150201123253.GP4278@bivouac.eciton.net>
References: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
	<20150131114509.GN4278@bivouac.eciton.net>
	<CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
	<20150201105112.GO4278@bivouac.eciton.net>
	<CAN9vWDLET8ef2hUL01yeQ__CvpQWxJ-xvxL9uy=qbd-1hsJO0A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAN9vWDLET8ef2hUL01yeQ__CvpQWxJ-xvxL9uy=qbd-1hsJO0A@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.179
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 01 Feb 2015 12:33:02 -0000

On Sun, Feb 01, 2015 at 12:43:40PM +0100, Michael Zimmermann wrote:
> mkimage:
> grub-mkimage -c load.cfg -O arm-uboot -o uboot.img -d ./grub-core -T
> 0x89000000 m list of modules

Ok, so that command line tells me you are not using a plain upstream
grub, but have added Ian Campbell's patches to relocate the image base
address at mkimage time:
http://lists.gnu.org/archive/html/grub-devel/2013-12/msg00421.html
(This would have been useful to mention up front.)

Did you get this source code from somewhere, or have you applied it
yourself to a current version?

> I add these cflags to get static tools(mkimage etc). If I remove it I
> get the same result.

OK.

/
    Leif


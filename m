Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YHs7f-0002JF-5v
	for mharc-grub-devel@gnu.org; Sun, 01 Feb 2015 05:51:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33341)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YHs7c-0002IR-Ji
	for grub-devel@gnu.org; Sun, 01 Feb 2015 05:51:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YHs7Y-0001u0-R0
	for grub-devel@gnu.org; Sun, 01 Feb 2015 05:51:20 -0500
Received: from mail-wi0-f169.google.com ([209.85.212.169]:38641)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YHs7Y-0001ti-L2
	for grub-devel@gnu.org; Sun, 01 Feb 2015 05:51:16 -0500
Received: by mail-wi0-f169.google.com with SMTP id h11so10490912wiw.0
	for <grub-devel@gnu.org>; Sun, 01 Feb 2015 02:51:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=7Im0/s/34IRWPtK62/qaKbcK5uYiP9+wCs1H8hcoRUc=;
	b=FzCmuXLarRlkTpuEuVPq5+OPKIOqYd+/Wk24W3hPF1ikmG+/u4uYmqcsIjuX4OT9p7
	rsmmyu9CxEoRgAc6JUbThEw6W2sXu/urWU9CYHZrII1lr3XZGoOLP0c46f2P3h0kIs+i
	5Qf+9oxBBYKBYk5uMFHpVtglXgWhBd4H2dwwBh5IhQ11BAVGnrWRG2+B19tZiagTvu2c
	zClSRGasVcY0eOGJ9P8veBwAvw5PGUhiFw+Izz5ubLcDxrc4y1VVHyTfexYXr2V5gOp/
	ErQrUVrUQ2KGuROz2zYQHK06ziYd0n3MJL6Mv8BlSUN8WaBkChZOHVNotC0qatJNwH8H
	ZENg==
X-Gm-Message-State: ALoCoQkCRQBC4nzjm8xfBfZLXw4b1Qw6/mWCkcJgPUxwxh5Rl8QGtemVv4ez6436jm3ADfk4YO2Q
X-Received: by 10.194.192.4 with SMTP id hc4mr32187458wjc.59.1422787875766;
	Sun, 01 Feb 2015 02:51:15 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id q4sm14861527wiz.4.2015.02.01.02.51.14
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Sun, 01 Feb 2015 02:51:14 -0800 (PST)
Date: Sun, 1 Feb 2015 10:51:12 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: R_ARM(_THM)_MOVT_ABS(_NC) support
Message-ID: <20150201105112.GO4278@bivouac.eciton.net>
References: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
	<20150131114509.GN4278@bivouac.eciton.net>
	<CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.169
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
X-List-Received-Date: Sun, 01 Feb 2015 10:51:21 -0000

On Sat, Jan 31, 2015 at 01:00:29PM +0100, Michael Zimmermann wrote:
> The configure line:
> ./configure --host arm-linux-gnueabihf CFLAGS='-static-libgcc
> -Wl,-static' TARGET_CFLAGS='-O3'
> 
> My compiler is gcc-linaro-arm-linux-gnueabihf-4.9-2014.09 (
> http://releases.linaro.org/14.09/components/toolchain/binaries )

Hmm, I am unable to reproduce this, using the same toolchain and those
options to configure.

How are you invoking mkimage?

(And why are you adding those additional CFLAGS.)

/
    Leif


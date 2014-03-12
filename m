Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WNgiW-0003TJ-SB
	for mharc-grub-devel@gnu.org; Wed, 12 Mar 2014 06:48:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50023)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1WNgiP-0003SV-Vd
	for grub-devel@gnu.org; Wed, 12 Mar 2014 06:48:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1WNgiL-0002QF-Ld
	for grub-devel@gnu.org; Wed, 12 Mar 2014 06:48:49 -0400
Received: from mail-wi0-f180.google.com ([209.85.212.180]:48056)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1WNgiL-0002Pz-FK
	for grub-devel@gnu.org; Wed, 12 Mar 2014 06:48:45 -0400
Received: by mail-wi0-f180.google.com with SMTP id hm4so2154420wib.7
	for <grub-devel@gnu.org>; Wed, 12 Mar 2014 03:48:44 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=npRZ7ZpHNdx9T2zfSEQaBrD02curghNdZF866npJfk0=;
	b=KelJf1rdTTWZhNzecYBqvXNlZUHi3h/V8Aks7PoASB2LV+rR9s2EMw6cORf1AFcxI9
	m6qiJTGRZAsGd6J4lRrHtYRjeeVcbeF1Y6ecwfJvWnCHvXw6RsAMnt27lJbdKRUFYSM7
	dp6PNrol6OB/JyBRqml7TXO3Jj4jl+ijC2kxIKlCMHv34k1R6IO603CeyGnbGE64Wwzx
	zPVCcvWCZSDKJDzYdTuA6YoYHlRn/pErCwdSx1qwf7AQT9gwePKTzIYjV0jBPM3bmWaQ
	bxRFBP4iLF97ckn+KMFoND5KzUZ5kmD+1KL5UH+vsLBoTTlzp4c4NrFQDosVdYZuUZbU
	9uYA==
X-Gm-Message-State: ALoCoQmlhFmdBntI14sw2AEH0J8fU23BcNvU5WoO7gqWnY8x8euK3QGp+y66QLh6ptdJ3ZVBu2hX
X-Received: by 10.180.83.137 with SMTP id q9mr7065546wiy.55.1394621324205;
	Wed, 12 Mar 2014 03:48:44 -0700 (PDT)
Received: from bivouac.eciton.net ([2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id fo6sm14880549wib.7.2014.03.12.03.48.42
	for <multiple recipients>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 12 Mar 2014 03:48:43 -0700 (PDT)
Date: Wed, 12 Mar 2014 10:50:59 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: =?utf-8?B?5p6X5o+G5paM?= <linbinbin9527@gmail.com>
Subject: Re: Questions about booting Linux kernel using AARCH64 GRUB
Message-ID: <20140312105059.GH12169@bivouac.eciton.net>
References: <CA+iBv_Zt1HfXiSxkunAdJ+ZMQC_g199QREu3vfkXAfsXnooy5A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CA+iBv_Zt1HfXiSxkunAdJ+ZMQC_g199QREu3vfkXAfsXnooy5A@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.180
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Wed, 12 Mar 2014 10:48:54 -0000

Hi Cedric,

On Wed, Mar 12, 2014 at 11:00:43AM +0800, 林揆斌 wrote:
> I got some questions about the routine "grub_linux_boot" in "grub-core/loader/
> arm64/linux.c"
> from master branch of this repo: "git://git.savannah.gnu.org/grub.git" and
> would like your help.
> The questions are as follows:
> 
> 1. From my understanding, this routine uses bootservice->load_image in line 274
> and bootservice->start_image in line 297 to load/start the Linux kernel (i.e.
> zImage), is it correct?
> Or it is actually loading something else?
> 
> 2. If question 1 were true, does it mean that the Linux kernel should be in PE
> format? Because 
> bootservice->load_image requires the file to be in that format otherwise it
> will return "UNSUPPORTED", which is the problem I'm facing now.
> 
> 3. If question 2 were true, how to solve this problem? Do I have to tweak
> zImage to PE format?

The answer to all three questions is actually the same:

You are correct that load_image/start_image require a valid EFI
application.

On (U)EFI platforms, Linux can be compiled with a built-in "stub" loader,
while at the same time remaining a valid bzImage-zImage/Image. The stub
loader is a PE/COFF EFI application.
The Linux configuration option is CONFIG_EFI_STUB.

The support for doing this on arm64 is not yet in mainline Linux, but
we are hoping it can be merged for 3.15. If you want to use it before
then, support is in https://git.linaro.org/arm/acpi/leg-kernel.git.

Best Regards,

Leif


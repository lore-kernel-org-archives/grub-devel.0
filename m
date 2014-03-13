Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WO3OE-0000Hw-7h
	for mharc-grub-devel@gnu.org; Thu, 13 Mar 2014 07:01:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53118)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1WO3O7-0000Fc-0C
	for grub-devel@gnu.org; Thu, 13 Mar 2014 07:01:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1WO3O0-0007bZ-6E
	for grub-devel@gnu.org; Thu, 13 Mar 2014 07:01:22 -0400
Received: from mail-wg0-f45.google.com ([74.125.82.45]:55822)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1WO3O0-0007bV-06
	for grub-devel@gnu.org; Thu, 13 Mar 2014 07:01:16 -0400
Received: by mail-wg0-f45.google.com with SMTP id l18so679007wgh.4
	for <grub-devel@gnu.org>; Thu, 13 Mar 2014 04:01:14 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=9g69cZIepapQwbMlJ4SCusfy46ydD6XBwcXpRhieJrs=;
	b=VD7wMTBu6QHv9kjN6R6tWrTyz5UEfh+kmK4PGI3X7JJb+VI6dnpwn0dc2WE0VTGI7k
	rFBz3vLMrv12jkMe9Z8ezWdziHIESsIghT2GFXCBvDXZ3NEHXisaUdc4ub+x+1GkhY+P
	P+foXgbNPhK7A4pFbMLyXdMPsgU1iFYUw7ZjmIC3MQdMeOXDzjGcQjLMnfiiS0IRy8hv
	5cdVqKzdWMyngMM4RgJrW9a/jxg1l8ht1CJubB9WDjG8q+M1CVm/v9cAS2Fe8SojSbRN
	wf5Qn/GLgSub2SMse0PKeqYR/QaaVAySMvGWydawzo8f5qlWt6UxBIU0TeJhjpFMLLFt
	1Mtg==
X-Gm-Message-State: ALoCoQmQnBBzUNilaZtBShdHcE4Hlw6Ie8opKm2qVs7jjsE2Gr6at//RPNVkfVEkwtcXR8Vv5wVT
X-Received: by 10.180.77.200 with SMTP id u8mr1083691wiw.48.1394708474637;
	Thu, 13 Mar 2014 04:01:14 -0700 (PDT)
Received: from bivouac.eciton.net ([2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id fb6sm24475808wib.2.2014.03.13.04.01.13
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Thu, 13 Mar 2014 04:01:13 -0700 (PDT)
Date: Thu, 13 Mar 2014 11:03:32 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Questions about booting Linux kernel using AARCH64 GRUB
Message-ID: <20140313110332.GL12169@bivouac.eciton.net>
References: <CA+iBv_Zt1HfXiSxkunAdJ+ZMQC_g199QREu3vfkXAfsXnooy5A@mail.gmail.com>
	<20140312105059.GH12169@bivouac.eciton.net>
	<20140313094132.519d624b@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20140313094132.519d624b@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.45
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
X-List-Received-Date: Thu, 13 Mar 2014 11:01:29 -0000

On Thu, Mar 13, 2014 at 09:41:32AM +0400, Andrey Borzenkov wrote:
> > > 3. If question 2 were true, how to solve this problem? Do I have to tweak
> > > zImage to PE format?
> > 
> > The answer to all three questions is actually the same:
> > 
> > You are correct that load_image/start_image require a valid EFI
> > application.
> 
> Is it something AArch64 specific? On x86 grub can load native vmlinuz;
> is it not possible on AArch64?

The decision was made to (at least for the time being) keep the boot
protocol between UEFI and the Linux kernel closed.
Hence, while an Image (no zImage on AArch64) loader could be implemented
for AArch64, the booted kernel would not support runtime services (and
have some other limitations too, since the configuration tables would be
inaccessible).

> I mean, it is fine to rely on EFI, but
> then you at least need to rename "linux" into "linuxefi" to match
> existing x86 convention, otherwise it is extremely confusing.

That's not a convention, it's a workaround. A workaround for the x86
UEFI support being held out-of-tree[1], and hence not possible to
integrate with the core Linux loader.

Debian/Ubuntu support using "linux" and distinguish between methods by
checking for an MZ header. This to me is cleaner than having a
separate command, when the actual config file/command line interfaces
remain 100% compatible.

The arm64 linux loader does this check - it just does not currently
implement an Image loader. If we expect a U-Boot port for arm64, then
such a loader will need to be added.

/
    Leif

[1] We need to fix this. There is no need for the x86 UEFI stub
    support to be entirely entangled with the shim support.


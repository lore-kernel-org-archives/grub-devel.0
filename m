Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a5zBn-0003jJ-1K
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2015 12:03:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34339)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1a5zBl-0003j3-EV
	for grub-devel@gnu.org; Mon, 07 Dec 2015 12:03:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1a5zBk-0005yx-EK
	for grub-devel@gnu.org; Mon, 07 Dec 2015 12:03:01 -0500
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:38300)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1a5zBk-0005ye-7G
	for grub-devel@gnu.org; Mon, 07 Dec 2015 12:03:00 -0500
Received: by wmec201 with SMTP id c201so159562727wme.1
	for <grub-devel@gnu.org>; Mon, 07 Dec 2015 09:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linaro-org.20150623.gappssmtp.com; s=20150623;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=wAI7dnwBufkbtoGpJQJTevPN4kX1iL7HECSx47P9Vns=;
	b=voGhyDygd3MOEeMY6maseepHkYOosM5xRsC1+xEUQAeGqpqTqTrG/7knEHm6Sb6gt2
	cxW2KchCVKib0GPhVRqokaY9CGPtg2At6DrJrrL1VYadFA0jRkrXhUBVJ0j9yfd7h1zB
	altGFoSWndnIQCHGkzJUyPA1joQD6SO2gARRKz0calC8AVW9iAR8REnbA5mSGPoWYxSV
	39s7HCYOtxQPo19sMss8JYJfm5nXyIgFISZSt/79qWmLO15+dx03lIcfF927iraj++8r
	MsYs599Ltkqio3v4/rqHvg1U/7YzUiaTAxNBiiPfk0PiNoYxGGdU0nc1x8+l4m/Znh9N
	26qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=wAI7dnwBufkbtoGpJQJTevPN4kX1iL7HECSx47P9Vns=;
	b=iMwNU78dwNvqJORBK55kDQuKwADlZXUs87FqGbbJiff7NeLOXpt+JfUIt392okT/k0
	/DUgZ316TZQZjbXJbbiKIjkOskCCnGf43AaNlrvnXm4W0gTd08oaFwUbZkUJPij2SPzc
	YIH7nPx/y8Hv3x612xciQ9/fqDuuVy7FIhYYtObkMd8PeqOD0ivB7Mt2GoY6Y0FoSSyW
	g5K9mz/xYucMH0ou5NEY93Uh8weXOiPzaq396UXXdr0DXDPfDrF2YgpFYUB2rDHrY+7f
	RQwljaBzmVE2Sya7gsMj2aM9x6EBmTOIjqs9tc1phIdqGLTifJusjLKolMkNFEp/yVHb
	MPLQ==
X-Gm-Message-State: ALoCoQlm7d8CHUMH6CPbxwSAqlnGlrGfsC7jPGQXb7hAGdDRt3QHC2iWcyLNaJCDKc7OPKldNtX5
X-Received: by 10.194.219.164 with SMTP id pp4mr9544045wjc.37.1449507779232;
	Mon, 07 Dec 2015 09:02:59 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	q74sm22621666wmd.0.2015.12.07.09.02.58
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 07 Dec 2015 09:02:58 -0800 (PST)
Date: Mon, 7 Dec 2015 17:02:56 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: State of ARM port
Message-ID: <20151207170256.GS1108@bivouac.eciton.net>
References: <565AACBA.7050503@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <565AACBA.7050503@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22d
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 07 Dec 2015 17:03:02 -0000

Hi Andrei,

Sorry, have been off on holiday.

On Sun, Nov 29, 2015 at 10:43:54AM +0300, Andrei Borzenkov wrote:
> It seems that distributions tend to focus on native U-Boot support for
> extlinux-like configuration and direct loading of Linux kernel/FDT.
> Recently it came up for openSUSE, reasons were named

Debian don't, and I'm not sure I've heard of any others moving that
direction, so I don't know if it can be called a trend.

> 1. upstream U-Boot prefers extlinux for loading, CONFIG_API is
> considered edge case, deprecated. They do not consider GRUB valid reason
> to maintain it :)

Do you have any references to this?
(Not questioning it, sounds likely, but would like to read through
any existing discussions.)

> 2. GRUB requires patching for each board to set valid link address

Yeah :(

> 3. some general issues on specific boards

Hmm?

> 1 requires active commitment from U-Boot community, apparently it is
> lacking. To properly fix 2 we need relocation support in U-Boot; which
> again returns us to "GRUB not being interesting to U-Boot community" :)

No, 2 would be totally fixable in GRUB. It would just take someone
actually making the grub kernel position independent. And I haven't
managed to find the time in the past two years...

> 3 depends on motivation to debug and fix issues; as long as GRUB is not
> considered there is none.
> 
> So what should we do with this port?

Unsure.

I have had people start asking me for the arm64 variant, but if the
U-Boot community is actively disintirested in providing an API to hook
into, this may not make sense.

Regards,

Leif


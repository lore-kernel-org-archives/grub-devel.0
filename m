Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aCWxD-0002fV-Gx
	for mharc-grub-devel@gnu.org; Fri, 25 Dec 2015 13:19:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47750)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aCWxA-0002e5-Ie
	for grub-devel@gnu.org; Fri, 25 Dec 2015 13:19:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aCWx9-0006HW-Is
	for grub-devel@gnu.org; Fri, 25 Dec 2015 13:19:00 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:34481)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aCWx9-0006HS-Bg
	for grub-devel@gnu.org; Fri, 25 Dec 2015 13:18:59 -0500
Received: by mail-wm0-x236.google.com with SMTP id l126so206628844wml.1
	for <grub-devel@gnu.org>; Fri, 25 Dec 2015 10:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=w4IATHAmIPID2vniGoiiQJZl96uDqZd0ve+0T/RpQFY=;
	b=hgfR7T+pKIwWufEp9R7uFgNY1vqQTVAGCsgsF33hxNv8773rUGUHCekBrcbAj2SDiG
	reQERydLLv5q/orGh+XgWiLFvHWtZf70XbUOJmUWqGsJKLPtKP6DJn3KXN7dyBjujShh
	XPayo7hmnLaBEdYVQNybIvOkpdjGfY63H/IAU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=w4IATHAmIPID2vniGoiiQJZl96uDqZd0ve+0T/RpQFY=;
	b=dlWHzq2y2AdwDL/cOY+XclpSiNUQJPmoJt5cgFi05i9RUSyguGHjnZCCuv0U1BV0Vi
	2ks77AgQPLUdAAUpjBiLIZ+OSrvii6tF0Tv41xTZmnjZQ5LOO2rep7Rj83XzEppewofe
	B+mvkQhNCAFjWQONTYWnG03bL5lZSL5kotYy+i1C37yZR/pTLkxZqfe2HX/f5KzRLBvD
	e/P9+E4ztrlYYH9d5gX2v94rT7VdooY1zJbdnWX2Oh0evhZbwPtmZey2or3OlDKTipVo
	V3YFn+vD2UA3K+p36R4R4ulzA6K4eAVXkEL23jURKn17Ag1H820uoWS3QQ4cRkERByUv
	zrmA==
X-Gm-Message-State: ALoCoQns38m4zJ07fGyK3GraU9n28NXH/dvg4YU5q5nL/2fLdOzJNIvj5MPS690/QbAA5hOjYfqL7+QrCX/VkRE0lbndL0JHeg==
X-Received: by 10.194.185.231 with SMTP id ff7mr28524142wjc.23.1451067538417; 
	Fri, 25 Dec 2015 10:18:58 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	cl2sm45939414wjc.33.2015.12.25.10.18.57
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 25 Dec 2015 10:18:57 -0800 (PST)
Date: Fri, 25 Dec 2015 18:18:55 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Colin Watson <cjwatson@ubuntu.com>
Subject: Re: [PATCH] arm64: build with -mcmodel=large
Message-ID: <20151225181855.GU25034@bivouac.eciton.net>
References: <20151224041420.GA26276@riva.ucam.org>
	<20151224042029.GC26276@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20151224042029.GC26276@riva.ucam.org>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Fri, 25 Dec 2015 18:19:01 -0000

On Thu, Dec 24, 2015 at 04:20:29AM +0000, Colin Watson wrote:
> On Thu, Dec 24, 2015 at 04:14:20AM +0000, Colin Watson wrote:
> > This fixes a build failure with very current GCC versions, such as the one
> > in Ubuntu xenial.  Leif (or anyone with suitable arm64 systems), would you
> > mind testing that this doesn't break things?  I've tested that it builds
> > cleanly now, but I don't have a particularly convenient way to do any
> > run-time tests.
> 
> Never mind, I spoke too soon and withdraw this patch, since this doesn't
> actually fix the problem, which is:
> 
>   $ obj/grub-efi-arm64/grub-mkimage -O arm64-efi -o test.efi -d obj/grub-efi-arm64/grub-core -p /boot/grub -v ext2
>   obj/grub-efi-arm64/grub-mkimage: info: the total module size is 0x37e8.

*snip*

>   obj/grub-efi-arm64/grub-mkimage: info: dealing with the relocation section .rela.text for .text.
>   obj/grub-efi-arm64/grub-mkimage: error: relocation 0x113 is not implemented yet.
> 
> Would anyone arm64-knowledgeable mind taking a look at this?

So, it seems this toolchain generates the HI21/LO12 relocation combo:
- R_AARCH64_ADR_PREL_PG_HI21/R_AARCH64_ADR_PREL_PG_HI21_NC
- R_AARCH64_LDST16_ABS_LO12_NC
- R_AARCH64_LDST32_ABS_LO12_NC
- R_AARCH64_LDST64_ABS_LO12_NC
- R_AARCH64_LDST128_ABS_LO12_NC

So I'll implement support for these.

With regards to your -mcmodel=large patch - that didn't change
anything because I already hardcoded that into
conf/Makefile.common. Your suggested patch is probably the better way
of doing it - so do consider pushing that anyway (dropping the
Makefile.common stanza at the same time).

/
    Leif


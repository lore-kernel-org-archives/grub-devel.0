Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z06Vh-0008Om-6h
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2015 07:07:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57775)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Z06Ve-0008O9-4S
	for grub-devel@gnu.org; Wed, 03 Jun 2015 07:06:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Z06Va-00021N-0B
	for grub-devel@gnu.org; Wed, 03 Jun 2015 07:06:58 -0400
Received: from mail-wi0-f181.google.com ([209.85.212.181]:36650)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Z06VZ-000205-Rc
	for grub-devel@gnu.org; Wed, 03 Jun 2015 07:06:53 -0400
Received: by wibdq8 with SMTP id dq8so87083720wib.1
	for <grub-devel@gnu.org>; Wed, 03 Jun 2015 04:06:53 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=J1o6/AlmGM/oCPrPYI0CNZpqKKXMJNWSqojgbQgBtLI=;
	b=hbB81Bmy5X+dxzWfjco08mJQ1JNAhq+MvWRcwquac6BaWTvZmRV6BKdmuS6h0vvdNY
	X/FVkuKcphmcv6tEh7qgiqorVPY0o/rSfLyU7OJV9kYjihPRvbG1gXpMiQPHeaak/y1h
	o2paIMUM3Wp9m2oAQUK1RZZqDqMFF9hRSfV1MrQDpjYJ+zXi65Ji8INtVF0vpmUqp99M
	A2UQuqYnEaa8exzXUlRYsLkPzhgV8gu9tPPl73vOXsbrnmkzJ+zyi3OkxfDbB4kV1PTr
	ZqHgu6IFMuUPbCWfLEod4Z07ORQojNImzyV/ya/+fwkklkhoZ1a6pUvDWjhOEfkyV3yR
	VzHg==
X-Gm-Message-State: ALoCoQmTGiv5Ge0B9HFH6cgKX0jkQB9W9B7nBmdai/jT1aH8kVvNFxKKSg5l9o9mwQX751gp99L3
X-Received: by 10.181.25.234 with SMTP id it10mr10700123wid.41.1433329613299; 
	Wed, 03 Jun 2015 04:06:53 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by mx.google.com with ESMTPSA id
	ez19sm26038015wid.19.2015.06.03.04.06.52
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 03 Jun 2015 04:06:52 -0700 (PDT)
Date: Wed, 3 Jun 2015 12:06:50 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: arm64 softfloat
Message-ID: <20150603110650.GM8790@bivouac.eciton.net>
References: <20150602120917.GI8790@bivouac.eciton.net>
	<CAEaD8JMUuHKmrrL=24F4_430=X2cYxYAYnzBz35FZraYjisHjQ@mail.gmail.com>
	<20150602145531.GK8790@bivouac.eciton.net>
	<556DDBCC.3000500@gmail.com>
	<20150602195112.5d178bb7@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20150602195112.5d178bb7@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.181
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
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
X-List-Received-Date: Wed, 03 Jun 2015 11:06:59 -0000

On Tue, Jun 02, 2015 at 07:51:12PM +0300, Andrei Borzenkov wrote:
> > What is the relation of -mgeneral-regs-only with +nofp? The decription
> > of -mgeneral-regs-only in manual is very vague
> 
> According to
> http://infocenter.arm.com/help/index.jsp?topic=/com.arm.doc.dui0774a/chr1392305446662.html

That is ARM's commercial clang-based compiler suite though, not
upstream clang.
 
> 1.16 -mgeneral-regs-only
> 
> Prevents the use of floating-point instructions or floating-point registers.
> Note
> The -mgeneral-regs-only option is only valid with the aarch64-arm-none-eabi target. Use -mfpu=none to prevent the use of floating-point instructions or floating-point registers for the armv8a-arm-none-eabi target.
> 
> The description is for armclang; we can just hope that GCC is using the
> same semantic.

https://gcc.gnu.org/onlinedocs/gcc/AArch64-Options.html
---
Generate code which uses only the general registers. 
---

http://clang.llvm.org/docs/UsersManual.html
---
Generate code which only uses the general purpose registers.

This option restricts the generated code to use general registers
only. This only applies to the AArch64 architecture.
---

/
    Leif


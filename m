Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fdxaB-0007fz-Mx
	for mharc-grub-devel@gnu.org; Fri, 13 Jul 2018 08:53:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37137)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fdxa9-0007ft-EI
	for grub-devel@gnu.org; Fri, 13 Jul 2018 08:53:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fdxa8-0008Dw-IM
	for grub-devel@gnu.org; Fri, 13 Jul 2018 08:53:57 -0400
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:40090)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fdxa8-0008C7-9X
	for grub-devel@gnu.org; Fri, 13 Jul 2018 08:53:56 -0400
Received: by mail-wr1-x442.google.com with SMTP id t6-v6so25017780wrn.7
	for <grub-devel@gnu.org>; Fri, 13 Jul 2018 05:53:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=GdHFAyH2vb+biUdpSWB0SMSS0F/r+h18joS9pR6SiCM=;
	b=fTNEY0f6rsEkaHdtWtEMMOsa0o46dSj6msMfPfO/KSac0rlBaoh5mYlrOym1siHHV1
	+bH6pO/n+LuWk4wciJczJMrT4nQjGFqsT+mEjEE1Jd1EAT9PmyeRKAPQ/8b14IqBug9d
	YYDWEb6R9e3VbclHUreSUru3yYVsX344zgBXg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=GdHFAyH2vb+biUdpSWB0SMSS0F/r+h18joS9pR6SiCM=;
	b=dfM5RZGdcUtySxFEVJNZmHwHbT/FvK1HUCX34YsAk1qCutHuWgF8i/Ly0fxBY59PJd
	jqndNELhPpQguYv6zR1ZOLYcy8bbzQsoGwwYxhuAHdIOusfl7ndX2YlT/6n4q90X6siT
	8Mqmny3XGtq5iQ78YMIOEVkdW2UKYDw9Hu7iljkXEuQLAJuj8yL4tF5HZc09HEt7WtFD
	S8wa/0e/hcL01HtsOfX6CvXuEIN5QfAjNZT639tU6a1dF+cCX27N2Afe1/ZKeEFlGBRg
	Fy7SOedgDlz7e9fW/rBq6fC2nI6wB7QSGBZzQU97L7jy2WkdF0LcYw5cjEIMlri3gYY0
	XF+Q==
X-Gm-Message-State: AOUpUlEbhWEFP3imr89N6oodQdkTxJH6O1iOsy3NUnVqJFoRQEG6lQRM
	gxC4gdLe+bMXVqw+PxPHL9BWRg==
X-Google-Smtp-Source: AAOMgpfsG+vgLk27cenICv6LTYq+uCpEH98CnCHNiswd4nlt26ixynHQtxOiaxB+Is7YvgWuHss8Nw==
X-Received: by 2002:adf:9546:: with SMTP id
	64-v6mr1419277wrs.257.1531486434624; 
	Fri, 13 Jul 2018 05:53:54 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	y129-v6sm7356719wmy.4.2018.07.13.05.53.53
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 13 Jul 2018 05:53:53 -0700 (PDT)
Date: Fri, 13 Jul 2018 13:53:52 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Alexander Graf <agraf@suse.de>
Subject: Re: [RFC PATCH] i386: don't include lib/i386/reset.c in EFI builds
Message-ID: <20180713125352.d7yyhgjuws5mgsok@bivouac.eciton.net>
References: <20180709184906.27831-1-leif.lindholm@linaro.org>
	<20180711110312.GG26572@olila.local.net-space.pl>
	<20180711115300.5qlc4ufyeskyj272@bivouac.eciton.net>
	<20180712114436.GU26572@olila.local.net-space.pl>
	<20180712115249.4pm6m2orcyv4htcg@bivouac.eciton.net>
	<20180713112708.GY26572@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180713112708.GY26572@olila.local.net-space.pl>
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
X-List-Received-Date: Fri, 13 Jul 2018 12:53:58 -0000

On Fri, Jul 13, 2018 at 01:27:08PM +0200, Daniel Kiper wrote:
> > > > (i386_)ieee1275 implements its own grub_reboot(), so that should be
> > > > fine. (This does mean that i386_ieee1275 may currently be unable to
> > > > load the reboot module on master.)
> > >
> > > Hmmm... So, it looks that your solution is safer. Then
> > >
> > > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> > >
> > > If there are no objections I will apply this in a week or so.
> >
> > In that case, I think it may be worth extending the test to
> >
> > #if !defined (GRUB_MACHINE_EFI) && !defined (GRUB_MACHINE_IEEE1275)
> >
> > I had not noticed that bit when I sent the original patch.
> >
> > But this is theorising based on looking at source code without
> > testing.
> 
> Do you think about lib/ieee1275/reboot.c? It is used on PowerPC and SPARC only.
> So, It seems to me that we do not need "!defined (GRUB_MACHINE_IEEE1275)" here.

Oh, right.

Then I think we still have a problem with I386_IEEE1275, but am less
sure how to deal with it.

/
    Leif


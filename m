Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gk94w-0004JZ-6R
	for mharc-grub-devel@gnu.org; Thu, 17 Jan 2019 09:55:34 -0500
Received: from eggs.gnu.org ([209.51.188.92]:56105)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gk94r-000463-4V
	for grub-devel@gnu.org; Thu, 17 Jan 2019 09:55:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gk90B-0001Q0-BC
	for grub-devel@gnu.org; Thu, 17 Jan 2019 09:50:40 -0500
Received: from mail-wm1-x343.google.com ([2a00:1450:4864:20::343]:35780)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gk90B-000889-1o
	for grub-devel@gnu.org; Thu, 17 Jan 2019 09:50:39 -0500
Received: by mail-wm1-x343.google.com with SMTP id t200so1375528wmt.0
	for <grub-devel@gnu.org>; Thu, 17 Jan 2019 06:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=WZna3dixkl7WBY/yB+yUhzC3F1uCYOllGemlHhaj7n4=;
	b=ITeh+vB3eEK37ldxNOh1fBD82xFpmq6fs13DLk3ObRXaZADfWOVgT7ACybxSmcE9dL
	9YRuF06nvxEWAV28fy+pSzx01gmSiUIYjUZxzYTA6vZuoaN7acfBTE/MGO8lllQEMXt5
	aZhcMKFS8zjKB48IyYEh/4bYwmMP1Kgj/aRXE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=WZna3dixkl7WBY/yB+yUhzC3F1uCYOllGemlHhaj7n4=;
	b=YMxZwdRN/s78/dHWgDiA0TrAGffsYo3Ecn7QC5r4ICbqrL6K3hzBfrXfQdGYdJJidx
	p3Qf0iu3yTkGBuZGIH7a8KGGJDywnbg1DBVwuDYUkSmx2Ne409XjaV9OgtTcksKGpd7t
	mIxe2VEF017n5dFp1EzqQA1xGhL99BWJM1QEKW9IrNokVzApGC0AR7B4OFZJSo0xYmvn
	2XiVeJOD6xiJggW6E7opQpDvBekbtVBM3Xl+F4obeMUWdICIYSXSfN3LMvibV/ZB7ZWg
	XyD8/vccpF7bMRto70JbLqPxZDdTOVsb/fnHkgxtJydG8xFed9FkEkMCiaPS2Bn1ty6n
	qfrg==
X-Gm-Message-State: AJcUukc1YGLG874SLElzNlOswiXxYnSpghFeOMERghLfCMjS6b7+JLkW
	DBpp0/8etCDo++Qeh4mfX1NRxQ==
X-Google-Smtp-Source: ALg8bN6L9lQa3apznienyZJJlcuckxNkfjTzGYGO2Tsrl0YUikIALvIbMAQqkoNMeIlkDF0dzLurzg==
X-Received: by 2002:a1c:e242:: with SMTP id z63mr11753928wmg.2.1547736622913; 
	Thu, 17 Jan 2019 06:50:22 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	s1sm118126341wro.9.2019.01.17.06.50.21
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Thu, 17 Jan 2019 06:50:22 -0800 (PST)
Date: Thu, 17 Jan 2019 14:50:19 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Alexander Graf <agraf@suse.de>, grub-devel@gnu.org, rickchen36@gmail.com,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	Andreas Schwab <schwab@suse.de>,
	greentime <greentime@andestech.com>, atish.patra@wdc.com,
	Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>, Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v4 06/10] RISC-V: Add Linux load logic
Message-ID: <20190117145019.inksqhyt4jhbavxi@bivouac.eciton.net>
References: <20181125233815.56392-1-agraf@suse.de>
	<20181125233815.56392-7-agraf@suse.de>
	<20190117122429.ri2k6x7ydd6o3kp4@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190117122429.ri2k6x7ydd6o3kp4@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::343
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
X-List-Received-Date: Thu, 17 Jan 2019 14:55:30 -0000

On Thu, Jan 17, 2019 at 01:24:29PM +0100, Daniel Kiper wrote:
> > +static grub_err_t
> > +finalize_params_linux (void)
> > +{
> > +  int node, retval;
> > +
> 
> Please drop this empty line.
> 
> > +  void *fdt;
> > +
> > +  fdt = grub_fdt_load (0x400);
> 
> Why this number? Please define constant or add a comment here.
> Whichever is better. And I can see the same value in ARM64. So,
> maybe it is worth using the same constant here and there. Anyway,
> please fix it somehow.

So, this one is my fault.
It effectively comes down to "the space made available for the chosen
node" - meaning space for the initrd start/end address nodes (and
their associated strings), and now the address-cells node as well.
So we need "some extra space".
(The parameter is the "extra space" that will be dynamically added to
the DT - the static struct is separately accounted for if we're
creating an empty one.)

Since at the point this memory gets allocated we're already very close
to jumping into the kernel, it didn't feel worth trying to calculate
the exact number of bytes needed.

I agree it's ugly. Would you be OK with a centralised
GRUB_EFI_LINUX_FDT_EXTRA_SPACE #define?

/
    Leif


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gyclo-0001er-Fh
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2019 08:27:40 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42570)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gyclm-0001ck-MY
	for grub-devel@gnu.org; Tue, 26 Feb 2019 08:27:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gyclk-0003Nb-GS
	for grub-devel@gnu.org; Tue, 26 Feb 2019 08:27:38 -0500
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444]:44781)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gyclj-0003JH-Mj
	for grub-devel@gnu.org; Tue, 26 Feb 2019 08:27:36 -0500
Received: by mail-wr1-x444.google.com with SMTP id w2so13926691wrt.11
	for <grub-devel@gnu.org>; Tue, 26 Feb 2019 05:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=sHpc9eeQ7Q6Szh6Lvoyu39IhmCC4EvrOQJ8FaDIA9+Q=;
	b=Q8TqyTPgeA8knKxNbABHAshbzbmu75YjRoQW+XzqUcONPB/6VvTLIRPp0bJlsoSr+X
	KwTAxQC4tTuqBrp1L9oMMbriHjk8njlQrsXL4BFvpKf4i+U8jZ25fvG6igmz7JisbYDq
	DPZRDXOdFTgwvwmth9IPX0Gf2eglqVnovo1pFQg5yEjD36qt51Igno+u7qdOswC03gew
	+E2qpwSfYbbdlNNiy/M8BfoJecXyaYNA20ReoCBO0muPFGKuGvScCL07bQXItjLamcVX
	iXtNdWXKf1t2/ktSJ82cnJVVDtmSox5VTnFQ7b376IRa+Am2jwlbiNajueH++8HO82e5
	Hv7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=sHpc9eeQ7Q6Szh6Lvoyu39IhmCC4EvrOQJ8FaDIA9+Q=;
	b=RUiX0jvFMaxtXqZCSvxeh8lL3nNnhJE5TESZzJPXIgycXk13XAdZoaVrWChF7hz+U0
	Enzk8sDBz1BeWCVk6JA8y6VjsxUuiVI4Qq/oNKwmSnWQGilcA0JQP2xWDLCfYe38OXQ6
	d4hpw3O1WRyM4yB3QMFyeybPngbj0exTetfCJoHgt8YCVNbTix45Ov4ZfHzYtJ1YlXu8
	0NQrhQRn+NHvkMo+XQZDZVP7jD4a8YHJdKJgx10bs2t8lkxz+IPT7nMA16mopjadN08F
	fKH1TpbWSGXyVwblurloI1dJJrPBZ7qRMPOwjX9eG8pWRrqf2nGUwMB0xEmGQBLC0O+Q
	fWjg==
X-Gm-Message-State: AHQUAuadw7C8/ZtPxg+56US6eZ2YdZVMNwD0p3MPbYEXubLO4ccAigPi
	qpYIKJ5zVCnMlihv7xk35MwPdw==
X-Google-Smtp-Source: AHgI3IbCyMosnVa+/IhugNjSCw9SzZYu93JkQ9fwiE6BZYn1iQcqydM5BG31cT6EyLklFlskeYKKNA==
X-Received: by 2002:a5d:6542:: with SMTP id z2mr16456922wrv.237.1551187644228; 
	Tue, 26 Feb 2019 05:27:24 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	v18sm17782158wrr.90.2019.02.26.05.27.23
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 26 Feb 2019 05:27:23 -0800 (PST)
Date: Tue, 26 Feb 2019 13:27:21 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Steve McIntyre <93sam@debian.org>, grub-devel@gnu.org
Subject: Re: [PATCH] grub-install: check for arm-efi as a default target
Message-ID: <20190226132721.cgmluvr2mddyhday@bivouac.eciton.net>
References: <20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
	<20190221144611.27440-1-93sam@debian.org>
	<20190221150426.kyjti5rezgvty56o@bivouac.eciton.net>
	<20190221153132.ofb47rq3gjfpuxpo@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190221153132.ofb47rq3gjfpuxpo@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::444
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
X-List-Received-Date: Tue, 26 Feb 2019 13:27:39 -0000


On Thu, Feb 21, 2019 at 04:31:32PM +0100, Daniel Kiper wrote:
> On Thu, Feb 21, 2019 at 03:04:26PM +0000, Leif Lindholm wrote:
> > On Thu, Feb 21, 2019 at 02:46:11PM +0000, Steve McIntyre wrote:
> > > Much like on x86, we can work out if the system is running on top of
> > > EFI firmware. If so, return "arm-efi". If not, fall back to
> > > "arm-uboot" as previously.
> > >
> > > Split out the code to (maybe) load the efivar module and check for
> > > /sys/firmware/efi into a common helper routine is_efi_system()
> > >
> > > Signed-off-by: Steve McIntyre <93sam@debian.org>
> >
> > LGTM:
> > Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> If there are no objections I will push this patch next week.

Eep.

As pointed out by Colin on IRC - it appears you have pushed Steves
original submission rather than the revised one which I gave my R-b
for.

Could you address?

Regards,

Leif


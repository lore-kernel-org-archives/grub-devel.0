Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVZr3-0001Xd-Qz
	for mharc-grub-devel@gnu.org; Tue, 28 May 2019 07:01:17 -0400
Received: from eggs.gnu.org ([209.51.188.92]:35514)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hVZr0-0001XG-R1
	for grub-devel@gnu.org; Tue, 28 May 2019 07:01:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hVZqt-0002Fw-K7
	for grub-devel@gnu.org; Tue, 28 May 2019 07:01:12 -0400
Received: from mail-wr1-x441.google.com ([2a00:1450:4864:20::441]:38705)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hVZqt-0002FC-Bw
	for grub-devel@gnu.org; Tue, 28 May 2019 07:01:07 -0400
Received: by mail-wr1-x441.google.com with SMTP id d18so19719565wrs.5
	for <grub-devel@gnu.org>; Tue, 28 May 2019 04:01:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=Wui/nOS6cf+lLXqk+Xp6xJe8BJEM/vvt3ji/CEnpV+g=;
	b=Io/pAsoG6Z38Dzj/NyXfADEfi9iougvUuuJIR7sdHlhxGWgqORTNqpips8bAeyLUz4
	wBVDN963k89Qg0CUXG+f7nJaAXz3xgTAeDTW24t6lCQs/Mdc9954WBGAOnlQDajXngP8
	WU1y5B07HwCfURkCmVE8rLz6ykUM9lvl4uWFz8/WOy0yyWiXTts4succaiNnUoDj0sMA
	F3oZQjt7o3ovdt1T2K70iJ6T2Pt9si4CMvYOvkzNfm95k89NO//v4Sc00ss8qHaIpA4m
	rMmBlvvejxUdjlGjWEnhTxE7DYE0L1HrV/nfbPfQgirqtdBDcWeNNUgT8kq48qZ5eKWD
	05eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=Wui/nOS6cf+lLXqk+Xp6xJe8BJEM/vvt3ji/CEnpV+g=;
	b=KV+7iSc8hTXARFbHY8O693Q6AUdDPbswaEthn2Yf2INQ2SqXYATEJ0n+40e4X7kF64
	9wH1C/qTPmBLPPILk/B9ScYeqMzQPPRBhtQjqEzCC9lGXiJS2BgbfaoUSeTYZTekV/LD
	m4oD3ijuOysUrlJoydLIKkKw5jTN6gNogAKr7f+kiX1tfJFSE0Zp1JmKaIiz8MFVnJP1
	kiQ8d+3ZHW4i76FV2ilxG0Mnx/ru2K02bqsyHcXYgfsZPzEIgNRBu3lbOsKBi5p/AVuv
	Uxy0oYLpeQTBQjIhvTpFkGP59o6plkgvHGCb0qamM3wqVEpqq611Yx+9/9yb9AKNuz3t
	K69w==
X-Gm-Message-State: APjAAAXL9341l0OjICJ6kfRAEQZmiqEBjHqi4rWgArLX1DNlbWxVav4C
	cWWRzB8SSQR/jTl0OytlsV9MOQ==
X-Google-Smtp-Source: APXvYqw5Ssyp/GJmQBjcD/i58DKt5dmlHYqQzD10g7RZX0B0YNXN30FDWs5Fw6mEbrKHxENhWgYYyA==
X-Received: by 2002:adf:d4c2:: with SMTP id w2mr15172821wrk.167.1559041265456; 
	Tue, 28 May 2019 04:01:05 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	i185sm2159849wmg.32.2019.05.28.04.01.04
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 28 May 2019 04:01:04 -0700 (PDT)
Date: Tue, 28 May 2019 12:01:02 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Dimitri John Ledkov <xnox@ubuntu.com>, grub-devel@gnu.org, agraf@csgraf.de
Subject: Re: [PATCH] 10_linux: Add devicetree command, if a dtb is present.
Message-ID: <20190528110102.jmllsinsvcj46wk5@bivouac.eciton.net>
References: <20190523213113.1457-1-xnox@ubuntu.com>
	<20190528092708.p5bvug222mppi56w@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190528092708.p5bvug222mppi56w@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::441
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
X-List-Received-Date: Tue, 28 May 2019 11:01:16 -0000

On Tue, May 28, 2019 at 11:27:08AM +0200, Daniel Kiper wrote:
> On Thu, May 23, 2019 at 10:31:13PM +0100, Dimitri John Ledkov wrote:
> > Specifically support dtb paths as created by flash-kernel package on
> > Debian/Ubuntu systems, and a generic one. Possibly this needs to be
> > extended to support other devicetree blob paths as installed on other
> > distributions (similar to how multiple initrd paths are
> > supported).
> >
> > This is particularly useful during new platforms bring up, which may
> > not yet be fully supported by Linux kernel. Currently I have tested
> > this patch, on top of Debian grub2 packaging/distro-patches to
> > successfully boot Asus Novago TP3700QL. Similarly other laptops would
> > find this useful, like Lenovo Mixx 630, Lenovo Yoga C630, and HP Envy
> > X2.
> >
> > Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>
> 
> LGTM but I would like to hear Leif and/or Alex (CC-ed) opinion here.

This is not my preferred solution to this problem (Dimitri, I'll ping
you offline regarding this).

Also it is fundamentally incompatible with UEFI Secure Boot (see
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=927888).

We should probably look into disabling the devicetree command by
default for the UEFI port. I'll revisit that point post release.

Regards,

Leif

> And this is not a release material.
> 
> Daniel
> 
> > ---
> >  util/grub.d/10_linux.in | 15 +++++++++++++++
> >  1 file changed, 15 insertions(+)
> >
> > diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> > index 4532266be..bb6c8912f 100644
> > --- a/util/grub.d/10_linux.in
> > +++ b/util/grub.d/10_linux.in
> > @@ -153,6 +153,13 @@ EOF
> >      sed "s/^/$submenu_indentation/" << EOF
> >  	echo	'$(echo "$message" | grub_quote)'
> >  	initrd	$(echo $initrd_path)
> > +EOF
> > +  fi
> > +  if test -n "${dtb}" ; then
> > +    message="$(gettext_printf "Loading device tree blob...")"
> > +    sed "s/^/$submenu_indentation/" << EOF
> > +	echo	'$(echo "$message" | grub_quote)'
> > +	devicetree  ${rel_dirname}/${dtb}
> >  EOF
> >    fi
> >    sed "s/^/$submenu_indentation/" << EOF
> > @@ -236,6 +243,14 @@ while [ "x$list" != "x" ] ; do
> >      gettext_printf "Found initrd image: %s\n" "$(echo $initrd_display)" >&2
> >    fi
> >
> > +  dtb=
> > +  for i in "dtb-${version}" "dtb-${alt_version}" "dtb"; do
> > +    if test -e "${dirname}/${i}" ; then
> > +      dtb="$i"
> > +      break
> > +    fi
> > +  done
> > +
> >    config=
> >    for i in "${dirname}/config-${version}" "${dirname}/config-${alt_version}" "/etc/kernels/kernel-config-${version}" ; do
> >      if test -e "${i}" ; then
> > --
> > 2.20.1


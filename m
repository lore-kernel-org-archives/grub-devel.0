Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1db9jN-0006AE-LO
	for mharc-grub-devel@gnu.org; Fri, 28 Jul 2017 14:11:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43028)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1db9jL-00068p-Jg
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:11:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1db9jK-00013T-QW
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:11:19 -0400
Received: from mail-wm0-x22a.google.com ([2a00:1450:400c:c09::22a]:36390)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1db9jK-00013A-K8
	for grub-devel@gnu.org; Fri, 28 Jul 2017 14:11:18 -0400
Received: by mail-wm0-x22a.google.com with SMTP id t201so132171900wmt.1
	for <grub-devel@gnu.org>; Fri, 28 Jul 2017 11:11:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=lSSrxo5baxDK78lxDe114mOem+3dLsd2Po/UanXUUV4=;
	b=SdjxQg8GiXkxxJlp81T3xzlLs+P70AxuU8OC1k9dVIaJZuilHr0O5QrN0vxj0nuD0p
	4yI2CgdKz4kNFWwhxqQXkQgC8QfM6r1T/jrWp7vCNgbuCYgln42KGmcPUPSB6z5aaJUN
	sL2B8I+Y5+XMJrsVCnO+SeLeJVWcV7YahoP8M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=lSSrxo5baxDK78lxDe114mOem+3dLsd2Po/UanXUUV4=;
	b=T+BpARypDpi2AdxX+DXqOieQicbFkaf34tVVtwqJJG87na+dUN5Vi7FndmI93urPod
	Px3rmf57hSgBGGPfmkfEaJJXFnzsI2hpskLmMMOURzlO3K6/U1bB1FwizOFVegBwcyFB
	zPptFWUFmQ0DY6Y4UImEVPxlIXQVhYu9b9nPq/gjDCHuODmJPwVdw1BYdaoBqs/1k4QD
	/Yb4ToI9Q9XyIwFvWl72rAIyqRG6HklSy7vU9LRW5kDrxFC3s23bS3nPVSTLEySq5ffk
	oC3Ys3MS5VHURzu6l2WDpu/cXoiJU8hKoiWuP/WkWOFowM7Y5RboZAd6T/2undDkkKkT
	FI5w==
X-Gm-Message-State: AIVw113UDEL5XWARkvZk5yZK4h3ZnUNbc8ZmTjWbXUaR8R07GiJ0DZgq
	OlmAw+SAB1GdYjya
X-Received: by 10.28.71.91 with SMTP id u88mr6349431wma.44.1501265477539;
	Fri, 28 Jul 2017 11:11:17 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	k30sm11686922wrk.45.2017.07.28.11.11.15
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 28 Jul 2017 11:11:15 -0700 (PDT)
Date: Fri, 28 Jul 2017 19:11:13 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, ard.biesheuvel@linaro.org, lersek@redhat.com,
	agraf@suse.de, kraxel@redhat.com
Subject: Re: [PATCH 4/7] arm64: make efi linux loader more generic
Message-ID: <20170728181113.GV1501@bivouac.eciton.net>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-5-leif.lindholm@linaro.org>
	<20170727145722.GF25491@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170727145722.GF25491@router-fw-old.local.net-space.pl>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22a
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
X-List-Received-Date: Fri, 28 Jul 2017 18:11:20 -0000

On Thu, Jul 27, 2017 at 04:57:22PM +0200, Daniel Kiper wrote:
> On Mon, Jun 12, 2017 at 03:53:38PM +0100, Leif Lindholm wrote:
> > In order to enable reuse of the arm64 efi linux loader for arm,
> > change a few function names and macros. Add a global definition
> > of GRUB_PE32_MAGIC in grub/efi/pe32.h.
> >
> > Make the arm64 efi loader (and fdt helpers) 32/64-bit safe.
> >
> > Also update the arm64 xen loader, since it depends on some of the
> > functions in the linux loader.
> 
> Please, please, please one logical change in the patch. Otherwise
> this does not parse.

Will do.
Wasn't sure a bunch of tiny patches would be appreciated.

/
    Leif



Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eCQeJ-0002MB-OL
	for mharc-grub-devel@gnu.org; Wed, 08 Nov 2017 08:44:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34558)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1eCQeH-0002Kt-E7
	for grub-devel@gnu.org; Wed, 08 Nov 2017 08:44:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1eCQeG-0006DW-Lv
	for grub-devel@gnu.org; Wed, 08 Nov 2017 08:44:09 -0500
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:46427)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1eCQeG-0006CO-DS
	for grub-devel@gnu.org; Wed, 08 Nov 2017 08:44:08 -0500
Received: by mail-wm0-x243.google.com with SMTP id r68so10573028wmr.1
	for <grub-devel@gnu.org>; Wed, 08 Nov 2017 05:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=yTUXpSp85/JtC0vHvPYZlMenWXZWyXSDyRFf1d2dgiM=;
	b=XQkj6ypGKcs2w++vVlEXQytmPwcUIInJpjS1Md43nM5ErQp3U1UTDPWBUjjcSFrhhr
	+rP5YrJ3cqVz46riK7cTbFNuczYI1E+rYEtqYR7cRjETCEgxz7mh3bm44cgSTBQPwSDK
	U+dQuhY5h2icU3NpBZR1w/Ci70n10Ou71I+RY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=yTUXpSp85/JtC0vHvPYZlMenWXZWyXSDyRFf1d2dgiM=;
	b=jjqr35KZZAd2keTnjUAOcAkXfatkYAWcHm8NmKmobAXlXSuloePDylrK5L5jn205IP
	Z2W1xwcei9bL/poEbNRZrxJbc8lrn0lyzGWkIXria7zeH1f6VDJxaCJUDtghV9lUS8MZ
	N9FCiMf9rq17/ih4DpezrA59bzSZ9wWpeXFZ5BGy2XdKsQtY4vQEOWZb3ofQdvtAydMl
	1xTs65SOB+jJKjB/+gen5280IUyrfa7s5LfPxhXThgHByZgy/RmYJpQTwqVDdfKTwQSz
	37jriFqYxhglVi9ZS0BpZ8f0IXaBMJDFKIggDkXSQYKE46lglXSecuDxZQ4xRk44QgVr
	v1Cg==
X-Gm-Message-State: AJaThX6mKAICfMG3oyCsY25ho+GEXkJmciJI58HZKJhvm4CnyZ3sgMnp
	kmekvZXegX5fwsELqV2qNh7CXw==
X-Google-Smtp-Source: ABhQp+SI8NfYR1BILV9o52OscYtGNAVjgv7rGfAKVVwc70xRtlt8kgLhSdPN7Cl2XUwDPi6bWTHmNg==
X-Received: by 10.28.220.132 with SMTP id t126mr506532wmg.51.1510148646851;
	Wed, 08 Nov 2017 05:44:06 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id 71sm6798576wmg.0.2017.11.08.05.44.05
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 08 Nov 2017 05:44:05 -0800 (PST)
Date: Wed, 8 Nov 2017 13:44:04 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Haojian Zhuang <haojian.zhuang@linaro.org>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	Fathi Boudra <fathi.boudra@linaro.org>,
	"edk2-devel@lists.01.org" <edk2-devel@lists.01.org>,
	okuji@enbug.org, grub-devel@gnu.org
Subject: Re: GRUB issue on device priority
Message-ID: <20171108134404.upvajw33ykl4s7n3@bivouac.eciton.net>
References: <5efb001e-f292-9f22-edae-a617147749c6@linaro.org>
	<CAEaD8JPD1qPot_GMzJ02-=8WyTiwfnEmhmHmEq+Y=wKDB95DDQ@mail.gmail.com>
	<3239f02f-73ce-0bd3-681b-494d378d3ebd@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3239f02f-73ce-0bd3-681b-494d378d3ebd@linaro.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::243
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
X-List-Received-Date: Wed, 08 Nov 2017 13:44:10 -0000

On Wed, Nov 08, 2017 at 01:46:13PM +0800, Haojian Zhuang wrote:
> On 2017/11/7 23:14, Vladimir 'phcoder' Serbinenko wrote:
> > On Tue, Nov 7, 2017, 15:23 Haojian Zhuang <haojian.zhuang@linaro.org
> > <mailto:haojian.zhuang@linaro.org>> wrote:
> > 
> >     Hi all,
> > 
> >     It seems there's a device priority issue in GRUB.
> > 
> > Please use mailing list for grub, not just messaging random people some
> > of whom have left project 10 years ago.
> 
> Sure. Just find the mailing account. Loop grub-devel@gnu.org.

I don't think we need to loop in grub-devel:
If you tell grub to boot from the first block device it encounters, it
will boot from the first block device it encounters. That is as
expected. I will delete grub-devel and Vladimir from the recipient
list beyond this email and then respond to your original email on
edk2-devel.

/
    Leif


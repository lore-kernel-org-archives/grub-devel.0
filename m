Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ve3nq-00072S-J3
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2013 09:09:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40256)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Ve3ni-0006vV-OW
	for grub-devel@gnu.org; Wed, 06 Nov 2013 09:09:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Ve3nc-0007Ei-PG
	for grub-devel@gnu.org; Wed, 06 Nov 2013 09:09:42 -0500
Received: from mail-wi0-f176.google.com ([209.85.212.176]:35201)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Ve3nc-0007CM-Hw
	for grub-devel@gnu.org; Wed, 06 Nov 2013 09:09:36 -0500
Received: by mail-wi0-f176.google.com with SMTP id ex4so3788442wid.3
	for <grub-devel@gnu.org>; Wed, 06 Nov 2013 06:09:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=kAaBCTrk8CRjeT0JqQGZEx8SDk5ZyqdqBIJTCJBCHUQ=;
	b=jnKNTS89b+Aw5r5wx0KYISbub1kg2AzMreVt86+XNRRPSoHmdAZ5IQBh6jLJynRRal
	+RqTS2pafrmRgbTC5r2d4fAkczTtRp4diRqUWZtrN89EdABVzrt7y91++p3yDA1yKK1Y
	pJt5zLYh2xb8Cc0uw8EvAEN33Vk6IGKDnUF3g9/gHYb6/HVfHNP9ica1YTdEj+mhmBjx
	fHPGm7tJpc+evKZ1HavCTy4o+wA7K/W++eRTgiQkr3jRVPaz1ITG3cTPc1SG8t/fNMEb
	1bHQrmOVGsh6U+2/DcFmveP2TDukvVgjpUtXco3oG2gV1hRhNbSc4wVFB3vJXJ3PuonA
	7CKg==
X-Gm-Message-State: ALoCoQlYrbWKtdQ5+zvGKuFBG53EnDT5ePX3AhHKheCR5+klFvI5LHH1l3Bvd4weGRY4Vfg0gPoH
X-Received: by 10.180.184.14 with SMTP id eq14mr2653883wic.56.1383746975714;
	Wed, 06 Nov 2013 06:09:35 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id dj8sm24559904wid.2.2013.11.06.06.09.34
	for <multiple recipients>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 06 Nov 2013 06:09:35 -0800 (PST)
Date: Wed, 6 Nov 2013 15:09:46 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [Xen-devel] pvgrub2 for ARM
Message-ID: <20131106140946.GO1557@rocoto.smurfnet.nu>
References: <527A3D68.30908@gmail.com>
	<1383744355.26213.125.camel@kazak.uk.xensource.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1383744355.26213.125.camel@kazak.uk.xensource.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.176
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, "xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Wed, 06 Nov 2013 14:09:48 -0000

On Wed, Nov 06, 2013 at 01:25:55PM +0000, Ian Campbell wrote:
> > What's with 64-bit ARM?
> 
> TBH I thought the GRuB On ARM stuff was mainly targeting 64-bit (at
> least within Linaro). Do you have native grub on 32-bit ARM already
> then?

Linaro Enterprise Group (where I am) is now almost exclusively focusing
on 64-bit, but that only became the case after Connect in Dublin (July).

U-Boot on aarch32 was the first port, since that is what the first
available hardware was using. Then came UEFI on aarch64.

> As far as 64-bit hardware goes you will have a struggle finding any at
> all right now, nevermind for under $100.
> 
> We should at some point be able to support the freely (as in beer)
> available Foundation model, but we don't right now.

There are instructions for how to build and run Tianocore edk2 (UEFI)
on it:
http://sourceforge.net/apps/mediawiki/tianocore/index.php?title=ArmPlatformPkg/AArch64

/
    Leif


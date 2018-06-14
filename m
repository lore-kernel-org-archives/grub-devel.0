Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTUKM-0004g9-1O
	for mharc-grub-devel@gnu.org; Thu, 14 Jun 2018 11:38:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50479)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fTUKJ-0004fe-Cj
	for grub-devel@gnu.org; Thu, 14 Jun 2018 11:38:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fTUKF-0000La-K3
	for grub-devel@gnu.org; Thu, 14 Jun 2018 11:38:19 -0400
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:55521)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fTUKF-0000Kb-CG
	for grub-devel@gnu.org; Thu, 14 Jun 2018 11:38:15 -0400
Received: by mail-wm0-x241.google.com with SMTP id v16-v6so11321386wmh.5
	for <grub-devel@gnu.org>; Thu, 14 Jun 2018 08:38:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=j6DgPvLWBugL79pI1I5xwwjj/y9PwnC+AwFq1lpjQdI=;
	b=XBfwimbh9L6BTuliXnEF7gyo4qK+66bNjALOnJmqQzfAvA0w25EorPJ6lCYMNT5tDT
	8tnOguIe3JI8I1q5cMI07Z6+75ph3ZLt+jlY4QK1uKTr9/aKHQMGtuRODPT7fhOSgmbt
	wX2VKgoq01Y27G3AisXDLTP9i6BKCW3UlQsFo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=j6DgPvLWBugL79pI1I5xwwjj/y9PwnC+AwFq1lpjQdI=;
	b=KkSL1boGSty2kInevJ+H/UzNGz7cyVQb1+4DwCvI49TMpkCD7L9nHPOYjrwic8GFte
	4Y5Ph2vqTzE+ZtutrRF/w4SmodTwuu4ilMOWZMemjYgSbiRErRM0v0vuCrDKBwpqhJx+
	sjALsQzAK7ZGLclU109Xn18cytQ/DpO+eRit96z8gQyHfS3gmO90s0I2ChVqDtnnMAfn
	vFbsY1SfkIh0IUFsP90k+OZcdOtI/njMiPfstLHCGv8KZb+DDVJ/7a0sRabP2gpBYUZU
	gLGmCHNO5Tq2OJqvePHESYSTI8StOkUpu+tfAft4VCBTT0rLIDOffcQDxsDu8YP8OMfz
	B6wQ==
X-Gm-Message-State: APt69E3DeR+kr5Q/ArQPUQHmfYhQUioe91aIfDp4w9VVFcgq5r+3J4Tw
	a/fmG+fRMKPZ8AFcxnxtLC4tUg==
X-Google-Smtp-Source: ADUXVKJt7LMvjbvZeBBpuNwYIEuo9ZOOAuB8i94PyMed91GlL6y88MFvjfstH2QF5cXp2botXmqUuw==
X-Received: by 2002:a1c:8ec1:: with SMTP id
	q184-v6mr2433878wmd.104.1528990684265; 
	Thu, 14 Jun 2018 08:38:04 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	n7-v6sm5126900wri.27.2018.06.14.08.37.44
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Thu, 14 Jun 2018 08:37:53 -0700 (PDT)
Date: Thu, 14 Jun 2018 16:37:34 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: daniel.kiper@oracle.com, grub-devel@gnu.org
Subject: Re: [PATCH 0/2] efi/fdt: set #address-cells/#size-cells on empty tree
Message-ID: <20180614153734.nee62hy6yrnflfib@bivouac.eciton.net>
References: <20180611162459.9178-1-leif.lindholm@linaro.org>
	<20180614133813.GJ6436@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180614133813.GJ6436@router-fw-old.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::241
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
X-List-Received-Date: Thu, 14 Jun 2018 15:38:20 -0000

On Thu, Jun 14, 2018 at 03:38:13PM +0200, Daniel Kiper wrote:
> On Mon, Jun 11, 2018 at 05:24:57PM +0100, Leif Lindholm wrote:
> > Set #address-cells and #size-cells properties (to 2) for ARM*/UEFI
> > systems when creating an empty DT at boot time. This resolves an issue
> > seen in the wild with kexec on certain 64-bit ARM systems.
> >
> > First part is moving out the prop_entry_size macro from lib/fdt.c
> > and make it available in <grub/fdt.h> (with the required name
> > change).
> >
> > Second part is adding the two properties to the empty tree.
> 
> In general LGTM. Though I would prefer "?" instead of "if" in patch #2.
> Or at least drop curly braces. Anyway, if you are OK with proposed
> changes I can incorporate them before push.

I thought the added additional bits made the ternary a bit painful,
but I'd be happy for you to get rid of the braces (TianoCore coding
style is making me use those more heavily :)

/
    Leif



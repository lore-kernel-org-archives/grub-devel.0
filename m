Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dmlpB-0000n3-Dx
	for mharc-grub-devel@gnu.org; Tue, 29 Aug 2017 15:05:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56808)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dmlp5-0000hw-EM
	for grub-devel@gnu.org; Tue, 29 Aug 2017 15:05:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dmlp1-0007rP-Jz
	for grub-devel@gnu.org; Tue, 29 Aug 2017 15:05:15 -0400
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:36695)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dmlp1-0007r8-CH
	for grub-devel@gnu.org; Tue, 29 Aug 2017 15:05:11 -0400
Received: by mail-wm0-x232.google.com with SMTP id u126so2084793wmg.1
	for <grub-devel@gnu.org>; Tue, 29 Aug 2017 12:05:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=26hRC6jj9aQ/GmvJ3sXhyLXtvg2G6fTPWEezPj5yRQI=;
	b=do3je6GsbItWEJEZ+Q4WWvmgc2Wt0JNdgn/J5kqOGyKQly103EwyOKwLvr1PPu2HTG
	LRGL4SwJID+gLRBhrU3WSYYDfiYhcj8k67f9mWimEs2cyYfupteCDzsxyD1sThnXtj9S
	SwPxQekh7mZuJcOpFJgeTyiGN8BhDMjovIyV4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=26hRC6jj9aQ/GmvJ3sXhyLXtvg2G6fTPWEezPj5yRQI=;
	b=sOaTO9UBn66/G3ZceF30fU79LZ8gdFrtrORnAsAPwCz1kq2JmGR6YExeNjGcbIe/Vf
	u6beCtEMzX3p0P9kX/YChxqxoH+iXobKoKiAGeF3vYGfDpKHNTAq0eMHLKnsaOeLn4Xk
	gyiVQFdVQi7H8bKpOPrORlq5aWXUSHtsKKZ76q7fBBO39og09jj42V7KKvbbTB/sJpTN
	uiUwI5yrMTDovt5VD2fmeirhyGVAYJQ+yu9dvdgnPLlhfZngzpToCKVX5vmpZhBeqPtD
	WnIdtgy3SnYRRaMhHemjrP/vdxlogbm4nMmrwHkLqwy++0JDprvNRZs+vKFmO9X2c2ft
	k3jQ==
X-Gm-Message-State: AHYfb5iOJhLL81XqgHH8G9+zQYAF2WSdqAfvotcetmbj+y4mnYas2khM
	Y/6kl/l8YXKYLmAV
X-Received: by 10.28.26.204 with SMTP id a195mr247908wma.176.1504033510193;
	Tue, 29 Aug 2017 12:05:10 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	z136sm180404wmc.36.2017.08.29.12.05.08
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 29 Aug 2017 12:05:09 -0700 (PDT)
Date: Tue, 29 Aug 2017 20:05:06 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@suse.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, phcoder@gmail.com,
	mchang@suse.com, Daniel Kiper <dkiper@net-space.pl>, elliott@hpe.com
Subject: Re: [PATCH v3 2/2] efi: Free malloc regions on exit
Message-ID: <20170829190506.j6rfyjwswcs7zt3k@bivouac.eciton.net>
References: <20170829160035.11987-1-agraf@suse.de>
	<20170829160035.11987-3-agraf@suse.de>
	<20170829182549.yc4wpdvbuvqzoayl@bivouac.eciton.net>
	<4856f3b7-0dff-de6a-2f0d-f156a19ba80e@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4856f3b7-0dff-de6a-2f0d-f156a19ba80e@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::232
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
X-List-Received-Date: Tue, 29 Aug 2017 19:05:19 -0000

On Tue, Aug 29, 2017 at 08:45:32PM +0200, Alexander Graf wrote:
> On 08/29/2017 08:25 PM, Leif Lindholm wrote:
> > On Tue, Aug 29, 2017 at 06:00:35PM +0200, Alexander Graf wrote:
> > > When we exit grub, we don't free all the memory that we allocated earlier
> > > for our heap region. This can cause problems with setups where you try
> > > to descend the boot order using "exit" entries, such as PXE -> HD boot
> > > scenarios.
> > > 
> > > Signed-off-by: Alexander Graf <agraf@suse.de>
> > Really happy to see this, but repeating a comment here from irc:
> > This deals with the biggest problem with returning to UEFI - GRUB
> > allocates 25% of available RAM, which before this patch we don't
> > release. However, various operations may allocate EFI memory directly,
> > and those allocations are not currently being tracked.
> > 
> > If further allocations could be tracked from
> > grub_efi_allocate_pages_real, these could be unwound in
> > _memory_fini(). Those can safely be allocated from the heap.
> 
> I'm using pool allocations now which *usually* go into a malloc like pool on
> the UEFI side anyway, hence I don't think we should complicate the logic
> even more and differentiate between heap and non-heap allocations. I'll just
> add all allocations from efi_allocate_pages_real() to the list and free them
> on exit - that should be safest.

Sure, the comment was intended to point out a relaxation of
requirements, not a restriction. I.e. unlike the entries for
tracking the allocations of the heap, later allocations _can_ be
stored on the heap.

/
    Leif


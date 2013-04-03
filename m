Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UNKwE-0007xm-1a
	for mharc-grub-devel@gnu.org; Wed, 03 Apr 2013 06:29:06 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39231)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNKw5-0007we-0x
	for grub-devel@gnu.org; Wed, 03 Apr 2013 06:29:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNKvz-0002bv-Cn
	for grub-devel@gnu.org; Wed, 03 Apr 2013 06:28:56 -0400
Received: from mail-wi0-x22b.google.com ([2a00:1450:400c:c05::22b]:48108)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNKvz-0002bn-6S
	for grub-devel@gnu.org; Wed, 03 Apr 2013 06:28:51 -0400
Received: by mail-wi0-f171.google.com with SMTP id hn17so3454306wib.4
	for <grub-devel@gnu.org>; Wed, 03 Apr 2013 03:28:50 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent
	:x-gm-message-state;
	bh=yw6lzJln3dnYVZNB4V/fl4ve0F1eknIJ4eDmgolCLrI=;
	b=Sj86EV+f+VNIeCP9HuYIs3Zhpj9L2iPPwpDppL9ndRS79MKDJHMugfDEyKyYZ8HzU8
	/ZyOuMnLFUr5LNWi6/TxDnAy5cldXA4eCvTRB1brlpyjOVtpGZnsR6iX/KlFXL2TJE4K
	D5pU50ehCXXhbMfepf5tWR3HoUpYoflws2xgc/b+1ltkuQZyrLml1khLMJ1XoQJ2EkDR
	xPAjLq06CM0SuGUZBpAL1ewmO+XDfBNGE+LC71AkwoKG7JqlCZkvJTe1W7yNjwTamgP8
	wV2yJq8qDGxBXELnnhjUWnyj2TfXa4o/mb2OyEiUylWYXz8bVwAMPf6ipW8tMJcKp85u
	gbYg==
X-Received: by 10.194.63.109 with SMTP id f13mr229698wjs.11.1364984930431;
	Wed, 03 Apr 2013 03:28:50 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id gl11sm23945949wic.8.2013.04.03.03.28.48
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Wed, 03 Apr 2013 03:28:49 -0700 (PDT)
Date: Wed, 3 Apr 2013 10:29:19 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 4/7] Support for ARM/U-Boot platforms
Message-ID: <20130403102919.GE23069@rocoto.smurfnet.nu>
References: <CAF7UmSwm_MMp7Kw4+ozEt4TNQRNTydBFoG_FSA2GuK5ZMSjF2A@mail.gmail.com>
	<5158EDA7.2040906@gmail.com> <51595908.8040604@gmail.com>
	<51596E66.5080202@gmail.com> <515999AE.8080708@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <515999AE.8080708@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQmUNL0OJr2nI9nCqvA76Y7F1Tj2+SSigo/JD4Bz+S3kSdWtB6WnSi01Kf33W84FwuZdvFcN
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22b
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
X-List-Received-Date: Wed, 03 Apr 2013 10:29:04 -0000

On Mon, Apr 01, 2013 at 04:29:02PM +0200, Francesco Lavra wrote:
> >> On 04/01/2013 04:15 AM, Vladimir '??-coder/phcoder' Serbinenko wrote:
> >>>> Which architecture is raspberry pie? I have one here and it would be
> >>>> good if I could use it for testing.
> >> It's ARMv6, so unfortunately it's not supported by this port, which
> >> works only on ARMv7.
> > 
> > Which parts prevent it from working on ARMv6?
> 
> I haven't studied ARMv6, but I can say that at least some assembly
> instructions used by the cache maintenance code in kern/arm/cache.S
> (such as DMB, DSB and ISB) have been introduced in ARMv7, as well as
> some coprocessor operations (specifically, I'm looking at those used in
> the clean_invalidate_dcache routine in the same file).

That pretty much sums it up.
Plus, with the ARM1176 not supporting Thumb-2 extensions of Thumb
instruction set, you would also need to ensure all of the ASM could
build as ARM, and that all relocations required for an ARM build were
implemented.

/
    Leif


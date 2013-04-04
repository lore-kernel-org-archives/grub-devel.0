Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UNjfu-0006Lt-Qx
	for mharc-grub-devel@gnu.org; Thu, 04 Apr 2013 08:53:54 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48682)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNjfp-0006Ib-Gw
	for grub-devel@gnu.org; Thu, 04 Apr 2013 08:53:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNjfm-0007YW-M3
	for grub-devel@gnu.org; Thu, 04 Apr 2013 08:53:49 -0400
Received: from mail-we0-x22b.google.com ([2a00:1450:400c:c03::22b]:45680)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNjfm-0007YH-FS
	for grub-devel@gnu.org; Thu, 04 Apr 2013 08:53:46 -0400
Received: by mail-we0-f171.google.com with SMTP id d46so1946729wer.2
	for <grub-devel@gnu.org>; Thu, 04 Apr 2013 05:53:45 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent:x-gm-message-state;
	bh=TG2KE6oX1o3bX5WRfcUdE/u2aJhJiSZRmJ+tg9fHi/Y=;
	b=hITrF9Ts6jx/dAVQ+lBw0utiumK+WD4BpqxkMqs723ebywAGTZE8eZSijLFWtNCSjK
	F+N2EA968A8pFYRBU3dbeYuaopnvrfve+4cbvty/fsBISY5TLCzq8Du955h3KahVO6vL
	ZrN5vYf1gwsyKd5ZHwm9RTwMYnaSmoJOnOgu9bicp3xVhyY+3pwCDYc3NQl1sWaZjQmG
	OnPoTDNrt4GRWFouY/tU3V2qQWZeskoCQ1CPGpkM8FannzVFCuKvyx4WKlsKVYLwne+w
	c8iOtApsS4XbHPFoiZ8wjTGULtLbAZO6AMkg+Yr0B3cCWfMuB+YEomfEBa+bEuiAfLdB
	an7w==
X-Received: by 10.180.185.176 with SMTP id fd16mr9108935wic.31.1365080025083; 
	Thu, 04 Apr 2013 05:53:45 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id bq19sm15914672wib.7.2013.04.04.05.53.43
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Thu, 04 Apr 2013 05:53:44 -0700 (PDT)
Date: Thu, 4 Apr 2013 12:54:14 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 7/7] Add support for ARM UEFI ("EFI") platforms
Message-ID: <20130404125414.GP23069@rocoto.smurfnet.nu>
References: <CAF7UmSwNhDDbgthWQJF-jVJhPp_Fjy8C7sD7UhFoih79PHjS6g@mail.gmail.com>
	<5159B4CB.2040300@gmail.com>
	<20130403180757.GO23069@rocoto.smurfnet.nu>
	<515C8AB7.7000602@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <515C8AB7.7000602@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQkMiY+OQ1cO8aPuDEiDudCiWPkJKeHxVnHVuU0okeYhUpddzYu+0QN/IXvCVnao4pw/r8EK
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22b
Cc: phcoder@gmail.com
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
X-List-Received-Date: Thu, 04 Apr 2013 12:53:53 -0000

On Wed, Apr 03, 2013 at 10:01:59PM +0200, Vladimir '??-coder/phcoder' Serbinenko wrote:
> > I don't see grub-mkimage currently being fully cross-platform anyway,
> > so I would (as mentioned in previous email) prefer to postpone any
> > such adjustments until the basic support is in. I have the patches
> > for it, if not entirely up to date.
> 
> grub-mkimage is fully cross-platform and is intended to be usable this
> way. If you see a problem, please tell.

Well, the straightforward relocations for EM_386 and EM_X86_64 look OK,
but much of the fiddly IA64 patching that goes on in grub-mkimagexx.c
(add_value_to_slot_* and make_trampoline) does not appear
endianess-safe to me.

Since I didn't want to have to duplicate my relocation handling
between kernel and grub-mkimage, I use kern/arm/dl.c for both.

In order to do that in an endianess-safe way, I need to be able to
export target platform information over there, as well as the
host_to_target/target_to_host macros. This would involve moving these
macros, as well as the struct image_target_desc definition, out of
grub-mkimage.c.

However, this would also make it possible to do the same for IA64,
and get rid of some code duplication between grub-mkimagexx.c and
kern/ia64/dl.c.

/
    Leif


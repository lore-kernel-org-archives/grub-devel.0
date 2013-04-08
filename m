Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPDFK-0006Qh-5T
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2013 10:40:34 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41054)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPDF9-0006M8-Ct
	for grub-devel@gnu.org; Mon, 08 Apr 2013 10:40:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPDF6-00079f-AW
	for grub-devel@gnu.org; Mon, 08 Apr 2013 10:40:23 -0400
Received: from mail-wi0-x236.google.com ([2a00:1450:400c:c05::236]:46991)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPDF6-00079W-18
	for grub-devel@gnu.org; Mon, 08 Apr 2013 10:40:20 -0400
Received: by mail-wi0-f182.google.com with SMTP id hi18so2634129wib.3
	for <grub-devel@gnu.org>; Mon, 08 Apr 2013 07:40:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent:x-gm-message-state;
	bh=h02xnzNyAikq1qK/r+pLy+SafWkODQK90+EDjymekoY=;
	b=Wm8UUkPN9dhhSgd6N64MhW4xDlZ++eXZFwvnzrB6a56Cpns3sFKK4vUMgdj9bocMH3
	IeYRsVVnaAQlDQNKYLatGPoXmho7UFaBKmBgSn0BtDxz2Vp+MjIX6ajgiAmTXf46WHHJ
	w5Uyn0pLw0TiNu/+bN+o0BTCbrHk0Gu5iIfJiD4DFnfkkSdVt5lkvrSbzMM3sHe24raV
	hzY4OmHVPslb6jsV0RXEpQTtUf4cLfAT35+hafL936vJvtixKXD/UUxzQei1H2oxydFT
	ifYUvhZepmd9FfgZBlK0ethnCm16+tkG4mNR8q3uqMjLiYO2rabQY6c3k8/oJRpVnk7S
	JGWA==
X-Received: by 10.180.76.84 with SMTP id i20mr13625549wiw.9.1365432019025;
	Mon, 08 Apr 2013 07:40:19 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id ej8sm20062714wib.9.2013.04.08.07.40.16
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Mon, 08 Apr 2013 07:40:17 -0700 (PDT)
Date: Mon, 8 Apr 2013 14:40:48 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Vladimir '??-coder/phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: Raspberry pi support
Message-ID: <20130408144048.GT23069@rocoto.smurfnet.nu>
References: <5161AAE3.6050403@gmail.com>
	<20130408114445.GS23069@rocoto.smurfnet.nu>
	<5162BF4F.3090307@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5162BF4F.3090307@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQmORP8A0tyN15EnBVZEBYSGT7m4f/J9YJWzmsuQ5gGMiMB/qsWYiRQ/nb86sFFliQOu+FZF
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::236
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 08 Apr 2013 14:40:31 -0000

On Mon, Apr 08, 2013 at 02:59:59PM +0200, Vladimir '??-coder/phcoder' Serbinenko wrote:
> > Is this because you're feeding it a uImage?
> > It is entirely possible to runtime detect the U-Boot signature, and simply
> > skip the header.
> 
> The kernel shipped with raspbian aren't uImages. they are with some kind
> of raspberry stuff in it. They have to be loaded at 0 with entry point
> at 0. u-boot is available for raspberry pi but isn't used by default.
 
Ah. Yes - I had heard things about the raspi boot mechanism, but must
admit I'm not entirely certain about how it would affect things.
It could even require a separate loader.

> >> I didn't test grub-install but fed GRUB to uboot using kermit.
> >> Is there any advantage in building armv6 binary by default unless user
> >> overrides through TARGET_CFLAGS?
> > 
> > I think it would get messy: the barrier operations supported by ARMv6 are
> > deprecated in ARMv7.
> 
> The questions basically would be how we switch between armv6 and armv7.
> I see as possibilities:
> defining target_cpu of armv6 and armv7, so it will give 4 ports
> armv[67]-(uboot|efi). Another possibility is to decide on runtime but
> it's probably more difficult.

If we want to support ARMv6 targets (keeping in mind that this is
akin to implementing i386 support several years after the release of
the 486), what we actually end up with is armv6 and v7+ - not a new
version for every revision of the architecture (ignoring a 64-bit
port for now).

For (U)EFI, I don't think you can find any pre-ARMv7 platforms outside
of ARM ltd. early-access development boards (and software models of
the same).

For U-Boot, keeping the hand coded assembly to the ARMv6 subset,
adding preprocessor macros for the barrier operations and setting
suitable CFLAGS would be sufficient to get GRUB working across the
available platforms.
 
> > I would suggest an alternative approach, which is to build all of the
> > assembly in "arm" state, and to keep the generic functionality to an
> > ARMv6 subset.
> 
> Do we lose anything by not supporting thumb2 for assembly?

Not much. It was mainly done from a point-of-view of not having to
explicitly build the assembler files for a specific instruction set.

For ARMv6 there is no support in the thumb instruction set for system
control operations, so in order to support that, assembler files need
to be built for the arm instruction set. And if they need to be
written as arm instructions anyway, let's just do that by default.
I can include that rewrite in my next patchset.

Restricting ourselves to ARMv6 instructions reduces maximum size of
immediate loading and loses some more convenient operations like the
bitfield-extract ones I modified in my patch.

> What armv7 functionality is useful?

As I said, the barrier instructions (required, not just "useful").
 
> >> === modified file 'conf/Makefile.common'
> >> --- conf/Makefile.common	2013-04-07 00:41:07 +0000
> >> +++ conf/Makefile.common	2013-04-07 16:08:07 +0000
> >> @@ -40,8 +40,7 @@
> >>  if COND_arm
> >>  # Image entry point always in ARM (A32) state - ensure proper functionality if
> >>  # the rest is built for the Thumb (T32) state.
> >> -  CFLAGS_PLATFORM += -mthumb-interwork -mno-unaligned-access -mlong-calls
> >> -  CCASFLAGS_PLATFORM = -Wa,-mimplicit-it=thumb
> >> +  CFLAGS_PLATFORM += -mthumb-interwork -march=armv6 -mlong-calls
> >>    LDFLAGS_PLATFORM = -Wl,--wrap=__clear_cache
> >>  endif
> >   
> > -mno-unaligned-access is required to function on platforms that do not
> > have caches/MMU enabled at this point. They do exist, so please leave it in.
> 
> My compiler simply doesn't know this option. I suppose it always assumes
> that no unaligned access is available. Availability of this option must
> be detected on configure time.
 
Then I need to add a configure test for this, causing a failure if the
option is missing. A toolchain that does not support this option cannot
be used to build a reliable bare-metal image for ARM.

FSF GCC 4.7 onwards (and some distribution-patched 4.6) support this flag.

> > And for reasons stated above, -march= should be set to whatever your
> > target architecture is. Extracted by configure, I suppose?
> 
> Hence --target-cpu=armv[67] proposal.g

I think it is a bit overkill, since CFLAGS can cover it.

/
    Leif


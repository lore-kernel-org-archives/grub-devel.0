Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPVkO-0002UJ-A7
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2013 06:25:52 -0400
Received: from eggs.gnu.org ([208.118.235.92]:47269)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPVkK-0002PP-28
	for grub-devel@gnu.org; Tue, 09 Apr 2013 06:25:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPVkH-0007IR-40
	for grub-devel@gnu.org; Tue, 09 Apr 2013 06:25:47 -0400
Received: from mail-ee0-f52.google.com ([74.125.83.52]:55446)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UPVkG-0007IF-UI
	for grub-devel@gnu.org; Tue, 09 Apr 2013 06:25:45 -0400
Received: by mail-ee0-f52.google.com with SMTP id d17so2759454eek.39
	for <grub-devel@gnu.org>; Tue, 09 Apr 2013 03:25:44 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent:x-gm-message-state;
	bh=9WvcHwegtOG9ehG5j//1aT2cd3BdltPN+mAkz2zGFNI=;
	b=hl+uJ8V8IBktW3vVZKZ8MQNlS7U+7dYFnRC/LahQKPpp1GuDaE27T2U94cwg5okX6O
	5nAF46FMm7TtXQ2UkkW/0O6SC5JJIs4Pq/smqYOpbldFicCdc5RgAJ4ZK0agjHWsG74V
	4pQ5ZQFwhPaPLSBpJ1qKUsyjKGSm3RXzLbu/exSVfvzxVZwUKqQpHXfpvQnawKvyGrPZ
	FwRJ69yyJWJ+2+jjqMoIO9LCbqjPxIt6sxROFaR7VzcpA8+OC4TtWTKUp/wtLmip3F/J
	PzpJNRU+FI4RzgnUXZtgPaS2JhT4n9+pymU05t4uEH6kHBoCB15S2JmZQhibXydMOhWi
	+UCg==
X-Received: by 10.14.182.72 with SMTP id n48mr58962892eem.3.1365503143940;
	Tue, 09 Apr 2013 03:25:43 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id cd3sm27320431eeb.6.2013.04.09.03.25.41
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Tue, 09 Apr 2013 03:25:42 -0700 (PDT)
Date: Tue, 9 Apr 2013 10:26:13 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Vladimir '??-coder/phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH 4/7] Support for ARM/U-Boot platforms
Message-ID: <20130409102613.GU23069@rocoto.smurfnet.nu>
References: <CAF7UmSwm_MMp7Kw4+ozEt4TNQRNTydBFoG_FSA2GuK5ZMSjF2A@mail.gmail.com>
	<5158EDA7.2040906@gmail.com>
	<20130403163238.GL23069@rocoto.smurfnet.nu>
	<5162A054.5090502@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5162A054.5090502@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQnL9nAsk8kZO3g5e+T0/eG1HGk6VjoIL5hQ5Pwsg1hXjmG3fmUbqCwbl+WJoCiMfI7sNrkP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.52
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
X-List-Received-Date: Tue, 09 Apr 2013 10:25:50 -0000

On Mon, Apr 08, 2013 at 12:47:48PM +0200, Vladimir '??-coder/phcoder' Serbinenko wrote:
> >> Why so small heap?
> >  
> > I copied ieee1275 HEAP_MIN_SIZE to begin with, and it was always enough.
> > (Since U-Boot doesn't provide any memory mapping service, kernel and
> > initrd are not going on the heap.)
> 
> On x86 we reuse heap for kernels as well
 
This might be difficult to combine with the intersection of U-Boot and
the defined ARM Linux boot process.

> > I could increase it?
> 
> If we want to support any kind of graphics (gfxterm, gfxmenu) on arm as well, we'll need more heap

OK.
 
> >> Is it from uboot? You need to check for its availability
> >  
> > Yes.
> 
> the header is trivial. I added it to grub-mkimage (patch at the bottom).

Neat, thanks :)

> Trouble is that grub-install now rightfully warns about the lack of
> platform-specific install.
> What do we have to do to register the image at u-boot?
> Put it in specific location?

EFI provides three very nice things:
- Standardised partition and filesystem type for bootloaders.
- Standardised runtime services for updating selected boot image.
- Standardised "removable media" bootloader path.

U-Boot has neither, and different platforms use different mechanisms to
affect boot images - some "prime" the enviroment with a uEnv.txt, some
search around a predefined set of filesystems for boot scripts, some
require you to manually "setenv" from within U-Boot.

Debian use a special package called flash-kernel to abstract these things
away.

So in short, I think the only sane thing grub-install can do for arm-uboot,
is what I already have it do - generate an image with the required modules
embedded. Now, maybe it shouldn't be grub/arm-uboot/core.img, but that was
what I ended up using.

> Also you spoke about relocatable image but AFAICT header always
> specifies load address. Do you have a way around it?

Well, it's not so much a way around it as somthing that almost ampounts
to a new port (certainly a new image type).
The proper fix would be to generate it as an ELF image _instead_, and use
U-Boot's ELF loader support to load it properly.

/
    Leif


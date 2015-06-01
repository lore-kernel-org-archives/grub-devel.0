Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YzUUX-00021w-9Y
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2015 14:31:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42409)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YzUUU-00021l-J7
	for grub-devel@gnu.org; Mon, 01 Jun 2015 14:31:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YzUUR-0000Zp-Di
	for grub-devel@gnu.org; Mon, 01 Jun 2015 14:31:14 -0400
Received: from mail-wg0-f54.google.com ([74.125.82.54]:33262)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YzUUR-0000Zg-7z
	for grub-devel@gnu.org; Mon, 01 Jun 2015 14:31:11 -0400
Received: by wgez8 with SMTP id z8so121597870wge.0
	for <grub-devel@gnu.org>; Mon, 01 Jun 2015 11:31:10 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=kFBBK1tgUtyrew7st5DLa/aLY5SbufCn3w5R9gnywaI=;
	b=jXpjq77/xcjhlYUYwVrabAexaJF36YSyraz/aL6ps64i/QrCW2DCh95ycq739S5ixg
	cj0R08+ko97NfHa2UGiwwpWatL5Mw4YyqNvj8cNnikRI9YmUd20r9CsiYOMYcNjTYh2Z
	cbJh6LKvqU4GypiLZKPoAmkaNY5ynbSHqSBELdpMhXE1TA1qos92kbVlFwG6u95Oscgh
	o6P4pQ73NPSmrTmMXdegcEmCPos0YCzgrVCHIVpIjDMkXMvyycagkPgPn2hfC6s0PO21
	dEsdrCrEzMsWNS/GNH1k3Lw7hqTJSgzAhpCiN30YzTtpf+Zo98ti7JBT6ORgeFcW1rHB
	m0fg==
X-Gm-Message-State: ALoCoQnyJYFBhwHztVE4zTLWrZTWCeGripTBRQvbfljFtDJGNdyTmyjj6ujHAr3o45vJXltjSThA
X-Received: by 10.194.3.77 with SMTP id a13mr43832396wja.104.1433183468923;
	Mon, 01 Jun 2015 11:31:08 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id k2sm17858169wix.4.2015.06.01.11.31.07
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 01 Jun 2015 11:31:07 -0700 (PDT)
Date: Mon, 1 Jun 2015 19:31:05 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] arm64/setjmp: Add missing license macro
Message-ID: <20150601183105.GH8790@bivouac.eciton.net>
References: <1432225728-14020-1-git-send-email-dann.frazier@canonical.com>
	<20150530090000.458bb546@opensuse.site>
	<20150601132550.GG8790@bivouac.eciton.net>
	<CAEaD8JMS=aMuC7VCZDifMDJdhTA6fEv-O3wpoDgjqn12tbxWRg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JMS=aMuC7VCZDifMDJdhTA6fEv-O3wpoDgjqn12tbxWRg@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.54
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
X-List-Received-Date: Mon, 01 Jun 2015 18:31:16 -0000

On Mon, Jun 01, 2015 at 04:06:07PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Go ahead

Thanks, done.

Apologies for the delay, caused by some toolchains issues I
encountered when doing a test build before pushing. I will follow up
regarding these later.

> On Jun 1, 2015 3:33 PM, "Leif Lindholm" <leif.lindholm@linaro.org> wrote:
> 
> > On Sat, May 30, 2015 at 09:00:00AM +0300, Andrei Borzenkov wrote:
> > > Leif, any comments? You are the author of it, was GRUB_MOD_LICENSE
> > > omission intentional or by accident?
> >
> > Apologies - entirely accidental.
> >
> > Can I push Dann's fix?
> >
> > > В Thu, 21 May 2015 10:28:48 -0600
> > > dann frazier <dann.frazier@canonical.com> пишет:
> > >
> > > > Including the setjmp module in an arm64-efi image will cause it to
> > > > immediately exit with an "incompatible license" error.
> > > >
> > > > The source file includes a GPLv3+ boilerplate, so fix this by
> > declaring a
> > > > GPLv3+ license using the GRUB_MOD_LICENSE macro.
> > > >
> > > > Signed-off-by: dann frazier <dann.frazier@canonical.com>
> > > > ---
> > > >  grub-core/lib/arm64/setjmp.S | 2 ++
> > > >  1 file changed, 2 insertions(+)
> > > >
> > > > diff --git a/grub-core/lib/arm64/setjmp.S
> > b/grub-core/lib/arm64/setjmp.S
> > > > index adaafe4..eabfd99 100644
> > > > --- a/grub-core/lib/arm64/setjmp.S
> > > > +++ b/grub-core/lib/arm64/setjmp.S
> > > > @@ -17,8 +17,10 @@
> > > >   */
> > > >
> > > >  #include <grub/symbol.h>
> > > > +#include <grub/dl.h>
> > > >
> > > >     .file   "setjmp.S"
> > > > +GRUB_MOD_LICENSE "GPLv3+"
> > > >     .text
> > > >
> > > >  /*
> > >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



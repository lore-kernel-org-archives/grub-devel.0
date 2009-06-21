Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIUI0-00024B-Ep
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 17:09:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIUHy-00023i-Ee
	for grub-devel@gnu.org; Sun, 21 Jun 2009 17:09:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIUHt-00023E-6m
	for grub-devel@gnu.org; Sun, 21 Jun 2009 17:09:21 -0400
Received: from [199.232.76.173] (port=60539 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIUHs-000237-UQ
	for grub-devel@gnu.org; Sun, 21 Jun 2009 17:09:17 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:46372
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1MIUHs-0005jq-85
	for grub-devel@gnu.org; Sun, 21 Jun 2009 17:09:16 -0400
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 0196B28904CA1
	for <grub-devel@gnu.org>; Sun, 21 Jun 2009 23:09:14 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id 3310A31A0; Sun, 21 Jun 2009 22:09:14 +0100 (BST)
Date: Sun, 21 Jun 2009 22:09:14 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090621210914.GB30440@pina.cat>
References: <20090616214709.GA31314@pina.cat>
	<d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090618205607.GA20132@pina.cat> <20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
	<20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
	<20090621184230.GA21495@thorin> <1245611699.4250.19.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1245611699.4250.19.camel@mj>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Fw: gettext support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Jun 2009 21:09:22 -0000


Hola,

On Jun/21/2009, Pavel Roskin wrote:
> On Sun, 2009-06-21 at 20:42 +0200, Robert Millan wrote:
> > On Sun, Jun 21, 2009 at 06:22:36PM +0100, Carles Pina i Estany wrote:
> > > > > It's not a problem. We need two locations anyway: one where make install
> > > > > copies them and the other one where ./grub-install copies them. Would it be
> > > > > possible to use /usr/share/grub/locale/$LANG.mo rather than
> > > > > /usr/share/locale/$LANG/LC_MESSAGES/grub.mo? It would make grub-install
> > > > > easier
> > > > 
> > > > No, for system locales we need to use standard locations, or the userland
> > > > gettext won't find them.
> > > 
> > > No, for example:
> > 
> > Uhm, okay.  But I'd really prefer if we could stick to the standard paths
> > anyway :-)
> 
> Do we really need to localize the bootloader?  I think localization of
> the tools should be sufficient.

By the moment I translated this string (as an example):
+"      Use the %C and %C keys to select which entry is highlighted.\n"

+"      Press enter to boot the selected OS, 'e' to edit the\n"
+"      commands before booting or 'c' for a command-line."

I think that some users can find themselves more comfortable if this is
in their language. So, they install some distribution in some language,
they restart and the first screen... is in another language.

Even this can be important to say that we have the GNU/Linux
operating system 100% translated.

> Even Linux kernel is not localized, and it's more likely to tell the
> user something important than the bootloader.  Besides, how would you

Kernel, under normal circumstancies, is not talking to the user during
the booting process. Grub does.

> ask the user about the preferred language at the boot time?  If anything
> goes wrong, it's likely that the translations won't be available, and if
> everything is fine, the user would just pick an item from the menu, and
> the menu can be localized when it's generated.

Well, we could have another approach and this is also nice:

_all_ strings that appears in a normal boot process (like the ones that
I showed above) are part of the grub.cfg file. So, when grub.cfg file is
generated we could have:

set updowntext="Use the %C and %C keys to select which entry is
highlighted."
set bootother="Press enter to boot the selected OS, 'e' to edit
the\ncommands before booting or 'c' for a command-line."

So, when we will translate the userland part translated all that the
users will see will be translated.

> As for the tools localization, we should follow the standards.

I think that this is the only thing that everybody agred from the
beginning :-)

-- 
Carles Pina i Estany
	http://pinux.info



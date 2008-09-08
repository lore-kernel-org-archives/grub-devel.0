Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KclWC-000304-Vp
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 14:31:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KclWA-0002zt-SQ
	for grub-devel@gnu.org; Mon, 08 Sep 2008 14:31:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KclW8-0002zZ-SU
	for grub-devel@gnu.org; Mon, 08 Sep 2008 14:31:18 -0400
Received: from [199.232.76.173] (port=33418 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KclW8-0002zV-MH
	for grub-devel@gnu.org; Mon, 08 Sep 2008 14:31:16 -0400
Received: from aybabtu.com ([69.60.117.155]:60218)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KclW7-0008Ck-JL
	for grub-devel@gnu.org; Mon, 08 Sep 2008 14:31:16 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KclLI-0001RK-1t
	for grub-devel@gnu.org; Mon, 08 Sep 2008 20:20:04 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KclUY-0008AB-CK
	for grub-devel@gnu.org; Mon, 08 Sep 2008 20:29:38 +0200
Date: Mon, 8 Sep 2008 20:29:38 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080908182938.GB31031@thorin>
References: <20080908141106.GA22963@thorin> <1220893137.17498.14.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1220893137.17498.14.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] halt --no-apm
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
X-List-Received-Date: Mon, 08 Sep 2008 18:31:19 -0000

On Mon, Sep 08, 2008 at 12:58:57PM -0400, Pavel Roskin wrote:
> On Mon, 2008-09-08 at 16:11 +0200, Robert Millan wrote:
> > Hi,
> > 
> > I'm confused as to what "halt --no-apm" could be useful for.  The code in
> > startup.S seems to check for APM before using it.  Is there any reason why
> > users would want an infin loop even when power-off is possible?
> 
> I guess the intention was to have a backup option if APM misbehaves,
> e.g. reboots the system or puts it to a busy loop with 100% CPU
> utilization.
> 
> By the way, I think we should use "cli" before entering the final loop,
> so that the interrupts don't wake up the CPU while it's waiting in
> "hlt".

Ok then.

> > Unfortunately it makes grub_halt() and all the code surrounding it less
> > portable, and for example it prevents unification of grub-emu declarations
> > in *.rmk.
> > 
> > If we really want to support "halt" as a command to bring GRUB to infin
> > loop, why not make this generic and support the same on all implementations
> > of grub_halt() ?
> 
> I think we want "halt" to turn off the system if possible, or put it to
> the lowest power state.  It's meant a fallback option when the OS cannot
> be booted.
> 
> If that means that "halt" should be system specific, so be it.  The
> fallback code could be shared on i386, but it's so short I doubt it's
> worth the trouble.

The problem is that this small difference makes the grub_halt() declaration
different, which propagates.  So what we have, for example, is that grub-emu
needs to be re-declared on each conf/i386-*.rmk file because it includes
util/i386/pc/misc.c which is i386-pc specific (actually this file is used on
non-i386-pc ports too, but that is a bug).

Though, for grub-emu the problem you describe is not significant, since the
BIOS isn't there to missbehave.  Perhaps we could make i386-pc's grub-emu
use "grub_halt (void)" instead?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."



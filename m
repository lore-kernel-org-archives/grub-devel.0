Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYQeZ-0007g5-SR
	for mharc-grub-devel@gnu.org; Tue, 04 Aug 2009 16:30:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYQeX-0007eV-Au
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:30:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYQeS-0007Vv-Of
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:30:33 -0400
Received: from [199.232.76.173] (port=42509 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYQeS-0007Vf-JL
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:30:28 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:36641 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MYQeS-0000YF-4P
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:30:28 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MYQeQ-0004sZ-Dk
	for grub-devel@gnu.org; Tue, 04 Aug 2009 22:30:26 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MYQeM-0004Ak-TE
	for grub-devel@gnu.org; Tue, 04 Aug 2009 22:30:22 +0200
Date: Tue, 4 Aug 2009 22:30:22 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090804203022.GC15811@thorin>
References: <20090731144632.GA14036@thorin> <4A7337AE.5020505@t-online.de>
	<20090801142523.GB22989@thorin> <4A745A06.4010604@t-online.de>
	<20090802213111.GB15139@thorin>
	<1MXtv1-0mkKXY0@fwd00.aul.t-online.de>
	<d7ead6de0908030253o60e752f5r63be4966a1905904@mail.gmail.com>
	<1249331358.7265.6.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1249331358.7265.6.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-pe2elf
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
X-List-Received-Date: Tue, 04 Aug 2009 20:30:33 -0000

On Mon, Aug 03, 2009 at 04:29:18PM -0400, Pavel Roskin wrote:
> On Mon, 2009-08-03 at 11:53 +0200, Vladimir 'phcoder' Serbinenko wrote:
> 
> > I personally think this is a hassle for nothing: we already have a
> > working cygwin toolchain. While I acknowledge it's not perfect it
> > works. And I propose not to touch it until it gives any maintainance
> > or technical problem. When it does then we may consider dropping or
> > limiting cygwin support. Until then this discussion is a waste of time
> > (IMO)
> 
> I agree that there is no urgent need to remove grub-pe2elf (although the
> issue might come up essentially).

Indeed, now that we're in this situation, we can't revert this without
causing major inconvenience on Cygwin users.  We might still do it, but
I'd rather explore the other possibilities first.

> However, it's not so much a technical
> problem as an issue of trust.
> 
> Committing code against the wish of maintainers should not be permitted.
> Those who do it should lose commit access.  They are welcome to
> contribute, but their patches will need to be committed by others.
> 
> I haven't seen any apology or explanation in this thread.

Yes, this is what worries me the most.

Anyhow, now that we've made our point, and everyone knows the drill, I hope
that this kind of things don't happen again.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."



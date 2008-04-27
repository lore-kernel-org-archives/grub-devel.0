Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jpx5x-0004aP-Ls
	for mharc-grub-devel@gnu.org; Sat, 26 Apr 2008 22:58:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jpx5u-0004Z6-8E
	for grub-devel@gnu.org; Sat, 26 Apr 2008 22:58:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jpx5s-0004YY-CD
	for grub-devel@gnu.org; Sat, 26 Apr 2008 22:58:25 -0400
Received: from [199.232.76.173] (port=57794 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jpx5s-0004YV-4A
	for grub-devel@gnu.org; Sat, 26 Apr 2008 22:58:24 -0400
Received: from [96.56.121.228] (helo=orac.ofobscurity.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Chris.Knadle@coredump.us>)
	id 1Jpx5r-0002Xz-Dq
	for grub-devel@gnu.org; Sat, 26 Apr 2008 22:58:23 -0400
Received: from user-160u3fb.cable.mindspring.com ([76.15.13.235]
	helo=anan7.local) by orac.ofobscurity.com with esmtp (Exim 4.63)
	(envelope-from <Chris.Knadle@coredump.us>) id 1Jpx5t-0000oE-Qe
	for grub-devel@gnu.org; Sat, 26 Apr 2008 22:58:25 -0400
From: Chris Knadle <Chris.Knadle@coredump.us>
Organization: CoreDump.us
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 26 Apr 2008 22:58:14 -0400
User-Agent: KMail/1.9.9
References: <48086495.1c365e0a.2f2f.107f@mx.google.com>
	<1208542846.6642.30.camel@dukephillips.omgwallhack.org>
	<20080419113401.GA22920@thorin>
In-Reply-To: <20080419113401.GA22920@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200804262258.14459.Chris.Knadle@coredump.us>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: TPM support with SATA drives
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
X-List-Received-Date: Sun, 27 Apr 2008 02:58:26 -0000

On Saturday 19 April 2008, Robert Millan wrote:
> You think remote attestation is voluntary, but by its nature it cannot be
> made voluntary.  Voluntary means I can refuse to participate without giving
> the challenger any information about my system.  However, my refusal to
> participate *IS* already information.  In fact, if you add to it another
> piece of information -- namely, the (future) fact that everyone has a
> complete Treacherous stack --, what do you get?  Right!  You get the
> ability to distinguish who is running your CrapWare 2000[tm] DRM program
> and who isn't.
>
> Which means that in the future (unless computer users reject it outright),
> DRM proponents will have a very powerful tool in order to coerce everyone
> into using the anti-features they put in their programs (which obviously
> nobody *wants* to have, that's why they have to make it so confusing).

   I think you're right about TPM, Robert.  :-/

   I recently acquired a laptop that came with a TPM chip; thankfully I was 
aware of what TPM was indended to be used for and had read warnings on the 
matter from privacy advocates.  The laptop came with Vista preloaded, which 
asked a vague [and perhaps intentionally misleading] question, something 
along the lines of: "This device has a TPM chip which has not yet been 
activated, would you like to activate it now?  It will help security if you 
do."  [To which I answered NO.]

   And in the BIOS settings, sure enough there are some TPM feature settings 
that are very clearly not to the benefit of the user/owner:

   Security Reporting Options: (each below has enable/disable option)
      BIOS ROM String Reporting
      ESCD Reporting
      CMOS Reporting
      NVRAM Reporting
      SMBIOS Reporting
   Clear Security Chip (enable/disable)
      Note says: "It will not be possible to access already-encrypted data
                  after these keys are cleared"

   I think it's pretty clear that the intent is to report the above 
information to the OS manufacturer rather than to the user or owner.

   -- Chris

-- 

Chris Knadle
Chris.Knadle@coredump.us



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HjFBj-0007LM-KT
	for mharc-grub-devel@gnu.org; Wed, 02 May 2007 09:48:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HjFBh-0007H0-IH
	for grub-devel@gnu.org; Wed, 02 May 2007 09:48:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HjFBf-0007EO-PZ
	for grub-devel@gnu.org; Wed, 02 May 2007 09:48:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HjFBf-0007EI-H7
	for grub-devel@gnu.org; Wed, 02 May 2007 09:48:07 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HjF5E-0000vh-Qa
	for grub-devel@gnu.org; Wed, 02 May 2007 09:41:29 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HjF5A-0006X9-PP
	for grub-devel@gnu.org; Wed, 02 May 2007 15:41:25 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HjF65-0002Si-2H
	for grub-devel@gnu.org; Wed, 02 May 2007 15:42:21 +0200
Date: Wed, 2 May 2007 15:42:21 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070502134221.GB29394@aragorn>
References: <20070501201001.GA21299@aragorn>
	<200705012301.26473.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200705012301.26473.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: EFI and binary distributors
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
X-List-Received-Date: Wed, 02 May 2007 13:48:10 -0000

On Tue, May 01, 2007 at 11:01:26PM +0200, Yoshinori K. Okuji wrote:
> On Tuesday 01 May 2007 22:10, Robert Millan wrote:
> > What is the recommended way for binary distributors of GRUB to support
> > PC/BIOS and EFI at the same time?  Is it possible to build a mixed binary
> > that supports both systems somehow? (and if it isn't, are there plans or
> > ongoing work for that?)
> 
> I don't think so. The size restriction is too severe for PC BIOS.
> 
> One possibility is to bundle binary images both for PC BIOS and EFI in a 
> package, and selectively use one of them by grub-install. But this has a 
> serious issue, on a EFI platform which supports Legacy Boot, because the user 
> can use both.
> 
> Personally, I think it is much cleaner to use just EFI on EFI platforms 
> instead of Legacy Boot. But this depends on a preference... For now, I have 
> no good idea.

Uhm sounds overcomplicated.  I think we can sort it out with two separate
binary packages for now (e.g. grub-pc and grub-efi).

> > Also, which are the cpu platforms that may use EFI?  From what I could
> > find, it seems that:
> >
> >   - ia32 doesn't have it
> 
> You forgot about Intel Mac. :)
> In fact, my Mac Mini is with Intel Core Solo, which definitely does not 
> support 64-bit.

What about powerpc?  Has EFI ever been used there?

> >   - ia64 always has it
> >   - amd64 only has it on Intel-Macs, and will have it on more devices in
> >     the future
> 
> Do Intel Mac have AMD processors, or do you mean EM64T? If you just mean IA-32 
> architecture with 64-bit extensions (both Intel's and AMD's), the canonical 
> name in GNU is "x86_64".

Yeah, I meant x86_64.  I suppose I'm too much "debian tainted" ;-)

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.



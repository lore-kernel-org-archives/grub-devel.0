Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZN5U-0003TT-UF
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 06:54:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZN5Q-0003Rv-QS
	for grub-devel@gnu.org; Fri, 07 Aug 2009 06:54:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZN5M-0003Nc-3A
	for grub-devel@gnu.org; Fri, 07 Aug 2009 06:54:12 -0400
Received: from [199.232.76.173] (port=33631 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZN5L-0003NE-84
	for grub-devel@gnu.org; Fri, 07 Aug 2009 06:54:07 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:44368 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MZN5K-0005WY-QY
	for grub-devel@gnu.org; Fri, 07 Aug 2009 06:54:07 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZN5A-0004G1-QW
	for grub-devel@gnu.org; Fri, 07 Aug 2009 12:53:57 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZN5A-0001me-4R
	for grub-devel@gnu.org; Fri, 07 Aug 2009 12:53:56 +0200
Date: Fri, 7 Aug 2009 12:53:56 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090807105356.GA6695@thorin>
References: <d7ead6de0908021253n1a41659chde5cdbd598dcbbd7@mail.gmail.com>
	<20090804224735.GB5078@thorin>
	<d7ead6de0908050333p7ba93588of5e6473cd07449f4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0908050333p7ba93588of5e6473cd07449f4@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] multiboot on EFI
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
X-List-Received-Date: Fri, 07 Aug 2009 10:54:14 -0000

On Wed, Aug 05, 2009 at 12:33:56PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >>  static grub_err_t
> >>  grub_multiboot_boot (void)
> >>  {
> >> +#ifdef GRUB_MACHINE_EFI
> >> +  if (! grub_efi_finish_boot_services ())
> >> +     grub_fatal ("cannot exit boot services");
> >> +#endif
> >
> > grub_fatal() terminates GRUB.  I suggest you just error out instead, so that
> > user can try other things.
> >
> It's how it's done in efi/linux.c and according to EFI spec it can't
> fail in this code. But I agree with you that both instances should be
> changed

What does the spec say?  If after grub_efi_finish_boot_services() exits with
error EFI is inoperative, we wouldn't be able to print this message.

OTOH, sometimes specs are overzealous about what implementations can and can't
do.  If this requirement is gratuitous, we don't have to follow it.

> >> -  grub_loader_set (grub_multiboot_boot, grub_multiboot_unload, 1);
> >> +  grub_loader_set (grub_multiboot_boot, grub_multiboot_unload, 0);
> >
> > This breaks text-mode payloads when they're loaded from gfxterm.
> >
> Ok I will make it use the modesetting as linux.c does. text-mode only
> payloads are broken on EFI anyway

I was concerned with text-mode payloads on BIOS, coreboot, etc.  When you pass
0, grub_machine_fini()/grub_console_fini() is not reached, so GRUB won't switch
to text mode when loading them.

(Btw this API is so awkward because of the way it has evolved.  I think it'd be
a good idea to simply call grub_console_fini() from loaders when they have to)

> since AFAIK no real EFI machine has
> VGA console available

Does Tianocore/QEMU have VGA?  I assume it is not forbidden to provide it
in EFI systems, as it can be found in e.g. coreboot.

> unless we find a way to load one without loading
> BIOS emulation. Bean may know more.

VGA doesn't need BIOS calls.  BIOS provides disk and keyboard, which the
VGA ROM doesn't need, so the VGA ROM can be run standalone.  This
is already done by coreboot, and by GRUB in the i386-qemu port (it
can be done by switching to real mode and call $0xc000, $0x3).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."



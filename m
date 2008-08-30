Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZPmk-0006pb-3h
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 08:42:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZPmi-0006oK-T1
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:42:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZPmi-0006nV-9f
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:42:32 -0400
Received: from [199.232.76.173] (port=45647 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZPmi-0006nL-3c
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:42:32 -0400
Received: from aybabtu.com ([69.60.117.155]:39485)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KZPmh-0008Fy-Ld
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:42:31 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KZPcm-00070q-7R
	for grub-devel@gnu.org; Sat, 30 Aug 2008 14:32:16 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KZPlC-0001g9-Jk
	for grub-devel@gnu.org; Sat, 30 Aug 2008 14:40:58 +0200
Date: Sat, 30 Aug 2008 14:40:58 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080830124058.GI16775@thorin>
References: <ca0f59980808290415t38abcb1n5f068e68853161f4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808290415t38abcb1n5f068e68853161f4@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Idea: Move kernel to upper memory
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
X-List-Received-Date: Sat, 30 Aug 2008 12:42:33 -0000

On Fri, Aug 29, 2008 at 07:15:43PM +0800, Bean wrote:
> Hi,
> 
> The traditional memory is quite small, and is used by real mode apps.
> By moving grub2 kernel to upper memory, it's possible to keep it after
> dos started, and we can invoke grub2 service using interrupts. One
> important usage is to provide disk related function to dos via int 13,
> for example, loopback device, ata/usb disk or linux software raid. It
> would also be possible to reenter grub2 at any time.
> 
> I have thought of a method to implement this. First, we put kernel
> code in a module kernel.mod. The platform initialization code is
> separated and placed in startup.img. Startup.img would do things like
> getting memory map, relocate real mode trunk and save the information
> in a platform dependent structure. It then pass it to the first
> module, which would be kernel.mod. kernel.mod relocates itself and
> other embedded modules to upper memory, then calls the entry point for
> further tasks.
> 
> One advantage of this scheme is that symlist.c is not longer needed.
> Kernel is a module, other module can use its exported function. And
> platform dependent data and function, such as efi system table, x86
> interrupt call, etc, can be passed using a structure.

On one hand, I think being useful as a kind of "driver library" for DOS-based
systems (specially FreeDOS) would be a cool thing.  Our hardware drivers
would become more exposed and we could get more people to test them.

On the other, I think we should be careful about going too much out of our
way.  GRUB is a bootloader, and its main strength is that it works well at
what it does.  For example, some have tried to make Linux work as a
bootloader, but it doesn't work well, because it hasn't been built from
the ground up for this purpose.

Similarly, other projects strive to provide a free BIOS [1], like SeaBIOS.
For the same reasons, I think SeaBIOS is better suited for being a BIOS than
GRUB is.

The first concern that comes to mind is how would GRUB coexist with the
payload area which precisely starts at 0x100000.  But I expect we'd face
many unexpected issues.

Another approach with similar result could be to ditch the legacy interface
and provide the glue that would allow FreeDOS to link directly with GRUB.
Maybe that would be as much useful?

[1] Not to be confused with a core initialization program, such as coreboot

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."



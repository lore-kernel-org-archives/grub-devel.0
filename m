Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYW69-0003bd-1H
	for mharc-grub-devel@gnu.org; Tue, 04 Aug 2009 22:19:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYW67-0003Z8-4Y
	for grub-devel@gnu.org; Tue, 04 Aug 2009 22:19:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYW62-0003Q8-8Y
	for grub-devel@gnu.org; Tue, 04 Aug 2009 22:19:22 -0400
Received: from [199.232.76.173] (port=60500 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYW62-0003Pl-1d
	for grub-devel@gnu.org; Tue, 04 Aug 2009 22:19:18 -0400
Received: from smtp1.cogeco.ca ([216.221.81.28]:63412 helo=fipsb01.cogeco.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <belfrancis2001@yahoo.ca>) id 1MYW61-0005Rq-K2
	for grub-devel@gnu.org; Tue, 04 Aug 2009 22:19:17 -0400
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AnABAGuJeEpDwSPD/2dsb2JhbAAIwyUKkVKEGAWBTIYe
X-IronPort-AV: E=Sophos;i="4.43,325,1246852800"; d="scan'208";a="10984508"
Received: from d67-193-35-195.home3.cgocable.net (HELO [192.168.1.208])
	([67.193.35.195])
	by fipsb01.cogeco.net with ESMTP; 04 Aug 2009 22:19:16 -0400
From: Francis Shim <belfrancis2001@yahoo.ca>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090804203525.GD15811@thorin>
References: <1249407439.9327.38.camel@localhost.localdomain>
	<20090804203525.GD15811@thorin>
Content-Type: text/plain
Date: Tue, 04 Aug 2009 22:19:15 -0400
Message-Id: <1249438755.16504.121.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-2.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: VBE info request bit per Multiboot Specification 1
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
X-List-Received-Date: Wed, 05 Aug 2009 02:19:23 -0000

On Tue, 2009-08-04 at 22:35 +0200, Robert Millan wrote:
> On Tue, Aug 04, 2009 at 01:37:19PM -0400, Francis Shim wrote:
> > In the Multiboot specifications (version 1), there is a flag that the OS
> > Image can set to request that the boot loader provide VBE information to
> > the OS kernel upon boot up via the Multiboot Information structure.
> > Legacy GRUB (GRUB1) deos not support this feature without a patch that
> > is circulating around in OS development websites;
> It's not implemented.  But since you mention that a patched GRUB Legacy
> supports it, I assume there are a number of OSes that implement it.

I have not checked extensively as to which multiboot OS uses the VBE
information; however, I have noticed that there is a strong push for OS
developers, including Linux, to be able to have video mode information
ready earlier.  In addition, OSes are taking on the task of actually
setting a video mode along with any memory mapping that comes with it
(With Linux... think kernel mode-setting).

In my case, I am only involved with my own personal hobby OS which I
decided to make multiboot (version 1) compliant.  With Legacy GRUB it
was able to boot using the multiboot-ELF loader; but with GRUB2 I
noticed that it was more explicit and I decided to try the true
"multiboot" kernel type to experiment.  It was then that I noticed that
the VBE info request flag was not implemented.  If I keep the flag clear
and not use VBE information then the OS is booted as expected.  What
seems a bit inconsistent is that Legacy GRUB boots whether the flag is
clear or not, and will simply indicate that there is no VBE information
in the Multiboot Information structure, but GRUB2 will not boot if the
VBE information request flag is set; hence, the OS becomes "unbootable"
versus just not being able to get VBE information.

There is a good reason why GRUB (or any muliboot bootloader) should be
able to provide VBE information: BIOS int calls (for VBE) require real
mode, but GRUB (or any multiboot bootloader) loads the OS into a 32-bit
protected mode environment and loads only above the 1 MB watermark (x86
case).  If the OS have to switch back to real mode, it becomes just
downright messy and un-necessary since GRUB started up in real mode in
the first place and switched to 32-bit protected mode.  The reason I
mention the 1 MB watermark is because if the multiboot OS kernel want to
have "mode switching code" to get the missing VBE information then it
will not be able to simply have 16-bit code loaded below the 1 MB by the
bootloader, but will have to copy 16-bit relocatable code into the
desired area below 1 MB...  something that is a bit like SMC (self
modifying code), very frowned upon.

> Can you provide us with a test case?  This would make an implementation
> of the GRUB side much easier.

Do you mean for GRUB2?  I can simply make a very simple
multiboot-compliant OS that request VBE information and just checks for
the VBE information in the Multiboot Information structure.

> Btw, would you like to work on this?  It's not difficult, as we already
> support something analogous in the Linux loader.

I would love to work on it, but I am unable to do so due to other
priorities (sigh).  The test case will have to do unless someone else
would like to pitch that in.

Peace,
Frank







Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CKbDX-0002qk-Mn
	for mharc-grub-devel@gnu.org; Thu, 21 Oct 2004 07:34:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CKbDV-0002qb-VH
	for grub-devel@gnu.org; Thu, 21 Oct 2004 07:34:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CKbDV-0002qI-BM
	for grub-devel@gnu.org; Thu, 21 Oct 2004 07:34:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CKbDV-0002q8-7A
	for grub-devel@gnu.org; Thu, 21 Oct 2004 07:34:49 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CKb5X-0008WN-WF
	for grub-devel@gnu.org; Thu, 21 Oct 2004 07:26:36 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 66A89754B; Thu, 21 Oct 2004 13:26:30 +0200 (CEST)
Date: Thu, 21 Oct 2004 13:26:30 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20041021112630.GA22854@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <BA753978-223D-11D9-AB55-000A95A0560C@penguinppc.org>
	<1098283465.417679c90a494@webmail.han.nl>
	<D7B7CD2C-22AB-11D9-AB55-000A95A0560C@penguinppc.org>
	<200410211253.10450.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200410211253.10450.okuji@enbug.org>
User-Agent: Mutt/1.5.6i
Subject: Re: device syntax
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
X-List-Received-Date: Thu, 21 Oct 2004 11:34:50 -0000

> I prefer consistency among various architectures. Note that PC BIOS does 
> not offer any name for drives. They are represented by numbers. "hd" 
> and "fd" are aliases for numbers.
> 
> If we assume that the user knows her firmware very well, we don't need 
> to provide "hd" or "fd", since the user should be able to specify 
> numbers. Actually, specifying drives by numbers is supported by GRUB 
> legacy, but nobody uses it, simply because it is not intuitive.
> 
> IMO, we should not assume that the user knows technical details. If we 
> write an installer for Open Firmware-based machines, the user may not 
> know anything about Open Firmware. The best thing for the user is that 
> the user does not have to learn many things. If we provide a consistent 
> interface, the user needs to study the single thing. Nothing else.
> 
> I think the important goal for GRUB is to provide an easy way for 
> ordinary users and a complicated but still useful features for experts. 
> So I propose always using simple aliases for drives. If you want to use 
> a device name provided by your firmware explicitly, you could use this 
> kind of syntax:
> 
> devalias foo "/pci@FF500000/isa@6/ide@i1f0/disk@0,0"
> multiboot (foo,0)/boot/kernel
> 
> EFI uses more horrible device names. This is quoted from EFI How To 
> Guide:
> 
> Acpi(PNP0A03,1)/PCI(0|0)/Scsi(Pun0,Lun0)/HD(Part1,Sig1B16CC00-ABD0-0)
> 
> If we use escape chacters, it becomes too unreadable.
> 
> Okuji

Hmm, and what if there are quotes, or newlines in name? I think that we
should be able to pass /any/ string to bios/firmware. Question is what
characters we want to escape. If escaped characters will be e.g. quotes,
the need of using this will be very little. If we escape commas, many
names will get horrible. So what about this solution, extended by '\' as
escaping character, using \" for char '"', \\ for '\' and \xxx for
nonprintable or other characters?

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.80479988869




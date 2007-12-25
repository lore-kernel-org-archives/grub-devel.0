Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J77sa-0004qY-Jt
	for mharc-grub-devel@gnu.org; Tue, 25 Dec 2007 06:23:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J77sZ-0004p7-88
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:23:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J77sX-0004mT-EO
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:23:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J77sX-0004m8-1t
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:23:21 -0500
Received: from relais.videotron.ca ([24.201.245.36])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <francisgendreau@videotron.ca>) id 1J77sW-0005Gd-Jf
	for grub-devel@gnu.org; Tue, 25 Dec 2007 06:23:20 -0500
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: text/plain; CHARSET=US-ASCII
Received: from [192.168.0.2] ([66.130.161.69]) by VL-MO-MR003.ip.videotron.ca
	(Sun Java(tm) System Messaging Server 6.3-4.01 (built Aug  3 2007;
	32bit))
	with ESMTP id <0JTL00AGLRMW1N40@VL-MO-MR003.ip.videotron.ca> for
	grub-devel@gnu.org; Tue, 25 Dec 2007 06:23:20 -0500 (EST)
From: Francis Gendreau <francisgendreau@videotron.ca>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-reply-to: <20071225110756.GA22389@thorin>
References: <1198575687.6484.25.camel@latsun.main.fg>
	<20071225110756.GA22389@thorin>
Date: Tue, 25 Dec 2007 06:23:13 -0500
Message-id: <1198581793.6484.30.camel@latsun.main.fg>
X-Mailer: Evolution 2.8.1.1 FreeBSD GNOME Team Port
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Failed to build grub2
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
X-List-Received-Date: Tue, 25 Dec 2007 11:23:23 -0000

On Tue, 2007-12-25 at 12:07 +0100, Robert Millan wrote:
> On Tue, Dec 25, 2007 at 04:41:27AM -0500, Francis Gendreau wrote:
> >             GNU assembler 2.15 [FreeBSD] 2004-05-23
> > [...]
> > gcc -Iboot/i386/pc -I./boot/i386/pc -I. -Iinclude -I./include -Wall -W
> > -DASM_FILE=1  -nostdinc -fno-builtin -m32 -MD -c -o
> > lnxboot_img-boot_i386_pc_lnxboot.o boot/i386/pc/lnxboot.S
> > lnxboot.S: Assembler messages:
> > lnxboot.S:49: Error: `0x200+data_start - data_next(%ebx,%eax)' is not a
> > valid 16 bit base/index expression
> > lnxboot.S:264: Error: `(%esi,%eax)' is not a valid 16 bit base/index
> > expression
> > lnxboot.S:265: Error: `(%edi,%eax)' is not a valid 16 bit base/index
> > expression
> > gmake: *** [lnxboot_img-boot_i386_pc_lnxboot.o] Error 1
> > 
> > I hope someone here may have a clue how to fix the problem. I ignore
> > almost everything about the Assembly language.
> 
> I don't see anything wrong in the code (`(%esi,%eax)' is indeed not a valid
> 16 bit base/index, but it AFAICT it isn't meant to be).
> 
> However, your binutils are a bit old.  Perhaps this is a bug they fixed ?
> 
> Anyway, maybe this solves the problem for you:
> 
> +       .code32
>         leal    0x200 + data_start - data_next(%ebx,%eax), %eax
> +       .code16
> 
> (please report if it does)
> 
Yes it did, thanks!

I continue to upgrade my applications, like bison, it seems to misbehave
on the normal/parser.y file on '%' character.

Have a happy year! (in advance)

Francis






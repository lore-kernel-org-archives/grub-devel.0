Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GY1Ib-0002t1-7g
	for mharc-grub-devel@gnu.org; Thu, 12 Oct 2006 10:12:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GY1IY-0002sC-Q7
	for grub-devel@gnu.org; Thu, 12 Oct 2006 10:12:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GY1IW-0002rD-TQ
	for grub-devel@gnu.org; Thu, 12 Oct 2006 10:12:34 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GY1IW-0002r0-EO
	for grub-devel@gnu.org; Thu, 12 Oct 2006 10:12:32 -0400
Received: from [212.27.42.36] (helo=smtp6-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GY1Ql-0003qT-9w
	for grub-devel@gnu.org; Thu, 12 Oct 2006 10:21:03 -0400
Received: from saphi (boi78-1-82-232-198-173.fbx.proxad.net [82.232.198.173])
	by smtp6-g19.free.fr (Postfix) with ESMTP id 52500424AD
	for <grub-devel@gnu.org>; Thu, 12 Oct 2006 16:12:31 +0200 (CEST)
Received: from gingold by saphi with local (Exim 3.36 #1 (Debian))
	id 1GY1KU-0000eA-00
	for <grub-devel@gnu.org>; Thu, 12 Oct 2006 16:14:34 +0200
Date: Thu, 12 Oct 2006 16:14:34 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061012141434.GA2483@saphi>
References: <3E68BD4534D7FC4995E20ECE949EA0C72DA674@pdsmsx412.ccr.corp.intel.com>
	<20061012082155.GB2551@saphi> <87ejtd7ovp.fsf@night.trouble.net>
	<20061012113519.GA2487@saphi> <87ac417mya.fsf@night.trouble.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87ac417mya.fsf@night.trouble.net>
User-Agent: Mutt/1.5.6+20040907i
From: Tristan Gingold <tgingold@free.fr>
Subject: Re: Grub for ia64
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
X-List-Received-Date: Thu, 12 Oct 2006 14:12:35 -0000

On Thu, Oct 12, 2006 at 02:11:57PM +0200, Johan Rydberg wrote:
> Tristan Gingold <tgingold@free.fr> writes:
> 
> >> You're telling me that EFI on your IA-64 system does not relocate the
> >> program before start executing it?  That sounds strange.
> >
> > It does relocate EFI PEI images.  Unfortunatly there is no tools to create
> > EFI PEI objects on Linux.  The gnu efi tools are kludgy: they use standard
> > gcc and ld, create an ELF image and convert it to a PEI image.  But the
> > relocations are not converted, they are simply put into the data section.
> 
> How hard would it be to write a converter ourselves, starting with
> util/i386/efi/grub-mkimage.c?  
Not that hard, but
* we'd better to have one grub-mkimage.c for all EFI targets
* working on binutils is even better.

Tristan.



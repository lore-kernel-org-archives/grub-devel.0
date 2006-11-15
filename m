Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GkGGJ-00034V-7v
	for mharc-grub-devel@gnu.org; Wed, 15 Nov 2006 03:36:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GkGGH-000343-W2
	for grub-devel@gnu.org; Wed, 15 Nov 2006 03:36:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GkGGG-00033X-BF
	for grub-devel@gnu.org; Wed, 15 Nov 2006 03:36:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GkGGG-00033T-5E
	for grub-devel@gnu.org; Wed, 15 Nov 2006 03:36:48 -0500
Received: from [212.27.42.29] (helo=smtp3-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GkGGF-0001CB-Vs
	for grub-devel@gnu.org; Wed, 15 Nov 2006 03:36:48 -0500
Received: from imp4-g19.free.fr (imp4-g19.free.fr [212.27.42.4])
	by smtp3-g19.free.fr (Postfix) with ESMTP id 2F7CD4A40B
	for <grub-devel@gnu.org>; Wed, 15 Nov 2006 09:36:46 +0100 (CET)
Received: by imp4-g19.free.fr (Postfix, from userid 33)
	id 8E62B94A6; Wed, 15 Nov 2006 09:36:45 +0100 (CET)
Received: from APuteaux-151-1-49-143.w82-124.abo.wanadoo.fr
	(APuteaux-151-1-49-143.w82-124.abo.wanadoo.fr [82.124.236.143])
	by imp4-g19.free.fr (IMP) with HTTP 
	for <tgingold@127.0.0.1>; Wed, 15 Nov 2006 09:36:45 +0100
Message-ID: <1163579805.455ad19d75469@imp4-g19.free.fr>
Date: Wed, 15 Nov 2006 09:36:45 +0100
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1163542411.12931.41.camel@basalt>
In-Reply-To: <1163542411.12931.41.camel@basalt>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 82.124.236.143
Content-Transfer-Encoding: quoted-printable
Subject: Re: multiboot2: kernel->GRUB communication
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
X-List-Received-Date: Wed, 15 Nov 2006 08:36:50 -0000

Quoting Hollis Blanchard <hollis@penguinppc.org>:

> Right now the multiboot2 spec calls for bits to be set in the kernel
> image to indicate to GRUB that various features are required or
> requested.
>
> I'm trying to come up with a cleaner way. I find all these bits very
> confusing, actually, and I think it would be more clear if we had
> something like this instead:
>
> [... multiboot header ...]
> .ascii "header_addr: 0xf00"
> .ascii "load_addr: 0x0"
> .ascii ...
> (Actually, is it even worth supporting a.out at this point? This
> particular example may be obsolete.)
I am not a big fan of having ascii addresses because it is difficult to
generate them from as and almost impossible from ld.

> Video mode information:
> .ascii "vga_mode: text"
> .ascii "columns: 80"
> .ascii "rows: 24"
Less problematic.

Tristan.



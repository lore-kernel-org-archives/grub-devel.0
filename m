Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPuxh-0001MI-Cv
	for mharc-grub-devel@gnu.org; Sun, 12 Jul 2009 05:03:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPuxe-0001Hl-Cc
	for grub-devel@gnu.org; Sun, 12 Jul 2009 05:03:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPuxZ-0001CF-8Q
	for grub-devel@gnu.org; Sun, 12 Jul 2009 05:03:05 -0400
Received: from [199.232.76.173] (port=41191 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPuxZ-0001C4-4w
	for grub-devel@gnu.org; Sun, 12 Jul 2009 05:03:01 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:42646)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MPuxX-0004YI-Em
	for grub-devel@gnu.org; Sun, 12 Jul 2009 05:03:00 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id E6F414C80D3
	for <grub-devel@gnu.org>; Sun, 12 Jul 2009 11:02:55 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id C78604C80D0
	for <grub-devel@gnu.org>; Sun, 12 Jul 2009 11:02:52 +0200 (CEST)
Message-Id: <8330AAA8-F56B-43FF-A11B-C75952FB67B3@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090710173647.GH17114@thorin>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sun, 12 Jul 2009 11:02:52 +0200
References: <4A55AE37.1060605@zetam.org> <20090710173647.GH17114@thorin>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] unused constants in i386/boot.h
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
X-List-Received-Date: Sun, 12 Jul 2009 09:03:06 -0000

> On Thu, Jul 09, 2009 at 10:45:43AM +0200, Yves Blusseau wrote:
>> <!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
>> <html>
>> <head>
>> </head>
>> <body bgcolor="#ffffff" text="#000000">
>> <div class="moz-text-flowed"
>> style="font-family: -moz-fixed; font-size: 13px;" lang="x- 
>> western">Here's
>> the patch to remove unused constants.<br>
>> The real constants used are GRUB_BOOT_MACHINE_KERNEL_ADDR and
>> GRUB_BOOT_MACHINE_KERNEL_SEG.<br>
>
> Hi,
>
> As long as boot/i386/pc/boot.S has the variables whose offset these  
> macros
> are describing, I think it's fine to keep them.
>
> Btw, please include a non-HTML version in your emails :-)
>
> -- 
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide  
> when (and
>  how) you may access your data; but nobody's threatening your  
> freedom: we
>  still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

Hi

boot/i386/pc/boot.S DON'T use this macros.

They're only defined in i386/boot.h but they are not used anywhere.  
The new name of this constants are GRUB_BOOT_MACHINE_KERNEL_ADDR and  
GRUB_BOOT_MACHINE_KERNEL_SEG.
So the GRUB_BOOT_MACHINE_KERNEL_ADDRESS and  
GRUB_BOOT_MACHINE_KERNEL_SEGMENT (see the difference with the  
constants below) constants can be definitively removed, and it's  
better to remove them to avoid confusion.

Yves Blusseau



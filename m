Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mvcry-0002un-6b
	for mharc-grub-devel@gnu.org; Wed, 07 Oct 2009 16:12:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mvcrw-0002so-HL
	for grub-devel@gnu.org; Wed, 07 Oct 2009 16:12:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mvcrr-0002op-QA
	for grub-devel@gnu.org; Wed, 07 Oct 2009 16:12:16 -0400
Received: from [199.232.76.173] (port=58793 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mvcrr-0002ob-KC
	for grub-devel@gnu.org; Wed, 07 Oct 2009 16:12:11 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:50538)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Mvcrr-0004k6-2Y
	for grub-devel@gnu.org; Wed, 07 Oct 2009 16:12:11 -0400
Received: from [85.180.29.86] (e180029086.adsl.alicedsl.de [85.180.29.86])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MMaaI-1MxGDv2ViA-008Z1K; Wed, 07 Oct 2009 22:12:09 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <OF4CC7CF7B.E25A21BD-ON86257648.006A5DC6-86257648.006AC821@ni.com>
References: <OF4CC7CF7B.E25A21BD-ON86257648.006A5DC6-86257648.006AC821@ni.com>
Content-Type: text/plain; charset="UTF-8"
Date: Wed, 07 Oct 2009 22:12:08 +0200
Message-Id: <1254946328.2818.19.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+wjCMQIOQSU33o9nvC6jbtHfKRdf3LnmR3IUl
	jxMytPnjVV08Mp292gyv/2hRJBcrBK2RfK34v7SZKLaSe3ALap
	hQfyA3QqdFhAEOyzX3SAg==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: 16-bit bootloader support?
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
X-List-Received-Date: Wed, 07 Oct 2009 20:12:17 -0000

Am Mittwoch, den 07.10.2009, 14:26 -0500 schrieb Gabe Black:
> 
> So I have a real-time OS named Pharlap that has a 16-bit bootloader
> that ends up switching to 32-bit protected mode and loads the OS.  I
> think it relies on the first sector of the partition being loaded and
> execution simply started - but in real-mode. 
> 
> Is there any way to have grub do this (legacy or grub2)?  I tried
> chainloading, but I think that may be loading it in 32-bit mode.  Any
> pointers on what code I would have to modify to create that option for
> grub? 
> 
> Any help is appreciated. 
> 

chainloader switches to real mode just before jumping to the loaded
bootsector.
But if that bootloader already loads the OS in 32bit mode then multiboot
may be an option.

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer




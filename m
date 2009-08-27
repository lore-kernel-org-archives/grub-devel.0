Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgjEm-0002Ov-Sd
	for mharc-grub-devel@gnu.org; Thu, 27 Aug 2009 13:58:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgjEl-0002O3-2v
	for grub-devel@gnu.org; Thu, 27 Aug 2009 13:58:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgjEg-0002Lf-IJ
	for grub-devel@gnu.org; Thu, 27 Aug 2009 13:58:14 -0400
Received: from [199.232.76.173] (port=47784 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgjEg-0002Lb-Cj
	for grub-devel@gnu.org; Thu, 27 Aug 2009 13:58:10 -0400
Received: from mail-px0-f176.google.com ([209.85.216.176]:38938)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MgjEf-0000xR-KM
	for grub-devel@gnu.org; Thu, 27 Aug 2009 13:58:10 -0400
Received: by pxi6 with SMTP id 6so1308607pxi.27
	for <grub-devel@gnu.org>; Thu, 27 Aug 2009 10:58:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=pFBe2qSS57JGUKDgiT1eyw/2suqEnQw3+6WqFe2lqqY=;
	b=vjsXtwqCTCEuMr9U/Q5/1rS2hjwupt3rsW1RIGKQwnicux5VQMB4cx/al86DAzSAcf
	bJ1jfeYvxhLE16Oakfdi2980QMy7ePUk0+qHWZBjJp2GDtzYxS3s/Kf7WpGFuNeQDV3k
	BSfQ+yAT0C9rOqKyRz7H6yeNbE5r3mew13JfQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=JBuJPb8a7SgTxRT4nex2ccL0gcARYwFwaMJWS8upbZpsHFc4GSNJAjMZRPStBpdkW1
	tFfNoC+7xk3vQ1d0dElqmbjbckqE5aXuHbwHNvCNebDiMKNHRbXcMV+VzuUbefmz0eFl
	nPF4xuyz9wcbKi5xm42lFMqc+RXV6Wcl8dNp0=
MIME-Version: 1.0
Received: by 10.140.172.20 with SMTP id u20mr17666rve.276.1251395879716; Thu, 
	27 Aug 2009 10:57:59 -0700 (PDT)
In-Reply-To: <ca0f59980908170722n2a9c046n72cdc1ec5fca3357@mail.gmail.com>
References: <ca0f59980908160303w22408389u274716602545cba5@mail.gmail.com>
	<d7ead6de0908170622m9051a68k92003112e1278c63@mail.gmail.com>
	<ca0f59980908170722n2a9c046n72cdc1ec5fca3357@mail.gmail.com>
Date: Fri, 28 Aug 2009 01:57:59 +0800
Message-ID: <ca0f59980908271057s16bea024tb896b420da949943@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] FB driver for OLPC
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
X-List-Received-Date: Thu, 27 Aug 2009 17:58:15 -0000

Hi,

Update:

Extends the driver to support powerpc-ieee1275. It's quite similar to
i386-ieee1275, but it uses 8-bit indexed color instead of 16-bit
color.

I use the following command to generate grub.elf:

grub-mkimage -d . -m memdisk -o grub.elf minicmd cpio memdisk normal
sh ls ofw_fb font gfxterm

memdisk contains ascii.pf2 and grub.cfg:

set menu_color_normal=cyan/blue
set menu_color_highlight=white/blue
loadfont /boot/grub/ascii.pf2
terminal_output.gfxterm

menuentry "halt"  {
  halt
}

Tested ok on the following platform:

OLPC (i386-ieee1275)
OpenBIOS (powerpc-ieee1275)
PPC Mac Mini (powerpc-ieee1275)

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/



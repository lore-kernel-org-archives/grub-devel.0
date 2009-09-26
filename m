Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrTTe-0006De-I1
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 05:22:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrTTd-0006DQ-EL
	for grub-devel@gnu.org; Sat, 26 Sep 2009 05:22:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrTTY-0006D5-KP
	for grub-devel@gnu.org; Sat, 26 Sep 2009 05:22:00 -0400
Received: from [199.232.76.173] (port=59006 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrTTY-0006Cx-Dg
	for grub-devel@gnu.org; Sat, 26 Sep 2009 05:21:56 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:57793)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MrTTX-0006Dg-TI
	for grub-devel@gnu.org; Sat, 26 Sep 2009 05:21:56 -0400
Received: from [85.180.53.161] (e180053161.adsl.alicedsl.de [85.180.53.161])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MPZs9-1MmmVX0NmL-004Tcu; Sat, 26 Sep 2009 11:21:54 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ad2655cb0909251425p5cce9ca1s9c1d3e526c673796@mail.gmail.com>
References: <ad2655cb0909251407tfa31a95sd5c05f07b6b6aa04@mail.gmail.com>
	<alpine.GSO.2.00.0909251410330.1162@oretfbsg.Jrfg.Fha.PBZ>
	<ad2655cb0909251425p5cce9ca1s9c1d3e526c673796@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Sat, 26 Sep 2009 11:21:53 +0200
Message-Id: <1253956913.2804.11.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+XQ55AVExqQgEp4gJT8qpld/E3lU4yJzUva/H
	XcKprZcpXmGz3cF00GLH361SP02y/vn86DYqprHC52TVtd2L4m
	agr2+WzEWiaQ4h6xplGnQ==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: 16bit x86 assembler/disassembler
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
X-List-Received-Date: Sat, 26 Sep 2009 09:22:01 -0000

Am Freitag, den 25.09.2009, 22:25 +0100 schrieb James Courtier-Dutton:
> 2009/9/25 Seth Goldberg <Seth.Goldberg@sun.com>:
> > Hi,
> >
> >  gas supports 16-bit code with .code16 directives.  What are you trying to
> > do?
> >
> 
> I would like to have some .c code, compile it into 16-bit x86 code. I
> then want to look at the resulting 16-bit x86 code with a
> disassembler.

This is totally off topic to this list.
If you want to see what asm code gcc generates just use gcc with -S
option and the asm code gets stored in an .s file

Debian has x86dis packaged, which seems to be an x86 disassembler.

But please don't continue that topic on this list.
Search another place to get help, this has absolutely nothing to do with
GRUB specific development.

-- 
Felix Zielcke
Proud Debian Maintainer




Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0w7b-0002nt-Rg
	for mharc-grub-devel@gnu.org; Tue, 27 May 2008 06:09:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0w7Z-0002nj-76
	for grub-devel@gnu.org; Tue, 27 May 2008 06:09:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0w7Y-0002nX-I6
	for grub-devel@gnu.org; Tue, 27 May 2008 06:09:32 -0400
Received: from [199.232.76.173] (port=53798 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0w7Y-0002nU-8s
	for grub-devel@gnu.org; Tue, 27 May 2008 06:09:32 -0400
Received: from mta11.charter.net ([216.33.127.80]:52511)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K0w7X-0005aW-Tl
	for grub-devel@gnu.org; Tue, 27 May 2008 06:09:32 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta11.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080527100923.YDOU5653.mta11.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Tue, 27 May 2008 06:09:23 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080527100923.WGTC3194.aarprv06.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Tue, 27 May 2008 06:09:23 -0400
Message-ID: <483BDDD2.1010608@isaac.cedarswampstudios.org>
Date: Tue, 27 May 2008 06:09:22 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>	<48398A66.5010902@isaac.cedarswampstudios.org>	<ca0f59980805250944h31c183a6lfe0cbb09007b6aa9@mail.gmail.com>	<483ABA62.6080308@isaac.cedarswampstudios.org>	<ca0f59980805260723r12e3b828y7a45b89c48786fe7@mail.gmail.com>	<483B0B53.1090001@isaac.cedarswampstudios.org>
	<ca0f59980805261243k5a4baf59m61d6b8539bcc4c64@mail.gmail.com>
In-Reply-To: <ca0f59980805261243k5a4baf59m61d6b8539bcc4c64@mail.gmail.com>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 8bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: x86_64 EFI support for grub2 ?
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
X-List-Received-Date: Tue, 27 May 2008 10:09:33 -0000

Bean wrote:
> BTW, you can check out the firmware info in "About rEFIt" icon in the
> refit boot menu. Here is my info:
> 
> EFI Revision 1.10
> Platform: x86_64 (64 bit)
> Firmware: Apple 1.10
> 
> I guess your firmware is 32-bit, even though the cpu is 64-bit.

Dunno.  All my rEFIt says about itself of substance in that "About 
rEFIt" is that it's version 0.9.  Is yours one of those newer ("Santa 
Rosa") MacBooks that require at least refit 0.10? (I think it's because 
those firmwares require 64-bit EFI image)

[rEFIt] "Version 0.10 (June 14, 2007):
     * Supports the new “Santa Rosa” generation of MacBook Pro models.
     * All binaries built as “fat” 32-bit and 64-bit. (May not work on 
non-Apple EFI firmwares.)" http://refit.sourceforge.net/history.html

But we (GRUB) aren't refit -- we just need to know that we can't use 
that kind of multi-arch image to support all x86 and x86-64 EFI platforms.

-Isaac



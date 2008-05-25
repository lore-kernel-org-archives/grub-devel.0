Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0ITF-0003ju-81
	for mharc-grub-devel@gnu.org; Sun, 25 May 2008 11:49:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0ITD-0003jn-Fb
	for grub-devel@gnu.org; Sun, 25 May 2008 11:49:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0ITC-0003jR-KV
	for grub-devel@gnu.org; Sun, 25 May 2008 11:49:15 -0400
Received: from [199.232.76.173] (port=50207 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0ITC-0003jN-I0
	for grub-devel@gnu.org; Sun, 25 May 2008 11:49:14 -0400
Received: from mta31.charter.net ([216.33.127.82]:54249)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K0ITC-0006Wx-BM
	for grub-devel@gnu.org; Sun, 25 May 2008 11:49:14 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080525154904.IZMI2641.mta31.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Sun, 25 May 2008 11:49:04 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080525154904.MHSS3194.aarprv06.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Sun, 25 May 2008 11:49:04 -0400
Message-ID: <48398A66.5010902@isaac.cedarswampstudios.org>
Date: Sun, 25 May 2008 11:48:54 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
In-Reply-To: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Sun, 25 May 2008 15:49:15 -0000

Bean wrote:
> Hi,
> 
> I just wonder if anybody is working on x86_64 EFI support ? If none,
> I'd like to add it soon, as it's essential for grub2 to work with
> Apple's 64-bit Intel Mac.

not me, but I'll help you test it, as I have one of those machines 
(currently I'm using a nearly-a-year-old CVS version of grub2 in Apple's 
emulated BIOS mode, rather than using the EFI support which didn't work 
for me at the time).
Is it essential -- or does building an x86 EFI binary work just as well?
(oh, since I'm running a 32-bit Linux on my 64-bit machine right now, 
I'm not sure if I'll actually be a useful tester?)

> BTW, I notice that grub-mkimage for efi convert elf to efi internally,
> how about use the gnu-efi tool chain, this could make it more portable
> between ia32 and x86_64.

Is its license sufficiently compatible?  Is it maintained sufficiently 
(or else, can we take on some of the maintainership burden?)

-Isaac



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0ceB-0005rE-2z
	for mharc-grub-devel@gnu.org; Mon, 26 May 2008 09:21:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0ce8-0005qp-OX
	for grub-devel@gnu.org; Mon, 26 May 2008 09:21:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0ce7-0005qY-66
	for grub-devel@gnu.org; Mon, 26 May 2008 09:21:51 -0400
Received: from [199.232.76.173] (port=59450 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0ce7-0005qV-0j
	for grub-devel@gnu.org; Mon, 26 May 2008 09:21:51 -0400
Received: from mta11.charter.net ([216.33.127.80]:52339)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K0ce7-0004FG-11
	for grub-devel@gnu.org; Mon, 26 May 2008 09:21:51 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta11.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080526132150.HKNV5653.mta11.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Mon, 26 May 2008 09:21:50 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080526132150.NGAY4495.aarprv04.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Mon, 26 May 2008 09:21:50 -0400
Message-ID: <483AB96E.2030807@isaac.cedarswampstudios.org>
Date: Mon, 26 May 2008 09:21:50 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>	<48398A66.5010902@isaac.cedarswampstudios.org>
	<ca0f59980805250929y44fb4930kd3e7d99285ad3eb9@mail.gmail.com>
In-Reply-To: <ca0f59980805250929y44fb4930kd3e7d99285ad3eb9@mail.gmail.com>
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
X-List-Received-Date: Mon, 26 May 2008 13:21:52 -0000

Bean wrote:
>>> BTW, I notice that grub-mkimage for efi convert elf to efi internally,
>>> how about use the gnu-efi tool chain, this could make it more portable
>>> between ia32 and x86_64.
>> Is its license sufficiently compatible?  Is it maintained sufficiently (or
>> else, can we take on some of the maintainership burden?)
> 
> I'm no expert on license, but it's a shared library, we only need to
> use its interface, I guess this should be ok.

if it's GPL version 2 (but not 3) then it's probably incompatible, for 
example, if it's shared library.



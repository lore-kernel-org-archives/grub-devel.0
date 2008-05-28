Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1MWP-0008DL-Ko
	for mharc-grub-devel@gnu.org; Wed, 28 May 2008 10:20:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1MWN-0008Cw-QJ
	for grub-devel@gnu.org; Wed, 28 May 2008 10:20:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1MWN-0008CX-4E
	for grub-devel@gnu.org; Wed, 28 May 2008 10:20:55 -0400
Received: from [199.232.76.173] (port=40800 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1MWN-0008CT-0e
	for grub-devel@gnu.org; Wed, 28 May 2008 10:20:55 -0400
Received: from aybabtu.com ([69.60.117.155]:52622)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K1MWN-0005qO-4X
	for grub-devel@gnu.org; Wed, 28 May 2008 10:20:55 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1K1MW5-0006t4-Bc; Wed, 28 May 2008 16:20:40 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1K1MVv-0007OX-0b; Wed, 28 May 2008 16:20:27 +0200
Date: Wed, 28 May 2008 16:20:27 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080528142026.GJ26495@thorin>
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Tristan Gingold <tgingold@free.fr>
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
X-List-Received-Date: Wed, 28 May 2008 14:20:56 -0000

On Sun, May 25, 2008 at 07:32:27PM +0800, Bean wrote:
> Hi,
> 
> I just wonder if anybody is working on x86_64 EFI support ? If none,
> I'd like to add it soon, as it's essential for grub2 to work with
> Apple's 64-bit Intel Mac.
> 
> BTW, I notice that grub-mkimage for efi convert elf to efi internally,
> how about use the gnu-efi tool chain, this could make it more portable
> between ia32 and x86_64.

How about ia64?  Does the situation improve there?  Tristan Gingold (CCed)
was in the process of merging his ia64 port of GRUB, and toolchain support
for ia64-PE was one of the stumbling blocks.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)



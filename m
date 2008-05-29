Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1eg5-0007AL-SR
	for mharc-grub-devel@gnu.org; Thu, 29 May 2008 05:44:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1eg4-0007A9-9E
	for grub-devel@gnu.org; Thu, 29 May 2008 05:44:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1eg1-00079E-MJ
	for grub-devel@gnu.org; Thu, 29 May 2008 05:44:06 -0400
Received: from [199.232.76.173] (port=40875 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1eg1-000796-6t
	for grub-devel@gnu.org; Thu, 29 May 2008 05:44:05 -0400
Received: from aybabtu.com ([69.60.117.155]:57473)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K1eg0-0001RC-QK
	for grub-devel@gnu.org; Thu, 29 May 2008 05:44:04 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K1efg-0000lF-IO
	for grub-devel@gnu.org; Thu, 29 May 2008 11:43:45 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K1efh-0007HR-TF
	for grub-devel@gnu.org; Thu, 29 May 2008 11:43:45 +0200
Date: Thu, 29 May 2008 11:43:45 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080529094345.GA27809@thorin>
References: <ca0f59980805282252p1a2bbfd7w35c0a18f8a707de4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980805282252p1a2bbfd7w35c0a18f8a707de4@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] x86_64 EFI support for grub2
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
X-List-Received-Date: Thu, 29 May 2008 09:44:08 -0000

On Thu, May 29, 2008 at 01:52:15PM +0800, Bean wrote:
> +
> +COMMON_ASFLAGS = -nostdinc -fno-builtin -m64
> +COMMON_CFLAGS = -fno-builtin -m64
> +COMMON_LDFLAGS = -melf_x86_64 -nostdlib

How much does this file differ from its i386 version?  If it's just a few
flags, we could solve this with variables passed on from the caller.

> +	normal/script.c normal/x86_64/setjmp.S normal/color.c

... and #ifdefs in normal/i386/setjmp.S and the like?

Maintaining so many duplicated stuff in *.rmk is starting to become a PITA
(not that I know of any good solution for that ... :-/)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)



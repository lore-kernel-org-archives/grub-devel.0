Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaTFa-0004zi-3Z
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 07:41:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaTFX-0004yy-Pf
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:41:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaTFT-0004xK-25
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:41:11 -0400
Received: from [199.232.76.173] (port=59884 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaTFS-0004xC-QY
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:41:06 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45747 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MaTFS-00065m-7s
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:41:06 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaTFP-0001Ev-Va
	for grub-devel@gnu.org; Mon, 10 Aug 2009 13:41:04 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaTFP-0002ZB-DR
	for grub-devel@gnu.org; Mon, 10 Aug 2009 13:41:03 +0200
Date: Mon, 10 Aug 2009 13:41:03 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090810114103.GG9344@thorin>
References: <A0F6CD8D-6607-43E6-8299-4F7B8045F47A@zetam.org>
	<ca0f59980908080744v688846e4sa81881ec7cded995@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980908080744v688846e4sa81881ec7cded995@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Report: compil error on OSX for target=i386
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
X-List-Received-Date: Mon, 10 Aug 2009 11:41:12 -0000

On Sat, Aug 08, 2009 at 10:44:25PM +0800, Bean wrote:
> Hi,
> 
> I also encounter this problem with apple gcc 4.0, the fix is to replace:
> 
> asm volatile ("jmp *%2" : : "b" (0), "S" (real_mode_mem), "g"
> (params->code32_start));
> 
> With:
>   asm volatile ("movl %0, %%ecx" : : "m" (params->code32_start));
>   asm volatile ("movl %0, %%esi" : : "m" (real_mode_mem));
> 
>   asm volatile ("xorl %%ebx, %%ebx" : : );
>   asm volatile ("jmp *%%ecx" : : );

I think I did precisely the opposite change a while ago, with the purpose of
general cleanup (to make it more compact and avoid generating unnecessary
instructions).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GmezR-00027C-ED
	for mharc-grub-devel@gnu.org; Tue, 21 Nov 2006 18:25:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GmezQ-00024U-3t
	for grub-devel@gnu.org; Tue, 21 Nov 2006 18:25:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GmezO-0001zp-5t
	for grub-devel@gnu.org; Tue, 21 Nov 2006 18:25:19 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GmezO-0001zV-1i
	for grub-devel@gnu.org; Tue, 21 Nov 2006 18:25:18 -0500
Received: from [192.18.98.34] (helo=brmea-mail-3.sun.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GmezN-0006tv-AP
	for grub-devel@gnu.org; Tue, 21 Nov 2006 18:25:17 -0500
Received: from jurassic.eng.sun.com ([129.146.106.31])
	by brmea-mail-3.sun.com (8.13.6+Sun/8.12.9) with ESMTP id
	kALNPF5V027283; Tue, 21 Nov 2006 16:25:15 -0700 (MST)
Received: from [192.9.61.60] (punchin-josephb.SFBay.Sun.COM [192.9.61.60])
	by jurassic.eng.sun.com (8.13.8+Sun/8.13.8) with ESMTP id
	kALNPE8L148475; Tue, 21 Nov 2006 15:25:14 -0800 (PST)
Message-ID: <45638ACC.3030000@sun.com>
Date: Tue, 21 Nov 2006 15:25:00 -0800
From: Joe Bonasera <joe.bonasera@sun.com>
User-Agent: Thunderbird 1.5.0.5 (X11/20060925)
MIME-Version: 1.0
To: Hollis Blanchard <hollis@penguinppc.org>
References: <1163802029.20484.53.camel@basalt> <456252C2.1060101@sun.com>
	<1164124878.29331.17.camel@basalt>
In-Reply-To: <1164124878.29331.17.camel@basalt>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Cc: The development of GRUB 2 <grub-devel@gnu.org>, jan.setje-eilers@sun.com
Subject: Re: OpenSolaris and multiboot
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
X-List-Received-Date: Tue, 21 Nov 2006 23:25:20 -0000

Hollis Blanchard wrote:

> 
> GRUB2's 'multiboot' command will load ELF64 files, so the "a.out hack"
> shouldn't be necessary for you in the future.

That's fine and will let us delete a small amount of code from both
the kernel startup sequence and the tools used to build kernel.

Just to be clear. For grub2 on x86, will it be true that there is only
a single grub2 binary that understands both elf32 and elf64?
Would the different tags i86-pc vs x86_64 (if any) be determined by
knowing if which type elf gets loaded?

Joe




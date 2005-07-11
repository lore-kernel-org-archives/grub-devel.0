Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DryJ9-00059H-Il
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2005 09:26:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DryJ5-00056R-G3
	for grub-devel@gnu.org; Mon, 11 Jul 2005 09:26:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DryIz-00052G-Ce
	for grub-devel@gnu.org; Mon, 11 Jul 2005 09:26:42 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DryIy-0004qY-LJ
	for grub-devel@gnu.org; Mon, 11 Jul 2005 09:26:40 -0400
Received: from [130.104.239.239] (helo=sprbodj.inma.ucl.ac.be)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DryAK-0007n3-0l
	for grub-devel@gnu.org; Mon, 11 Jul 2005 09:17:44 -0400
Received: from [130.104.239.234] (pc-babaorom.inma.ucl.ac.be [130.104.239.234])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id D073E19C8119
	for <grub-devel@gnu.org>; Mon, 11 Jul 2005 15:09:58 +0200 (CEST)
Message-ID: <42D26FA4.3010907@inma.ucl.ac.be>
Date: Mon, 11 Jul 2005 15:09:56 +0200
From: Vincent Guffens <guffens@inma.ucl.ac.be>
User-Agent: Mozilla/4.0 (compatible; MSIE 6.0; Windows NT 5.1)
X-Accept-Language: en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr>
In-Reply-To: <42D26452.3010706@yahoo.fr>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-ucl-inma-MailScanner-Information: Please contact the ISP for more information
X-ucl-inma-MailScanner: Found to be clean
X-MailScanner-From: guffens@inma.ucl.ac.be
Subject: Re: [PATCH] Huge changes in mm.c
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
X-List-Received-Date: Mon, 11 Jul 2005 13:26:49 -0000

Vincent Pelletier wrote:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
> 
> Hi.
> 
> In my attempt to port grub 2 to usparc, I had big problems with all the
> memory allocation things, so I decided to rewrite the functions after
> reading them (I wasn't able to understand at all 20% of the code).
> 
> Some comments :
> It *seems* that before the alloc'ed chunks weren't linked any more with
> other chunks. Now all the chunks of a region are part of the same ring.
> Chunks were allocated from the end of the memory to the beginning, I
> kept this behaviour.

 From what I understood by reading the sources, the allocated chunks 
were not linked to other free chunks as you can easily recover the 
header of such an allocated memory chunk by using the pointer returned 
by the malloc function. This is simply p-1. It is not possible to free 
an allocated region without that pointer anyway as it is not possible to 
know if someone is still using that memory region. It must be released 
by the one who called the malloc.

> It *seems* that the chunk headers were "forgotten" in the malloc
> process, which led to my problems on usparc : a chunk was overwriting
> the header of the previous one. It's now fixed.

Maybe it is specific of that architecture. The function grub_malloc 
calls grub_memalign (0, size). Then the size is converted in blocks with

grub_size_t n = ((size + GRUB_MM_ALIGN - 1) >> GRUB_MM_ALIGN_LOG2) + 1;

which adds the extra block for the header. Which headers were 
overwritten exactly, I spent quite some time on that code and I couldn't 
see any problem except for the "grub free magic is broken" problem but 
off course it was not with that architecture in mind.

-- 
				Vincent Guffens
				PhD Student UCL/CESAME
				tel:   +32 10 47 80 30
Value your freedom, or you will lose it, teaches history.
"Don't bother us with politics," respond those who don't want to learn.
	      	-- Richard M. Stallman



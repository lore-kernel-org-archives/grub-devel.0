Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CUhoe-0007K9-Ra
	for mharc-grub-devel@gnu.org; Thu, 18 Nov 2004 03:38:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CUhod-0007Jt-Ay
	for grub-devel@gnu.org; Thu, 18 Nov 2004 03:38:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CUhoc-0007Jh-SJ
	for grub-devel@gnu.org; Thu, 18 Nov 2004 03:38:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CUhoc-0007Je-Lf
	for grub-devel@gnu.org; Thu, 18 Nov 2004 03:38:54 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CUhfg-0005hJ-HI
	for grub-devel@gnu.org; Thu, 18 Nov 2004 03:29:40 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id D0859B2DA
	for <grub-devel@gnu.org>; Thu, 18 Nov 2004 09:13:10 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 11926-10 for <grub-devel@gnu.org>;
	Thu, 18 Nov 2004 09:13:09 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 5EAD9B23F
	for <grub-devel@gnu.org>; Thu, 18 Nov 2004 09:13:09 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 288A5C045
	for <grub-devel@gnu.org>; Thu, 18 Nov 2004 09:13:09 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87actg8ehq.fsf@marco.marco-g.com>
	<FDD576B7-3914-11D9-99D3-000A95A0560C@penguinppc.org>
	<0BEA3051-3920-11D9-99D3-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 18 Nov 2004 08:13:16 +0000
In-Reply-To: <0BEA3051-3920-11D9-99D3-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Wed, 17 Nov 2004 23:09:38 -0600")
Message-ID: <87sm774lsz.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Partition modules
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
X-List-Received-Date: Thu, 18 Nov 2004 08:38:55 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Nov 17, 2004, at 9:50 PM, Hollis Blanchard wrote:
>>
>> I'm seeing a crash on both briQ and my G3, so I'm sprinkling printfs
>> now...
>
> This incremental patch fixes rescue mode "ls" on both systems. I guess
> the patch you sent works on Amiga... pffft. :)

I will fix this in my tree.

Thanks,
Marco




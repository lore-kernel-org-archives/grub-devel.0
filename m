Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CxQqY-00061E-6D
	for mharc-grub-devel@gnu.org; Sat, 05 Feb 2005 09:23:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CxQqL-0005ut-7C
	for grub-devel@gnu.org; Sat, 05 Feb 2005 09:23:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CxQqE-0005sa-7g
	for grub-devel@gnu.org; Sat, 05 Feb 2005 09:23:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CxQqB-0005mV-Nt
	for grub-devel@gnu.org; Sat, 05 Feb 2005 09:23:16 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CxQdJ-0002fG-MC
	for grub-devel@gnu.org; Sat, 05 Feb 2005 09:09:57 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 9419F83BF
	for <grub-devel@gnu.org>; Sat,  5 Feb 2005 15:07:37 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 28534-07 for <grub-devel@gnu.org>;
	Sat,  5 Feb 2005 15:07:36 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id AB6EF82CF
	for <grub-devel@gnu.org>; Sat,  5 Feb 2005 15:07:36 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 690ACC045
	for <grub-devel@gnu.org>; Sat,  5 Feb 2005 15:07:36 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87k6po3u97.fsf@marco.marco-g.com>
	<200502042338.46833.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 05 Feb 2005 14:07:39 +0000
In-Reply-To: <200502042338.46833.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Fri, 4 Feb 2005 23:38:46 +0100")
Message-ID: <87sm4bqevo.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Slow disk access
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
X-List-Received-Date: Sat, 05 Feb 2005 14:23:26 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Friday 04 February 2005 22:11, Marco Gerards wrote:
>> The disk access on GRUB 2 is terribly slow.  At first I thought it
>> was only a problem on the PPC, but it is also showing up in grub-emu
>> and I guess on the PC as well.  You can notice the problem when
>> reading in big files, like a big kernel.  Reading in a 20MB files
>> takes 17 seconds.
>
> I don't see such a problem with grub-emu on PC. I tested the current CVS 
> version. I made a hard disk image with ext2, put a 20MB file on it and 
> run "cat (hd0,0)/foo" with the output of cat disabled (I modified the 
> code). It took about 2 seconds on my laptop. Since my disk is really 
> slow, I think this is normal. I did this test after I "cat" two ISO 
> image files to /dev/null to flush the cache of the hard disk image.

Interesting, I will try this too or see how it differs from my test
code.

> So I guess it is specific to PowerPC.

The grub-emu test was on the PC.

Thanks a lot for testing this.  I guess the problem is even more
complex than I thought at first.

Thanks,
Marco




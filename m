Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CEAvc-0007XT-NF
	for mharc-grub-devel@gnu.org; Sun, 03 Oct 2004 14:17:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CEAvb-0007V8-56
	for grub-devel@gnu.org; Sun, 03 Oct 2004 14:17:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CEAva-0007UX-LD
	for grub-devel@gnu.org; Sun, 03 Oct 2004 14:17:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CEAva-0007UQ-IY
	for grub-devel@gnu.org; Sun, 03 Oct 2004 14:17:46 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CEAoo-0001Jy-Vh
	for grub-devel@gnu.org; Sun, 03 Oct 2004 14:10:47 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 5D96884DC
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 20:10:28 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 02512-03 for <grub-devel@gnu.org>;
	Sun,  3 Oct 2004 20:10:24 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 7EB1B8279
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 20:10:24 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 432C4C045
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 20:10:24 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <Pine.LNX.4.44.0410012051570.11723-100000@localhost.localdomain>
	<87oejkf974.fsf@marco.marco-g.com>
	<68697116-1564-11D9-8D2A-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 03 Oct 2004 18:10:36 +0000
In-Reply-To: <68697116-1564-11D9-8D2A-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Sun, 3 Oct 2004 12:48:17 -0500")
Message-ID: <87zn33ekpv.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] support SCSI disks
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
X-List-Received-Date: Sun, 03 Oct 2004 18:17:47 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Oct 3, 2004, at 4:21 AM, Marco Gerards wrote:
>>
>> Isn't it possible to make this a bit more generic?  So not iterating
>> over only scsi but also over `ide' when it is available, for example?
>> That way it is more likely the code will work on other machines as
>> well.
>
> A given SCSI device could be either a byte-oriented tape or a
> block-oriented disk. However, I do not believe that the ATA protocol
> allows you to read a single byte, so ATA tape drives must implement
> blocking in the hardware. In other words, it is not possible to have
> both block- and byte-oriented device nodes representing an ATA
> device. That is probably why I have never seen an IDE/ATA "tape" node
> in a device tree.

I never mentioned tapes...  All I currently care about are block
devices.

> If a system does turn up later in which some additional searching is
> needed, the problem can be resolved then. For now, my preference is
> not to write and maintain code that isn't needed, as unneeded code can
> only cause bugs.

What I mean is not writing unneeded code, just making it a bit more
generic.  For example scan from all the childs of aliases for block
devices.  In your case scsi/foo will show up.

Thanks,
Marco




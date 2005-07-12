Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsNIe-0005wM-1J
	for mharc-grub-devel@gnu.org; Tue, 12 Jul 2005 12:08:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DsNIc-0005ul-EM
	for grub-devel@gnu.org; Tue, 12 Jul 2005 12:07:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsNIa-0005tT-Cm
	for grub-devel@gnu.org; Tue, 12 Jul 2005 12:07:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DsNGM-0004XR-Lf
	for grub-devel@gnu.org; Tue, 12 Jul 2005 12:05:38 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DsN5y-0001q9-Ur
	for grub-devel@gnu.org; Tue, 12 Jul 2005 11:54:55 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 2E1628BD1
	for <grub-devel@gnu.org>; Tue, 12 Jul 2005 17:47:01 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 13595-04 for <grub-devel@gnu.org>;
	Tue, 12 Jul 2005 16:53:22 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id BB02F8BCB
	for <grub-devel@gnu.org>; Tue, 12 Jul 2005 17:46:58 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 8CE08C046
	for <grub-devel@gnu.org>; Tue, 12 Jul 2005 17:46:58 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr> <200507121258.40668.okuji@enbug.org>
	<42D3B827.4090103@yahoo.fr> <87hdf0p4jy.fsf@student.han.nl>
	<42D3C877.3040607@yahoo.fr>
	<5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 12 Jul 2005 17:46:59 +0200
In-Reply-To: <5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 12 Jul 2005 10:12:32 -0500")
Message-ID: <877jfwowlo.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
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
X-List-Received-Date: Tue, 12 Jul 2005 16:07:58 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Jul 12, 2005, at 8:41 AM, Vincent Pelletier wrote:
>>
>> Marco Gerards wrote:
>>> So with this change all problems are fixed?  In that case this patch
>>> needs to be committed.
>>
>> No I can read files from an ext2 partition on sparc64.
>> What's the next step ? :) Loading modules ? I don't know exactly how to
>> make a disk bootable, but I think I'll keep net boot for now.
>
> In that case I would post the full patch for review now.
>
> The PowerPC port lived for a long time without module support
> (although this was extremely awkward), so once your patch is fixed up
> it can be committed...

Right :)

So the next step would be a linux loader and relocation support.

--
Marco




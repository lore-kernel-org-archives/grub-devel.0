Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EZYIp-0007A4-C4
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2005 13:34:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EZYIl-00077m-B0
	for grub-devel@gnu.org; Tue, 08 Nov 2005 13:34:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EZYIi-00076f-V8
	for grub-devel@gnu.org; Tue, 08 Nov 2005 13:34:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EZYIg-00076I-CX
	for grub-devel@gnu.org; Tue, 08 Nov 2005 13:34:30 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EZYIg-0004KM-DS
	for grub-devel@gnu.org; Tue, 08 Nov 2005 13:34:30 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 43E1D8589
	for <grub-devel@gnu.org>; Tue,  8 Nov 2005 19:34:28 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 16754-10 for <grub-devel@gnu.org>;
	Tue,  8 Nov 2005 19:34:27 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 8FB4B820B
	for <grub-devel@gnu.org>; Tue,  8 Nov 2005 19:34:27 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 61DCAC045
	for <grub-devel@gnu.org>; Tue,  8 Nov 2005 19:34:27 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <28ec5adc7b401784d274908e3a641565@penguinppc.org>
	<a6265da20511081028n572d870t4c6e3827cef635cf@mail.gmail.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 08 Nov 2005 19:34:28 +0100
In-Reply-To: <a6265da20511081028n572d870t4c6e3827cef635cf@mail.gmail.com>
	(Dennis Clarke's message of "Tue, 8 Nov 2005 13:28:58 -0500")
Message-ID: <87fyq7j8ej.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [ppc patch] fix line-wrapping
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
X-List-Received-Date: Tue, 08 Nov 2005 18:34:36 -0000

Dennis Clarke <blastwave@gmail.com> writes:

> On 11/7/05, Hollis Blanchard <hollis@penguinppc.org> wrote:
>> This patch fixes the line-wrapping problems we've been having on PPC. I
>> rearranged grub_ofconsole_getwh() slightly to avoid excessive
>> indentation. I will apply soon unless people criticize my ChangeLog
>> entry. ;)
>
> Well I don't like it for .. for .. I don't why!   Its the wrong color !
>
>   :-)
>
> Thanks for the update.  I look forward to the next build of GRUB2 on
> my Genesi ODW unit here.  I am still looking over my "stuff" for
> getting the GRUB2 menu to look nice with old fashioned line drawing
> chars.

The problem with this that it is easy to fix, but hard to fix the
right way...  So if you fix it, please be careful if it does not break
something else.

--
Marco




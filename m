Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DubIM-0008Cq-7d
	for mharc-grub-devel@gnu.org; Mon, 18 Jul 2005 15:28:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DubIK-0008C7-LP
	for grub-devel@gnu.org; Mon, 18 Jul 2005 15:28:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DubII-0008BR-PQ
	for grub-devel@gnu.org; Mon, 18 Jul 2005 15:28:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DubHG-0007cw-4d
	for grub-devel@gnu.org; Mon, 18 Jul 2005 15:27:46 -0400
Received: from [204.127.202.55] (helo=sccrmhc11.comcast.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Duaz6-00010L-Np
	for grub-devel@gnu.org; Mon, 18 Jul 2005 15:09:00 -0400
Received: from [192.168.1.102]
	(c-24-61-140-138.hsd1.ma.comcast.net[24.61.140.138])
	by comcast.net (sccrmhc11) with SMTP
	id <2005071818593601100qeri5e>; Mon, 18 Jul 2005 18:59:41 +0000
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <8764v8owui.fsf@student.han.nl>
References: <42D26452.3010706@yahoo.fr> <200507121258.40668.okuji@enbug.org>
	<42D3B827.4090103@yahoo.fr> <87hdf0p4jy.fsf@student.han.nl>
	<42D3C877.3040607@yahoo.fr>
	<5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org>
	<877jfwowlo.fsf@student.han.nl> <42D41013.4040601@yahoo.fr>
	<d27594e0ba2eaadbd0015b792c7a1bc5@penguinppc.org>
	<87k6juadlg.fsf@student.han.nl>
	<7f2f3597952c64ba8bb70f54ca34379f@penguinppc.org>
	<8764v8owui.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <13710a02b8c96236788b564660c2faa3@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 18 Jul 2005 14:59:33 -0400
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
Subject: Re: common ieee1275 code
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
X-List-Received-Date: Mon, 18 Jul 2005 19:28:52 -0000

On Jul 18, 2005, at 1:19 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> I did update the patch slightly (attached). If this is acceptable,
>> please check in the patch for me, as I will be travelling for a couple
>> weeks and it will be difficult to work on GRUB during this time. If it
>> is not acceptable, please fix it for me. :)
>
> ...
>
>> 2005-07-13  Hollis Blanchard  <hollis@penguinppc.org>
>>
>>          * include/grub/powerpc/ieee1275/ieee1275.h: Move ...
>>          * include/grub/ieee1275/ieee1275.h: ... to here.  All users
>> updated.
>
> This new file does not exist in your patch.  Can you please send it to
> me or tell me how to reproduce it?

Unfortunately I can't get at it right now. :/

It was mostly a straight move, but some of the prototypes needed 
updating... I don't remember, there may have been a few other small 
changes.

-Hollis




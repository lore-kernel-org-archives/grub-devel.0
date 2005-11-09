Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EZvRr-0007N0-W3
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2005 14:17:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EZvRq-0007Lw-8Y
	for grub-devel@gnu.org; Wed, 09 Nov 2005 14:17:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EZvRo-0007Lj-Mb
	for grub-devel@gnu.org; Wed, 09 Nov 2005 14:17:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EZvRo-0007Lg-KL
	for grub-devel@gnu.org; Wed, 09 Nov 2005 14:17:28 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EZvRo-00051F-JD
	for grub-devel@gnu.org; Wed, 09 Nov 2005 14:17:28 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id D43788D53
	for <grub-devel@gnu.org>; Wed,  9 Nov 2005 20:17:27 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 14491-09 for <grub-devel@gnu.org>;
	Wed,  9 Nov 2005 20:17:27 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 0A7CC8D4D
	for <grub-devel@gnu.org>; Wed,  9 Nov 2005 20:17:27 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id B794EC04C
	for <grub-devel@gnu.org>; Wed,  9 Nov 2005 20:17:26 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87wtjibufi.fsf@student.han.nl>
	<200511091856.05785.T.E.Baldwin99@members.leeds.ac.uk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 09 Nov 2005 20:17:30 +0100
In-Reply-To: <200511091856.05785.T.E.Baldwin99@members.leeds.ac.uk> (Timothy
	Baldwin's message of "Wed, 9 Nov 2005 18:55:53 +0000")
Message-ID: <877jbhr5px.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Generating init and fini functions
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
X-List-Received-Date: Wed, 09 Nov 2005 19:17:30 -0000

Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:

> On Tuesday 08 Nov 2005 23:18, Marco Gerards wrote:
>
>> -  grub_configfile_init ();
>> -  grub_search_init ();
>> -  grub_test_init ();
>> -
>> +
>> +  grub_init_all ();
>> +
>>    /* XXX: Should normal mode be started by default?  */
>>    grub_normal_init ();
>
> That call should go as well.

Right, good catch.

--
Marco




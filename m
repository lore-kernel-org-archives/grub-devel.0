Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJuRn-0005H2-Oj
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2005 10:26:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJuRh-0005Fa-9Z
	for grub-devel@gnu.org; Fri, 08 Apr 2005 10:26:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJuRT-00057S-SX
	for grub-devel@gnu.org; Fri, 08 Apr 2005 10:26:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJuRM-00054Q-FX
	for grub-devel@gnu.org; Fri, 08 Apr 2005 10:26:32 -0400
Received: from [32.97.182.141] (helo=e1.ny.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DJuq3-00054b-O4
	for grub-devel@gnu.org; Fri, 08 Apr 2005 10:52:03 -0400
Received: from d01relay04.pok.ibm.com (d01relay04.pok.ibm.com [9.56.227.236])
	by e1.ny.us.ibm.com (8.12.11/8.12.11) with ESMTP id j38Ep8MA014746
	for <grub-devel@gnu.org>; Fri, 8 Apr 2005 10:51:08 -0400
Received: from d01av04.pok.ibm.com (d01av04.pok.ibm.com [9.56.224.64])
	by d01relay04.pok.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j38Ep8JL248596
	for <grub-devel@gnu.org>; Fri, 8 Apr 2005 10:51:08 -0400
Received: from d01av04.pok.ibm.com (loopback [127.0.0.1])
	by d01av04.pok.ibm.com (8.12.11/8.12.11) with ESMTP id j38Ep8tx030829
	for <grub-devel@gnu.org>; Fri, 8 Apr 2005 10:51:08 -0400
Received: from [192.168.0.101] (sig-9-65-60-119.mts.ibm.com [9.65.60.119])
	by d01av04.pok.ibm.com (8.12.11/8.12.11) with ESMTP id j38Ep5HO030516
	for <grub-devel@gnu.org>; Fri, 8 Apr 2005 10:51:08 -0400
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <87fyy1o3x7.fsf@student.han.nl>
References: <20050407214610.GF5211@schottelius.org>
	<a17d9b7003484414a0e52fc2e84f847f@penguinppc.org>
	<20050408100102.GC23464@schottelius.org>
	<87k6ndo9fd.fsf@student.han.nl>
	<20050408120327.GE23464@schottelius.org>
	<87fyy1o3x7.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <5318c8b2c8a625e5d356bc1ba81538f1@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Fri, 8 Apr 2005 09:51:03 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
Subject: Re: [BUG+Experiences] grub2 on ppc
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
X-List-Received-Date: Fri, 08 Apr 2005 14:26:54 -0000

On Apr 8, 2005, at 7:20 AM, Marco Gerards wrote:

> Nico -telmich- Schottelius <nico-linux-grub@schottelius.org> writes:
>
>>> This is only the case when using rescue mode, right?  IIRC normal 
>>> code
>>> clears the screen before showing the welcome message.
>>
>> "I don't know".
>>
>> All what I did was loaded grubof.modules from hd,3. The system was
>> in a 'normal' state before.
>>
>> What do you mean with rescue mode? No, I didn't enable anything like
>> that in grub, nor did grub use a menu (seems to be a wrong formated
>> grub.cfg).
>
> Did you add normal.mod using grub-mkimage or was it automatically
> loaded?
>
> You can check this easily.  After normal.mod is loaded you will have
> both tab completion and a history buffer.
>
> How did you load GRUB?  By going to OF from yaboot and loading GRUB
> there?

He built and booted as described at 
http://autistici.org/grub/moin.cgi/TestingOnPowerPC .

-Hollis




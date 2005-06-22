Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dl6OW-0001Am-4c
	for mharc-grub-devel@gnu.org; Wed, 22 Jun 2005 10:40:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dl6OM-00013r-UF
	for grub-devel@gnu.org; Wed, 22 Jun 2005 10:39:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dl6OJ-00010G-DA
	for grub-devel@gnu.org; Wed, 22 Jun 2005 10:39:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dl6OJ-0000gJ-56
	for grub-devel@gnu.org; Wed, 22 Jun 2005 10:39:47 -0400
Received: from [32.97.110.131] (helo=e33.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1Dl6Kt-00078z-Dc
	for grub-devel@gnu.org; Wed, 22 Jun 2005 10:36:15 -0400
Received: from d03relay04.boulder.ibm.com (d03relay04.boulder.ibm.com
	[9.17.195.106])
	by e33.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j5MEX11N325782
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 10:33:01 -0400
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by d03relay04.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j5MEX08X174024
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 08:33:00 -0600
Received: from d03av02.boulder.ibm.com (loopback [127.0.0.1])
	by d03av02.boulder.ibm.com (8.12.11/8.13.3) with ESMTP id
	j5MEX0rR008884
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 08:33:00 -0600
Received: from [192.168.0.101] (sig-9-65-60-189.mts.ibm.com [9.65.60.189])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j5MEX0cb008843
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 08:33:00 -0600
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <87ekauejnh.fsf@student.han.nl>
References: <20050621231410.GA26213@miracle> <87ekauejnh.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <b38abee7708d0973c5aaa7474eab8113@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 22 Jun 2005 09:33:02 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
Subject: Re: [patch] printf long format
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
X-List-Received-Date: Wed, 22 Jun 2005 14:39:53 -0000

On Jun 22, 2005, at 6:05 AM, Marco Gerards wrote:
> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> Debugging a partition map bug, I was adding more grub_dprintf 
>> messages...
>> and re-discovered that our printf doesn't handle e.g. "%lx" format 
>> strings (yet
>> gcc requires these when printing longs).
>
> Isn't that hexadecimal?

Yes... but that's not the point.

>> 	  * kern/misc.c (grub_vsprintf): Add `longfmt'.  If format string
>> 	  contains `l' modifier, get a long from va_arg().
>
> You forgot the first line...  Please make sure the date you use is the
> date you check in.  With your previous commit something went wrong.

Sorry about that...

>>  	  if (*fmt && *fmt =='-')
>>  	    {
>>  	      rightfill = 1;
>>  	      fmt++;
>>  	    }
>> -	
>> +
>>  	  p = (char *) fmt;
>>  	  /* Read formatting parameters.  */
>
> Please watch out for such stuff.  I know it is annoying...

You have made this comment a few times now. Please understand: I do 
watch out for this stuff, apparently more carefully than other 
committers. I am removing whitespace from an otherwise blank line.

I am not saying I will never accidentally check in errant whitespace, 
but you can see that this is a correction, not an accident.

-Hollis




Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CU5xv-00025r-Km
	for mharc-grub-devel@gnu.org; Tue, 16 Nov 2004 11:13:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CU5xu-00025g-9a
	for grub-devel@gnu.org; Tue, 16 Nov 2004 11:13:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CU5xt-00025H-JK
	for grub-devel@gnu.org; Tue, 16 Nov 2004 11:13:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CU5xt-00025E-Ff
	for grub-devel@gnu.org; Tue, 16 Nov 2004 11:13:57 -0500
Received: from [32.97.182.141] (helo=e1.ny.us.ibm.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CU5ok-0001eB-BD
	for grub-devel@gnu.org; Tue, 16 Nov 2004 11:04:30 -0500
Received: from d01relay04.pok.ibm.com (d01relay04.pok.ibm.com [9.56.227.236])
	by e1.ny.us.ibm.com (8.12.10/8.12.10) with ESMTP id iAGG4TFp018581
	for <grub-devel@gnu.org>; Tue, 16 Nov 2004 11:04:29 -0500
Received: from d01av02.pok.ibm.com (d01av02.pok.ibm.com [9.56.224.216])
	by d01relay04.pok.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	iAGG4TJZ276094
	for <grub-devel@gnu.org>; Tue, 16 Nov 2004 11:04:29 -0500
Received: from d01av02.pok.ibm.com (loopback [127.0.0.1])
	by d01av02.pok.ibm.com (8.12.11/8.12.11) with ESMTP id iAGG4TaD022809
	for <grub-devel@gnu.org>; Tue, 16 Nov 2004 11:04:29 -0500
Received: from [10.0.0.2] (sig-9-65-60-109.mts.ibm.com [9.65.60.109])
	by d01av02.pok.ibm.com (8.12.11/8.12.11) with ESMTP id iAGG4SD7022692
	for <grub-devel@gnu.org>; Tue, 16 Nov 2004 11:04:29 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87k6sm9kon.fsf@marco.marco-g.com>
References: <20041116045636.GA3896@miracle> <87k6sm9kon.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <2F450DF8-37E9-11D9-BCDB-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 16 Nov 2004 10:04:24 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
Subject: Re: [ppc patch] setjmp/longjmp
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
X-List-Received-Date: Tue, 16 Nov 2004 16:13:58 -0000

On Nov 16, 2004, at 4:01 AM, Marco Gerards wrote:
>
>>   * normal/powerpc/setjmp.S (grub_setjmp): New function.
>>   (grub_longjmp): Likewise.
>
> You can better say:
>
> * normal/powerpc/setjmp.S: New file.
>
> When you make a new file and you did not move old code there saying it
> is a new file is sufficient.

Ok.

>> Index: conf/powerpc-ieee1275.rmk
> ...
>> +	normal/powerpc/setjmp.S \
>
> I don't see this change in your changelog entry.

Yeah, I wasn't even going to include that part of the patch originally 
since it breaks the build. Then I did, and forgot the changelog entry. 
Then I didn't bother to reply to myself, since I knew you'd do it for 
me. ;)

-Hollis




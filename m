Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CTjbG-0004uO-86
	for mharc-grub-devel@gnu.org; Mon, 15 Nov 2004 11:21:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CTjbE-0004uB-Lt
	for grub-devel@gnu.org; Mon, 15 Nov 2004 11:21:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CTjbD-0004tl-Tc
	for grub-devel@gnu.org; Mon, 15 Nov 2004 11:21:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CTjbD-0004ti-RD
	for grub-devel@gnu.org; Mon, 15 Nov 2004 11:21:03 -0500
Received: from [32.97.110.132] (helo=e34.co.us.ibm.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CTjRl-0008Om-7a
	for grub-devel@gnu.org; Mon, 15 Nov 2004 11:11:17 -0500
Received: from westrelay02.boulder.ibm.com (westrelay02.boulder.ibm.com
	[9.17.195.11])
	by e34.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id iAFGBFAD460860
	for <grub-devel@gnu.org>; Mon, 15 Nov 2004 11:11:15 -0500
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by westrelay02.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	iAFGB5RD193934
	for <grub-devel@gnu.org>; Mon, 15 Nov 2004 09:11:15 -0700
Received: from d03av02.boulder.ibm.com (loopback [127.0.0.1])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	iAFGA3Dw010589
	for <grub-devel@gnu.org>; Mon, 15 Nov 2004 09:10:04 -0700
Received: from [10.0.0.2] (sig-9-65-60-117.mts.ibm.com [9.65.60.117])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	iAFGA1Zp010500
	for <grub-devel@gnu.org>; Mon, 15 Nov 2004 09:10:02 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <871xex29wh.fsf@marco.marco-g.com>
References: <238F4F30-2C82-11D9-8335-000A95A0560C@penguinppc.org>
	<871xex29wh.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <CB37ECFA-3720-11D9-9452-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 15 Nov 2004 10:09:57 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
Subject: Re: ppc setjmp/longjmp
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
X-List-Received-Date: Mon, 15 Nov 2004 16:21:05 -0000

On Nov 13, 2004, at 6:47 AM, Marco Gerards wrote:
> This will keep me busy for quite a while, perhaps I will do some
> filesystem and PC work in the meanwhile.  If someone wants to help
> with the PPC port, you can work on implementing longjmp and the
> relocator.  The first requires knowledge about assembler and the
> second is what I described above.

setjmp/longjmp don't sound too bad. I guess setjmp just needs to save 
the register state into memory and longjmp restores it?

-Hollis




Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJBQy-0001Lp-5W
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2005 10:23:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJBQu-0001Js-9j
	for grub-devel@gnu.org; Wed, 06 Apr 2005 10:23:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJBQu-0001Jb-6t
	for grub-devel@gnu.org; Wed, 06 Apr 2005 10:23:04 -0400
Received: from [32.97.182.144] (helo=e4.ny.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DJBuA-0006jO-E6
	for grub-devel@gnu.org; Wed, 06 Apr 2005 10:53:18 -0400
Received: from d01relay02.pok.ibm.com (d01relay02.pok.ibm.com [9.56.227.234])
	by e4.ny.us.ibm.com (8.12.11/8.12.11) with ESMTP id j36Eqo3K030486
	for <grub-devel@gnu.org>; Wed, 6 Apr 2005 10:52:50 -0400
Received: from d01av02.pok.ibm.com (d01av02.pok.ibm.com [9.56.224.216])
	by d01relay02.pok.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j36Eqo1b092898
	for <grub-devel@gnu.org>; Wed, 6 Apr 2005 10:52:50 -0400
Received: from d01av02.pok.ibm.com (loopback [127.0.0.1])
	by d01av02.pok.ibm.com (8.12.11/8.12.11) with ESMTP id j36EqoIB026988
	for <grub-devel@gnu.org>; Wed, 6 Apr 2005 09:52:50 -0500
Received: from [192.168.0.101] (sig-9-65-60-120.mts.ibm.com [9.65.60.120])
	by d01av02.pok.ibm.com (8.12.11/8.12.11) with ESMTP id j36EqnEJ026922
	for <grub-devel@gnu.org>; Wed, 6 Apr 2005 09:52:50 -0500
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <87u0mkbek0.fsf@student.han.nl>
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
	<200504050741.17929.okuji@enbug.org>
	<586cd7c33d0accab0a0305828b8a41fb@penguinppc.org>
	<87oectxjd3.fsf@student.han.nl>
	<91c22e6070f38158827c1d28b16e13d9@penguinppc.org>
	<87u0mkbek0.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <baf8e15921c5a4ffcb07c911907cfe1a@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 6 Apr 2005 09:52:49 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
Subject: Re: partition layouts - "root"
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
X-List-Received-Date: Wed, 06 Apr 2005 14:23:06 -0000

On Apr 6, 2005, at 1:32 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>> Perhaps using "grubroot", "grubprefix", "grubbase", or similar will be
>> acceptable?
>
> For me it is, of course, open or discussion.  However, I just like
> `root'.  I do not like the grub prefix.  When removing the prefix
> grubroot and grubprefix are not possible.  Perhaps base, but you would
> have to convince Okuji.

Okuji? Hmm, what about "device"?
	title foo
		set device=bar
		multiboot /kernel root=baz

I would like to avoid this:
	title foo
		set root=bar
		multiboot /kernel root=baz
... because here we are specifying two unrelated "root" variables.

-Hollis



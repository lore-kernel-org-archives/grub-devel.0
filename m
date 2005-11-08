Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EZKJX-00068H-3h
	for mharc-grub-devel@gnu.org; Mon, 07 Nov 2005 22:38:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EZKJU-000689-Qb
	for grub-devel@gnu.org; Mon, 07 Nov 2005 22:38:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EZKJT-00066X-5w
	for grub-devel@gnu.org; Mon, 07 Nov 2005 22:38:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EZKJT-00066U-3a
	for grub-devel@gnu.org; Mon, 07 Nov 2005 22:38:23 -0500
Received: from [209.86.89.64] (helo=smtpauth04.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EZKJS-0002Mg-Ux
	for grub-devel@gnu.org; Mon, 07 Nov 2005 22:38:23 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth04.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EZKJR-0004OJ-1e
	for grub-devel@gnu.org; Mon, 07 Nov 2005 22:38:21 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87mzkhe7l0.fsf@student.han.nl>
References: <87u0f0t30k.fsf@student.han.nl> <87zmolxuju.fsf@student.han.nl>
	<87mzkhe7l0.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <cdc238a2072ff2ceb6ae7c921c49d325@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 7 Nov 2005 21:38:19 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7920fba1c557b35b462914adae0b98df46350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Scripting support (PATCH)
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
X-List-Received-Date: Tue, 08 Nov 2005 03:38:25 -0000

On Nov 6, 2005, at 4:26 PM, Marco Gerards wrote:
>
> Please test if everything still works.  Of course I took great care in
> testing and implementing, but a lot changed and I am not perfect.
> This week I will have some time, so if there are any problems
> reported, they should be fixed in no time.

Could you add a configure check for yacc? I didn't have it installed on 
my system, and got a compile error.

-Hollis




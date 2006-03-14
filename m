Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FJIgi-0005aT-Ap
	for mharc-grub-devel@gnu.org; Tue, 14 Mar 2006 18:12:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FJIgg-0005XQ-NL
	for grub-devel@gnu.org; Tue, 14 Mar 2006 18:12:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FJIgf-0005Vm-FB
	for grub-devel@gnu.org; Tue, 14 Mar 2006 18:12:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FJIgf-0005VX-6H
	for grub-devel@gnu.org; Tue, 14 Mar 2006 18:12:21 -0500
Received: from [209.195.172.207] (helo=301south.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FJIkx-0007Og-Iv
	for grub-devel@gnu.org; Tue, 14 Mar 2006 18:16:47 -0500
Received: from plaza.301south.net (plaza.301south.net [192.168.0.15])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by 301south.net (Postfix) with ESMTP id 14359FFE6
	for <grub-devel@gnu.org>; Tue, 14 Mar 2006 18:12:20 -0500 (EST)
Date: Tue, 14 Mar 2006 18:12:19 -0500 (EST)
From: Brandon Kuczenski <brandon@301south.net>
To: grub-devel@gnu.org
Message-ID: <Pine.LNX.4.62.0603141808430.4571@plaza.301south.net>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Subject: Bug #3404 - Error 28 on memtest86+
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
X-List-Received-Date: Tue, 14 Mar 2006 23:12:23 -0000

I've just stumbled across this bug on my system (it does run an Asus 
A7N266-VM motherboard) and I would really like to get memtest working. 
I'm running Grub-0.97 with the patch posted on 2006-02-07 applied, but it 
did not solve the problem.  What further information can I provide to help 
debug this?

ref: http://savannah.gnu.org/bugs/?func=detailitem&item_id=3404

"Error 28: Selected item cannot fit into memory"

Thanks,
Brandon




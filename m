Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BlTcE-0007Na-BA
	for mharc-grub-devel@gnu.org; Fri, 16 Jul 2004 10:23:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BlTcD-0007NA-6r
	for grub-devel@gnu.org; Fri, 16 Jul 2004 10:23:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BlTc8-0007Ll-VT
	for grub-devel@gnu.org; Fri, 16 Jul 2004 10:23:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BlTc8-0007Lb-Rd
	for grub-devel@gnu.org; Fri, 16 Jul 2004 10:23:04 -0400
Received: from [216.136.226.41] (helo=web20104.mail.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1BlTZa-0006pX-9r
	for grub-devel@gnu.org; Fri, 16 Jul 2004 10:20:26 -0400
Message-ID: <20040716142024.70137.qmail@web20104.mail.yahoo.com>
Received: from [202.153.38.106] by web20104.mail.yahoo.com via HTTP;
	Fri, 16 Jul 2004 07:20:24 PDT
Date: Fri, 16 Jul 2004 07:20:24 -0700 (PDT)
From: mathan gopal <mvgpal1@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Subject: need help on proecesses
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
X-List-Received-Date: Fri, 16 Jul 2004 14:23:09 -0000

Hai everyone,
Can anyone tell me how to fork a process in kernel
modules?????
I think fork() is system call which creates processes
in user space.
how to create processes in kernel space using
modules??
I checked for fork in kernel/ksyms.c.
But it is not exported,albeit it is defined in kernel
as fork.c
So while loading modules,i'm getting the error
unresolved symbol fork

can anyone help me in this regard???


by
mathan


		
__________________________________
Do you Yahoo!?
Yahoo! Mail - 50x more storage than other providers!
http://promotions.yahoo.com/new_mail



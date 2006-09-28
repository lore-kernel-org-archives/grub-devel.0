Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GSw3h-0006J9-G0
	for mharc-grub-devel@gnu.org; Thu, 28 Sep 2006 09:36:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GSw3f-0006Iu-RG
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:36:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GSw3b-0006IW-Ai
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:36:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GSw3b-0006IT-50
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:36:07 -0400
Received: from [194.109.24.36] (helo=smtp-vbr16.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GSw8g-0004qm-O5
	for grub-devel@gnu.org; Thu, 28 Sep 2006 09:41:23 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr16.xs4all.nl (8.13.8/8.13.8) with ESMTP id k8SDa5d4013247
	for <grub-devel@gnu.org>; Thu, 28 Sep 2006 15:36:05 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <001501c6dd18$2050d600$1b280a0a@IBM8430AC6AE12>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 28 Sep 2006 15:43:59 +0200
In-Reply-To: <001501c6dd18$2050d600$1b280a0a@IBM8430AC6AE12>
	(duanyuan0526@163.com's message of "Thu, 21 Sep 2006 08:51:51 +0800")
Message-ID: <87mz8k14yo.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=gb2312
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: How to install a module into the kernel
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
X-List-Received-Date: Thu, 28 Sep 2006 13:36:12 -0000

=D4=AC=D4=B4 <duanyuan0526@163.com> writes:


> recently I have been working under grub2. I wrote some of my own
> modules and I don't know how to add it to the grub2 kernel (I mean
> how to pack it to the core.img,not using the command :insmod).I
> tried to find ways through the Internet but i got none. I am very
> glad if you can help me solve this.

You can use the grub-mkimage command to add the modules, like you had
to do for all the other modules as well.

What kind of modules did you write?  Can we expect any patches? :-)

--
Marco




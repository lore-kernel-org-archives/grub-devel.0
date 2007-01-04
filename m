Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H2SyT-0002w6-UA
	for mharc-grub-devel@gnu.org; Thu, 04 Jan 2007 08:49:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H2SyS-0002tp-9p
	for grub-devel@gnu.org; Thu, 04 Jan 2007 08:49:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H2SyP-0002rC-AQ
	for grub-devel@gnu.org; Thu, 04 Jan 2007 08:49:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H2SyP-0002r3-4A
	for grub-devel@gnu.org; Thu, 04 Jan 2007 08:49:37 -0500
Received: from [194.109.24.29] (helo=smtp-vbr9.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1H2SyO-0001H2-MU
	for grub-devel@gnu.org; Thu, 04 Jan 2007 08:49:36 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr9.xs4all.nl (8.13.8/8.13.8) with ESMTP id l04DnSLI028169
	for <grub-devel@gnu.org>; Thu, 4 Jan 2007 14:49:28 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <00e501c72fda$7c3eb990$1b280a0a@IBM8430AC6AE12>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 04 Jan 2007 15:01:37 +0100
In-Reply-To: <00e501c72fda$7c3eb990$1b280a0a@IBM8430AC6AE12>
	(duanyuan0526@163.com's message of "Thu, 4 Jan 2007 16:29:43 +0800")
Message-ID: <87d55uc2m6.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=gb2312
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: about the boot command.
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
X-List-Received-Date: Thu, 04 Jan 2007 13:49:40 -0000

=D4=AC=D4=B4 <duanyuan0526@163.com> writes:

Hi,

> I have a question about the boot command after reading its
> implementation. Before the really boot function executes, the
> function grub_machine_fini() will be executed if
> grub_loader_noreturn is true. I don't know why. Why can't we just
> boot without grub_machine_fini() being executed ?

It's used to free claimed memory, restore the video mode, etc.  This
depends on the specific port.  Why do you want to remove this?

--
Marco




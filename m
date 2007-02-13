Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HH0SS-0006uT-Uh
	for mharc-grub-devel@gnu.org; Tue, 13 Feb 2007 11:24:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HH0SR-0006tn-C5
	for grub-devel@gnu.org; Tue, 13 Feb 2007 11:24:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HH0SQ-0006t1-0x
	for grub-devel@gnu.org; Tue, 13 Feb 2007 11:24:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HH0SP-0006sX-RL
	for grub-devel@gnu.org; Tue, 13 Feb 2007 11:24:41 -0500
Received: from mx1.redhat.com ([66.187.233.31])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HH0SP-0006F3-HN
	for grub-devel@gnu.org; Tue, 13 Feb 2007 11:24:41 -0500
Received: from int-mx1.corp.redhat.com (int-mx1.corp.redhat.com
	[172.16.52.254])
	by mx1.redhat.com (8.13.1/8.13.1) with ESMTP id l1DGOZeR021067
	for <grub-devel@gnu.org>; Tue, 13 Feb 2007 11:24:35 -0500
Received: from pobox.stuttgart.redhat.com (pobox.stuttgart.redhat.com
	[172.16.2.10])
	by int-mx1.corp.redhat.com (8.13.1/8.13.1) with ESMTP id l1DGOPxV028890
	for <grub-devel@gnu.org>; Tue, 13 Feb 2007 11:24:34 -0500
Received: from [10.34.32.50] (pluto.brq.redhat.com [10.34.32.50])
	by pobox.stuttgart.redhat.com (8.12.11.20060308/8.12.11) with ESMTP id
	l1DGOOPf023381
	for <grub-devel@gnu.org>; Tue, 13 Feb 2007 17:24:24 +0100
From: Lubomir Kundrak <lkundrak@redhat.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <op.tnne0kqn8p73yu@marianotebook>
References: <op.tnne0kqn8p73yu@marianotebook>
Content-Type: text/plain
Organization: Red Hat Inc.
Date: Tue, 13 Feb 2007 17:24:24 +0100
Message-Id: <1171383864.17109.13.camel@pluto.brq.redhat.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.8.2.1 (2.8.2.1-3.fc6) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Boot my own Operative System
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
X-List-Received-Date: Tue, 13 Feb 2007 16:24:43 -0000

Hi Mariano,

On Mon, 2007-02-12 at 15:30 -0300, Mariano wrote:
> Hello all,
> My name is Mariano, and I am developing a rudimentary Operative System for  
> University, and i will use GRUB as the Boot loader. I would like to know  
> if there is an example of how to boot, for example, a "Hello World"  
> Operative System. I want to use it as the start point of the development.

It is allways a good idea to look into manuals and specifications first.
Please see the GNU Multiboot specification [1]. Specifically Chapter 4.3
Example OS code might be of your interest.

[1] http://www.gnu.org/software/grub/manual/multiboot/multiboot.html
[2] http://www.gnu.org/software/grub/manual/multiboot/html_node/Example-OS-code.html#Example-OS-code

> Many thanks to all, Best Regards,
> Mariano

Warm Regards,
-- 
Lubomir Kundrak (Red Hat Security Response Team)




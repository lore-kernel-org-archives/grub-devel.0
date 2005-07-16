Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Du0Im-0005HD-Pz
	for mharc-grub-devel@gnu.org; Sat, 16 Jul 2005 23:58:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Du0Ij-0005GF-CE
	for grub-devel@gnu.org; Sat, 16 Jul 2005 23:58:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Du0Id-0005ER-Kz
	for grub-devel@gnu.org; Sat, 16 Jul 2005 23:58:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Du0Id-0005CN-C0
	for grub-devel@gnu.org; Sat, 16 Jul 2005 23:58:43 -0400
Received: from [216.148.227.89] (helo=rwcrmhc12.comcast.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Du0K6-0001Tp-He
	for grub-devel@gnu.org; Sun, 17 Jul 2005 00:00:14 -0400
Received: from [192.168.1.103]
	(c-24-61-140-138.hsd1.ma.comcast.net[24.61.140.138])
	by comcast.net (rwcrmhc14) with SMTP
	id <20050717035116014009qmuqe>; Sun, 17 Jul 2005 03:51:17 +0000
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <87y8bq8st2.fsf@student.han.nl>
References: <87y8bq8st2.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <6cd15e161417fa5f86398e5eb62d6ecc@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 16 Jul 2005 17:13:46 -0400
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
Subject: Re: Cross-compiling GRUB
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
X-List-Received-Date: Sun, 17 Jul 2005 03:58:51 -0000

On Apr 10, 2005, at 1:06 PM, Marco Gerards wrote:
>
> At the moment I am compiling GRUB on one PPC system and running it on
> another.  At the moment this is very unproductive for me and making it
> hard, if not impossible, to do any testing.  So I set up a
> cross-compiler so I can compile GRUB 2 for the PPC on my AMD64.

I have a powerpc64-unknown-linux-gnu toolchain (which can produce ppc32 
binaries), but configure is being very annoying. I think I need to be 
able to specify host and cross-compile prefix separately (like Linux 
kbuild does). In other words, `configure 
--crosscompiler=powerpc64-unknown-linux-gnu- 
--host=powerpc-unknown-linux-gnu`.

How did you run configure?

-Hollis




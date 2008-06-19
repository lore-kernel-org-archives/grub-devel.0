Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K9CUK-0006Uo-VX
	for mharc-grub-devel@gnu.org; Thu, 19 Jun 2008 01:15:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K9CUJ-0006TH-FJ
	for grub-devel@gnu.org; Thu, 19 Jun 2008 01:15:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K9CUH-0006RY-To
	for grub-devel@gnu.org; Thu, 19 Jun 2008 01:15:10 -0400
Received: from [199.232.76.173] (port=42528 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K9CUH-0006RL-OB
	for grub-devel@gnu.org; Thu, 19 Jun 2008 01:15:09 -0400
Received: from c60.cesmail.net ([216.154.195.49]:26842)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K9CUH-0003ZR-DQ
	for grub-devel@gnu.org; Thu, 19 Jun 2008 01:15:09 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 19 Jun 2008 01:15:08 -0400
Received: from [192.168.0.101] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id EA4FA619058
	for <grub-devel@gnu.org>; Thu, 19 Jun 2008 01:15:07 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080617230924.2486e547@gibibit.com>
References: <20080617105123.6547c227@gibibit.com>
	<1213731972.31285.13.camel@dv> <20080617130404.1e225725@gibibit.com>
	<1213747469.18428.14.camel@dv>  <20080617230924.2486e547@gibibit.com>
Content-Type: text/plain
Date: Thu, 19 Jun 2008 01:15:06 -0400
Message-Id: <1213852506.2405.3.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Fix grub-install to use prefix for modules dir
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
X-List-Received-Date: Thu, 19 Jun 2008 05:15:11 -0000

On Tue, 2008-06-17 at 23:09 -0700, Colin D Bennett wrote:
> On Tue, 17 Jun 2008 20:04:29 -0400
> Pavel Roskin <proski@gnu.org> wrote:
> 
> > +util/elf/grub-mkimage.c_DEPENDENCIES = Makefile

> Sounds good to me!

Committed.

-- 
Regards,
Pavel Roskin



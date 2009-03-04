Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LepVB-0004S4-Sf
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 06:43:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LepVA-0004Rb-O2
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:43:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LepV9-0004Q9-1t
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:43:03 -0500
Received: from [199.232.76.173] (port=47434 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LepV8-0004Pw-R7
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:43:02 -0500
Received: from [74.93.104.97] (port=36378 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LepV8-0003ms-EC
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:43:02 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 75E1F35C04F;
	Wed,  4 Mar 2009 03:42:48 -0800 (PST)
Date: Wed, 04 Mar 2009 03:42:48 -0800 (PST)
Message-Id: <20090304.034248.118251102.davem@davemloft.net>
To: grub-devel@gnu.org, chaac@nic.fi
From: David Miller <davem@davemloft.net>
In-Reply-To: <49AE68A4.1050406@nic.fi>
References: <20090303.181521.232154830.davem@davemloft.net>
	<49AE68A4.1050406@nic.fi>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH 3/7]: Implement proper sparc64 kern startup.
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
X-List-Received-Date: Wed, 04 Mar 2009 11:43:05 -0000

From: Vesa J=E4=E4skel=E4inen <chaac@nic.fi>
Date: Wed, 04 Mar 2009 13:40:20 +0200

> David Miller wrote:
> > This replaces the C implementation with a proper assembler
> > one.  Also add missing grub_prefix[] declaration to
> > kernel.h
> > =

> > 2009-03-03  David S. Miller  <davem@davemloft.net>
> > =

> > 	* kern/sparc64/ieee1275/init.c: Delete, replace with...
> > 	* kern/sparc64/ieee1275/crt0.S: assembler implementation.
> > 	* include/grub/sparc64/ieee1275/kernel.h: Declare grub_prefix[].
> =

> I must say that I am not familiar with sparc. But there were lots of
> functions inside of init.c. Are those all not needed at all?

Nope, things have changed a lot since that file was written
so many years ago.  Some of it has moved into generic
ieee1275 code in fact.

> And if this is true. This patch is missing matching .rmk modification=
s...

See patch 7, it does that and ties everything together.

> Please have a look at other archs how it is done there.

I most certainly did.



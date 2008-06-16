Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K87Ru-0001aR-Tn
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 01:40:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K87Rt-0001aE-2n
	for grub-devel@gnu.org; Mon, 16 Jun 2008 01:40:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K87Rr-0001Zt-30
	for grub-devel@gnu.org; Mon, 16 Jun 2008 01:40:12 -0400
Received: from [199.232.76.173] (port=36917 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K87Rq-0001Zq-Mw
	for grub-devel@gnu.org; Mon, 16 Jun 2008 01:40:10 -0400
Received: from c60.cesmail.net ([216.154.195.49]:1431)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K87Rq-0004zL-8w
	for grub-devel@gnu.org; Mon, 16 Jun 2008 01:40:10 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 16 Jun 2008 01:40:09 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 82EB4619058
	for <grub-devel@gnu.org>; Mon, 16 Jun 2008 01:40:08 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806140931wbfa825fw39c1e396d0ca5e8d@mail.gmail.com>
References: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
	<ca0f59980806130008j1e64b42em2d383f3b827aabc0@mail.gmail.com>
	<20080614113703.GA5636@thorin>
	<ca0f59980806140931wbfa825fw39c1e396d0ca5e8d@mail.gmail.com>
Content-Type: text/plain
Date: Mon, 16 Jun 2008 01:40:07 -0400
Message-Id: <1213594807.5323.8.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Move ELF program header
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
X-List-Received-Date: Mon, 16 Jun 2008 05:40:13 -0000

On Sun, 2008-06-15 at 00:31 +0800, Bean wrote:

> I test it with olpc and it works. I don't have ppc, would someone check it ?

I could make CVS GRUB compile on PowerPC after removing floating point
code, but I could not get the rescue image to boot in qemu, with or
without the patch.  I know that it worked before (it would show "out of
memory" due to Open Hack'Ware limitations, but at least the GRUB code
was loaded and running).

I'm afraid I won't be able to spend any more time on the PowerPC port.
If anyone cares, they would need to fix a lot of stuff.

-- 
Regards,
Pavel Roskin



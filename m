Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZbb4-0002sa-Vi
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 21:19:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZbb2-0002sV-BH
	for grub-devel@gnu.org; Sat, 30 Aug 2008 21:19:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZbb0-0002q3-KF
	for grub-devel@gnu.org; Sat, 30 Aug 2008 21:19:15 -0400
Received: from [199.232.76.173] (port=46759 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZbb0-0002pl-Ca
	for grub-devel@gnu.org; Sat, 30 Aug 2008 21:19:14 -0400
Received: from c60.cesmail.net ([216.154.195.49]:2518)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KZbaz-0004SJ-Pf
	for grub-devel@gnu.org; Sat, 30 Aug 2008 21:19:14 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 30 Aug 2008 21:19:11 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id E348B618F22
	for <grub-devel@gnu.org>; Sat, 30 Aug 2008 21:19:11 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <48B9D343.3010701@scarlet.be>
References: <1d4c7fd50808150356o7d99f8caw782f6f05fe2be47@mail.gmail.com>
	<1d4c7fd50808150409u14dd9b4s497cceae482df883@mail.gmail.com>
	<48A5B006.1000909@nic.fi> <1219974153.20608.24.camel@dv>
	<48B9D343.3010701@scarlet.be>
Content-Type: text/plain
Date: Sat, 30 Aug 2008 21:19:10 -0400
Message-Id: <1220145550.7450.4.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Re: Build problems on powerpc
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
X-List-Received-Date: Sun, 31 Aug 2008 01:19:17 -0000

On Sat, 2008-08-30 at 23:09 +0000, rubisher wrote:

> But how to install it now on a chrooted disk install (this is the only ugly way I find: boot from a cd and after the nic 
> setup, I chroot the hard disk install ;<).
> 
> On my i386 with previous grub I just had to launch the 'grub' cdml, it seems to be a bit different here and this wiki 
> <http://grub.enbug.org/TestingOnPowerPC> also spoke more about Macintosh then IBM (btw it even spoke about grubof, was it 
> well replaced by kernel.elf?); between all those changes it would be better that I re-start from scratch with basic grub2 
> doc? Do you have a good link to me?

That's the best document we have so far.  Yes, it needs updating or
rewriting.

-- 
Regards,
Pavel Roskin



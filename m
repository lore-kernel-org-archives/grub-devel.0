Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JjiVf-0006Fb-PC
	for mharc-grub-devel@gnu.org; Wed, 09 Apr 2008 18:11:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JjiVd-0006El-PA
	for grub-devel@gnu.org; Wed, 09 Apr 2008 18:11:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JjiVa-0006DH-Ol
	for grub-devel@gnu.org; Wed, 09 Apr 2008 18:11:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JjiVa-0006DE-JT
	for grub-devel@gnu.org; Wed, 09 Apr 2008 18:11:10 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JjiVZ-0005VX-Er
	for grub-devel@gnu.org; Wed, 09 Apr 2008 18:11:10 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 09 Apr 2008 18:11:07 -0400
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 6DF83619058
	for <grub-devel@gnu.org>; Wed,  9 Apr 2008 18:11:07 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <dac45060804091210r643f7209ye41c3ebd5769d435@mail.gmail.com>
References: <dac45060804090001n3141e04ct6e6fb94c7071888a@mail.gmail.com>
	<1207725547.8539.101.camel@rd>
	<dac45060804090607r5b369fbat754ac3787baba7eb@mail.gmail.com>
	<1207767890.3944.13.camel@dv>
	<dac45060804091210r643f7209ye41c3ebd5769d435@mail.gmail.com>
Content-Type: text/plain
Date: Wed, 09 Apr 2008 18:11:06 -0400
Message-Id: <1207779066.2167.0.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-3.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Booting into a different entry without changing grub.conf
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
X-List-Received-Date: Wed, 09 Apr 2008 22:11:14 -0000


On Wed, 2008-04-09 at 22:10 +0300, Mark Ryden wrote:
> Hello,
> sorry, I checked it; but also with savedefault 1  ( without "=".) it
> does not work

Use default=saved, not default=2.

-- 
Regards,
Pavel Roskin



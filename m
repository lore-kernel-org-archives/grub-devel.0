Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tr92V-0001x5-Td
	for mharc-grub-devel@gnu.org; Fri, 04 Jan 2013 10:18:31 -0500
Received: from eggs.gnu.org ([208.118.235.92]:54151)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Tr92T-0001uR-D9
	for grub-devel@gnu.org; Fri, 04 Jan 2013 10:18:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Tr92S-0007bQ-2i
	for grub-devel@gnu.org; Fri, 04 Jan 2013 10:18:29 -0500
Received: from qmta01.emeryville.ca.mail.comcast.net
	([2001:558:fe2d:43:76:96:30:16]:59488)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Tr92R-0007ax-Nf
	for grub-devel@gnu.org; Fri, 04 Jan 2013 10:18:28 -0500
Received: from omta11.emeryville.ca.mail.comcast.net ([76.96.30.36])
	by qmta01.emeryville.ca.mail.comcast.net with comcast
	id joib1k00E0mlR8UA1rJRxt; Fri, 04 Jan 2013 15:18:25 +0000
Received: from [192.168.1.145] ([24.9.205.42])
	by omta11.emeryville.ca.mail.comcast.net with comcast
	id jrJP1k00A0vQSkg8XrJQgR; Fri, 04 Jan 2013 15:18:24 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: bootable RAID, number of member disks limitation
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <7A9B9A31-B448-4D4D-A60F-30AA858F56C6@colorremedies.com>
Date: Fri, 4 Jan 2013 08:18:24 -0700
Content-Transfer-Encoding: 7bit
Message-Id: <502E3AC3-4D12-4356-A415-2D31B8CFB1EC@colorremedies.com>
References: <23B0E78D-7EF4-46B4-85EA-5986CCD4E157@colorremedies.com>
	<50E5FF99.4040507@gmail.com>
	<7A9B9A31-B448-4D4D-A60F-30AA858F56C6@colorremedies.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1357312705;
	bh=yDvBN7NFnUb6FUzs8kuiNnzrjimSJnJxMrqH977wd3E=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=gQoRFTyJ+H/r/bGyrr5+Z1I5o/CfALRiN1ndvQ7cMFlSIz12ZY8ZO372Tvw4scSK+
	ZO33sFJMFtcJw80Ffm96a4Afn+u8WuCfOUU3wNY8vDVgKSsjVsLMQzKWblaofXSuvS
	toiAqo0jyBr6ESIbHQhUp7YmyT5rYbd0KfAmCYK7v5xMPViTwAO0CuN5MBsgqKoa6Z
	93GtsJDCq+dfaAFpZqfkli+gkQnGiGWyd8XuD2PiJL4LOoFkCuW5yDLdNKxh82Q8CX
	9KnVYcLeNL9CnyPOxPaCMoXceX7B05Co5/H01ffMWS4rM3ZXAcNWOshBUPMGyMpeOL
	0yz3AfxZ5wF8Q==
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:558:fe2d:43:76:96:30:16
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Jan 2013 15:18:30 -0000


On Jan 4, 2013, at 12:42 AM, Chris Murphy <chris@colorremedies.com> wrote:

> With md RAID only (no Btrfs), ls reports:
> (md/root) (hd0) (hd0,msdos1) (hd1) (hd1,msdos1) (hd2) (hd1,msdos2)

Also with 11 devices attached.

Chris Murphy



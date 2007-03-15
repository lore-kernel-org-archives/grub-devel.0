Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HRg96-0000kH-2n
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2007 22:56:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HRg93-0000eo-R8
	for grub-devel@gnu.org; Wed, 14 Mar 2007 22:56:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HRg92-0000aq-9A
	for grub-devel@gnu.org; Wed, 14 Mar 2007 22:56:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HRg92-0000an-2L
	for grub-devel@gnu.org; Wed, 14 Mar 2007 21:56:48 -0500
Received: from pop-tawny.atl.sa.earthlink.net ([207.69.195.67])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hollis@penguinppc.org>) id 1HRg84-0007zV-NW
	for grub-devel@gnu.org; Wed, 14 Mar 2007 22:55:48 -0400
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=[192.168.0.2])
	by pop-tawny.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1HRg82-0003wB-00
	for grub-devel@gnu.org; Wed, 14 Mar 2007 22:55:46 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <5.2.1.1.2.20070307094407.02701008@znyx.com>
References: <5.2.1.1.2.20070307094407.02701008@znyx.com>
Content-Type: text/plain
Date: Wed, 14 Mar 2007 21:55:44 -0500
Message-Id: <1173927344.4611.11.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.8.3 (2.8.3-1.fc6) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: Solaris 8 (1)
Subject: Re: Native Endianess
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
X-List-Received-Date: Thu, 15 Mar 2007 02:56:50 -0000

On Wed, 2007-03-07 at 09:47 -0800, Daniel Weaver wrote:
> I would like to propose a definition for "Native Endianess"
> 
> The data has Native Endianess when a 32-bit read will return the
> correct value without byte swap.

What on earth does that mean? :) "Correct value" according to who?

FYI, some processors (like PowerPC and MIPS) can operate in either
little- or big-endian mode.

-Hollis




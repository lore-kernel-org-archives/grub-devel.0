Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQlUr-0007Xa-Rf
	for mharc-grub-devel@gnu.org; Wed, 06 Aug 2008 12:04:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQlUp-0007UJ-IH
	for grub-devel@gnu.org; Wed, 06 Aug 2008 12:04:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQlUn-0007Rs-Gf
	for grub-devel@gnu.org; Wed, 06 Aug 2008 12:04:18 -0400
Received: from [199.232.76.173] (port=54940 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQlUm-0007RV-UX
	for grub-devel@gnu.org; Wed, 06 Aug 2008 12:04:17 -0400
Received: from zero.voxel.net ([69.9.191.6]:34211)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mike@flyn.org>) id 1KQlUm-0005eU-RN
	for grub-devel@gnu.org; Wed, 06 Aug 2008 12:04:16 -0400
Received: from mail.flyn.org (localhost [127.0.0.1])
	by zero.voxel.net (Postfix) with ESMTP id 6BED81AB817D
	for <grub-devel@gnu.org>; Wed,  6 Aug 2008 12:04:16 -0400 (EDT)
Received: from 67.184.59.69 (SquirrelMail authenticated user mike@flyn.org)
	by mail.voxel.net with HTTP; Wed, 6 Aug 2008 11:04:16 -0500 (CDT)
Message-ID: <e34e015f6dd4b2d4798cef96b3b96755.squirrel@mail.voxel.net>
Date: Wed, 6 Aug 2008 11:04:16 -0500 (CDT)
From: "W. Michael Petullo" <mike@flyn.org>
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.15
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Encryption Support for GRUB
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
X-List-Received-Date: Wed, 06 Aug 2008 16:04:19 -0000

I am interested in seeing support for encrypted partitions added to GRUB.
On the GRUB Wiki, encryption support is listed as a suggested project for
Google's Summer of Code 2008. Did anyone pick up this project? If not, I
would like to take a stab at it. Before I start looking closely at this, =
I
have two questions:

1.  How do I know exactly what subset of libc is available to me as a GRU=
B
developer? Obviously, system calls would not be expected to work because
the operating system has not yet been loaded, but I would expect libmath
routines to be usable by GRUB. What about other libraries?

2.  Does anyone have any tips on how this could be implemented? I have a
lot of experience working with encrypted root filesystems, but this is my
first shot at an encrypted boot filesystem. I would appreciate comments
from seasoned GRUB developers as I delve into the project's code myself.

Thanks!

Mike




Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FPG6W-0000rh-VM
	for mharc-grub-devel@gnu.org; Fri, 31 Mar 2006 04:39:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FPG6U-0000qe-GH
	for grub-devel@gnu.org; Fri, 31 Mar 2006 04:39:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FPG6S-0000qN-Oa
	for grub-devel@gnu.org; Fri, 31 Mar 2006 04:39:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FPG6S-0000qE-HL
	for grub-devel@gnu.org; Fri, 31 Mar 2006 04:39:36 -0500
Received: from [194.109.24.35] (helo=smtp-vbr15.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FPG8o-0002NK-WA
	for grub-devel@gnu.org; Fri, 31 Mar 2006 04:42:03 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr15.xs4all.nl (8.13.6/8.13.6) with ESMTP id k2V9dY6e035399
	for <grub-devel@gnu.org>; Fri, 31 Mar 2006 11:39:35 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <442B0EA8.1040003@nic.fi>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 31 Mar 2006 11:40:16 +0200
In-Reply-To: <442B0EA8.1040003@nic.fi> (Vesa =?iso-8859-1?Q?J=E4=E4skel=E4?=
	=?iso-8859-1?Q?inen's?= message of "Thu, 30 Mar 2006 01:48:08 +0300")
Message-ID: <87r74jhrzz.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: [patch] Added support to optimize fills and blits.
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
X-List-Received-Date: Fri, 31 Mar 2006 09:39:39 -0000

Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:

Hi Vesa,

> Here is patch attached that adds support to video subsystem so fills and
> blits could be optimized. It contains sample implementation for VBE
> driver (it is not fastest possible, but gives some performance
> improvement over previous one).

Nice!

Can you replace the C++ style comments into the C comments we usually
use and make sure the lines are not too long?

Thanks,
Marco




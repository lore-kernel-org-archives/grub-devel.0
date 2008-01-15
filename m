Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEjh0-0007ln-GC
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 06:10:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEjgy-0007lf-Jx
	for grub-devel@gnu.org; Tue, 15 Jan 2008 06:10:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEjgx-0007lS-Jk
	for grub-devel@gnu.org; Tue, 15 Jan 2008 06:10:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEjgx-0007lP-AO
	for grub-devel@gnu.org; Tue, 15 Jan 2008 06:10:51 -0500
Received: from smtp-vbr4.xs4all.nl ([194.109.24.24])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JEjgw-0006R3-Nx
	for grub-devel@gnu.org; Tue, 15 Jan 2008 06:10:51 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr4.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0FBAmYB020896
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 12:10:49 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <fkudco$440$1@ger.gmane.org> <20071227100553.GB30225@thorin>
	<fl0nlt$s1j$1@ger.gmane.org> <20071230134643.GA21397@thorin>
	<fmbl55$d9n$1@ger.gmane.org> <20080113105013.GA22839@thorin>
	<478A0677.5030407@nic.fi>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 15 Jan 2008 12:11:44 +0100
In-Reply-To: <478A0677.5030407@nic.fi> (Vesa =?iso-8859-1?Q?J=E4=E4skel=E4?=
	=?iso-8859-1?Q?inen's?= message of "Sun,
	13 Jan 2008 14:39:19 +0200")
Message-ID: <871w8j4a33.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: ata.mod hangs (Re: Some grub2 problems/questions)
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
X-List-Received-Date: Tue, 15 Jan 2008 11:10:52 -0000

Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:

> Robert Millan wrote:
>> On Sat, Jan 12, 2008 at 04:14:38PM -0800, walt wrote:
>>> Unfortunately, ata.mod still doesn't recognize the disk on the Promise
>>> sata controller.  But, that's expected at this point?
>>
>> Yes.  Some SATA controllers emulate PATA, but not all do.
>
> I suppose there are multiple controller on the board and we need PCI
> to detect extra ones.

Right, adding PCI support will solve most of our problems in ata.mod.
Currently, a reset is sent to each device.  If PCI is used, every ATA
device can be found (if they support the ATA/ATAPI standard).  Besides
that, the reset might cause problems.  Perhaps the ATA driver can even
coexist with biosdisk.mod in this case...

--
Marco




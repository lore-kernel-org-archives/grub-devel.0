Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH0zp-0006eL-6S
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 13:03:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH0zo-0006eE-4U
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:03:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH0zm-0006du-EC
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:03:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH0zm-0006dr-BI
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:03:42 -0500
Received: from smtp-vbr4.xs4all.nl ([194.109.24.24])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JH0zm-0002Dj-7G
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:03:42 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr4.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0LI3e4I089735
	for <grub-devel@gnu.org>; Mon, 21 Jan 2008 19:03:41 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <372630030801210953w4a6537f6nfdf7dd53ee096324@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 21 Jan 2008 19:04:47 +0100
In-Reply-To: <372630030801210953w4a6537f6nfdf7dd53ee096324@mail.gmail.com>
	(Mathias =?iso-8859-1?Q?H=E4llman's?= message of "Mon,
	21 Jan 2008 18:53:08 +0100")
Message-ID: <87d4rv837k.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: Wrong prefix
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
X-List-Received-Date: Mon, 21 Jan 2008 18:03:44 -0000

"Mathias H=E4llman" <mathias87@gmail.com> writes:

Hi,

> I got the latest version of grub2 from the cvs repository, built it,
> and installed it. Then I edited grub.cfg and ran grub-install
> succesfully.
> Now when I boot, the prefix is wrong. It is always set to
> (hd0,6)/grub, while I want it to be set to (hd1,6)/grub.
> I have also tried editing devices.map, but this doesn't help.
> I've installed grub on the mbr of (hd0), and I have the boot partition
> on (hd1,6). (hd0,6) does not exist.
> Anyone know how to fix this?

Does device.map get overwritten after installing now?  If changing
device.map doesn't have any effect, it seems to be a bug to me.

--
Marco




Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CqyZG-0005XO-D9
	for mharc-grub-devel@gnu.org; Tue, 18 Jan 2005 13:59:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CqyZ4-0005TJ-D0
	for grub-devel@gnu.org; Tue, 18 Jan 2005 13:58:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CqyYv-0005Mv-A3
	for grub-devel@gnu.org; Tue, 18 Jan 2005 13:58:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CqyYu-0005Lp-6X
	for grub-devel@gnu.org; Tue, 18 Jan 2005 13:58:44 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CqyKU-0004XB-7D
	for grub-devel@gnu.org; Tue, 18 Jan 2005 13:43:50 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 160468E70
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 19:37:14 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 13083-03 for <grub-devel@gnu.org>;
	Tue, 18 Jan 2005 19:37:12 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id C49E98C3D
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 19:37:12 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 85001C046
	for <grub-devel@gnu.org>; Tue, 18 Jan 2005 19:37:12 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <6E8C0543-6911-11D9-A482-000A95A0560C@penguinppc.org>
	<200501181204.10144.okuji@enbug.org>
	<1A9DE24E-695F-11D9-A482-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 18 Jan 2005 18:36:56 +0000
In-Reply-To: <1A9DE24E-695F-11D9-A482-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 18 Jan 2005 08:41:57 -0600")
Message-ID: <874qhek2if.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: internal device representation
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
X-List-Received-Date: Tue, 18 Jan 2005 18:58:57 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> In the netboot case, we can boot like this:
> 	boot net:192.168.0.1,grubof,192.168.0.2

What does this mean?  The first IP address is the server, the second
is our own?

> Inside grub, /chosen/bootpath looks like this:
> 	/pci@1f,0/pci@1,1/network@1,1
>
> [So let's pretend we don't have any problem with commas or syntax (as
> that is the subject of the other mail), and we set the "prefix"
> variable to be "net" or "(nd0)" or whatever you like.]
>
> Now we want to retrieve grub.conf. However, we can't just stick
> "grub.conf" on the end of that string and expect it to work:
> "(nd0)/grub.conf" would become "net:,grub.conf" to the OF driver, and
> now we have lost the server and client IP addresses.

For GRUB Legacy there is the ifconfig command to configure the device.

> This suggests that we need to preserve a separated device specifier,
> rather than flattening it into a string. The specifier must keep the
> device path and device arguments separated, for later recombination
> with the new filename.
>
> struct device {
> 	char *device_path = "net"
> 	char *args = ["192.168.0.1", NULL, "192.168.0.2"]
> }

How about the data member of grub_dev?

> ... and the grub Open Firmware driver knows to insert "filename" into
> args[1].

It would be nice if it can be kept hidden from the user that OF is
used and make it work like GRUB Legacy did or so.

Thanks,
Marco




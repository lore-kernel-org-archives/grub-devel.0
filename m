Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJPhj-0008Ce-Lj
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 03:50:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJPhh-0008CL-Nc
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:50:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJPhe-0008C9-At
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:50:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJPhe-0008C6-5s
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:50:54 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <mgerards@xs4all.nl>) id 1JJPhd-00009k-RS
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:50:53 -0500
Received: from smtp-vbr8.xs4all.nl ([194.109.24.28])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JJPhd-0000ir-7F
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:50:53 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0S8oi0E020955;
	Mon, 28 Jan 2008 09:50:49 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080127091257.GB13434@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 28 Jan 2008 09:52:10 +0100
In-Reply-To: <20080127091257.GB13434@thorin> (Robert Millan's message of "Sun, 
	27 Jan 2008 10:12:57 +0100")
Message-ID: <87myqqxrgl.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by mx20.gnu.org: FreeBSD 4.6-4.9
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Cc: devel@lists.laptop.org
Subject: Re: status of GRUB on XO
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
X-List-Received-Date: Mon, 28 Jan 2008 08:50:58 -0000

Robert Millan <rmh@aybabtu.com> writes:

Hi Robert,

> Reporting current status of GRUB on XO:
>
>   - Missing some parts of AT keyboard driver (arrows don't work).

Is this a general issue with your driver?  For arrow keys you need to
process multiple scancodes, IIRC.

>   - Can only access SD cards (via OFW callbacks), in any of the filesystems
>     supported by GRUB.  Accessing the NAND or USB drives will require adding
>     new drivers (I expect the latter will come soon, since it is also needed
>     on i386-pc).

What kind of interface does the NAND drive have?  ATA? ;-)

>   - Supports serial terminal (I couldn't try this on real hardware, but I
>     assume it works).

So this is not an issue now?

>   - Loader only supports Multiboot2 images for now.

There are multiboot kernels already? :-)

It would be nice if something like Xen will be converted to
multiboot2.

--
Marco




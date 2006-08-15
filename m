Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GCxaq-0005g5-JC
	for mharc-grub-devel@gnu.org; Tue, 15 Aug 2006 08:00:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GCxal-0005eg-1c
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:00:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GCxaf-0005bT-EO
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:00:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GCxad-0005at-H7
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:00:11 -0400
Received: from [194.109.24.27] (helo=smtp-vbr7.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GCxgf-00057P-0U
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:06:25 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr7.xs4all.nl (8.13.6/8.13.6) with ESMTP id k7FC096j038018
	for <grub-devel@gnu.org>; Tue, 15 Aug 2006 14:00:10 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87lkpszn0s.wl%jeroen@vrijschrift.org>
	<874pweck2r.wl%jeroen@vrijschrift.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 15 Aug 2006 14:06:08 +0200
In-Reply-To: <874pweck2r.wl%jeroen@vrijschrift.org> (Jeroen Dekkers's message
	of "Tue, 15 Aug 2006 13:30:36 +0200")
Message-ID: <87y7tqp5jj.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Support for reading LVM volumes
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
X-List-Received-Date: Tue, 15 Aug 2006 12:00:22 -0000

Jeroen Dekkers <jeroen@vrijschrift.org> writes:

> At Sun, 13 Aug 2006 17:13:55 +0200,
> Jeroen Dekkers wrote:
>> I'm going to work on adding support for LVM to grub-setup now. That's
>> the last remaining thing in my SoC project.
>
> This is done now. This means I've finished all the things for my SoC
> project. What I've written is a raid module that is able to read RAID
> arrays and LVM module that can read LVM volumes, so GRUB is able to
> read files (GRUB modules, kernels, etc) from RAID/LVM. Grub-setup has
> code that detects that the GRUB root is on a LVM or RAID device and
> will embed GRUB after the MBR. It will set the prefix so that the GRUB
> kernel can find the rest of the modules and configuration files.

Congratulations!  Thanks a lot for your contribution. :-)

--
Marco




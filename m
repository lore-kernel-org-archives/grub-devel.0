Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FVppj-0007iI-5r
	for mharc-grub-devel@gnu.org; Tue, 18 Apr 2006 09:01:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FVpph-0007h9-DC
	for grub-devel@gnu.org; Tue, 18 Apr 2006 09:01:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FVppf-0007ga-Q7
	for grub-devel@gnu.org; Tue, 18 Apr 2006 09:01:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FVppf-0007gO-4g
	for grub-devel@gnu.org; Tue, 18 Apr 2006 09:01:27 -0400
Received: from [194.109.24.32] (helo=smtp-vbr12.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FVpqX-0008Px-CB
	for grub-devel@gnu.org; Tue, 18 Apr 2006 09:02:21 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.6/8.13.6) with ESMTP id k3ID1Po3045683
	for <grub-devel@gnu.org>; Tue, 18 Apr 2006 15:01:25 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200604180832.42502.okuji@enbug.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Tue, 18 Apr 2006 15:02:32 +0200
In-Reply-To: <200604180832.42502.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Tue, 18 Apr 2006 08:32:42 +0200")
Message-ID: <877j5n11g7.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: initial commit for EFI platforms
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
X-List-Received-Date: Tue, 18 Apr 2006 13:01:29 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

Hi Okuji,

> As some people know this, I'm working on Intel Mac these days. I have checked 
> in my initial code to the CVS right now. The current code does nearly 
> nothing, but simply displays "test!" on the screen. Although this might sound 
> bogus, this is a big advance, since the test message proves that my ELF to 
> PE32 converter is working fine.

Have you thought already how to share this support with the IA64,
which also uses EFI?  It might be very easy to add IA64 later on if
the code was written carefully.

Thanks,
Marco
 




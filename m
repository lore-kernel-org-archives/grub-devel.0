Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOGSn-0007HC-SQ
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2006 10:50:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOGSm-0007H5-CU
	for grub-devel@gnu.org; Tue, 28 Mar 2006 10:50:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOGSk-0007Ga-Q7
	for grub-devel@gnu.org; Tue, 28 Mar 2006 10:50:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOGSk-0007GP-Jb
	for grub-devel@gnu.org; Tue, 28 Mar 2006 10:50:30 -0500
Received: from [194.109.24.31] (helo=smtp-vbr11.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FOGUV-0007vt-0G
	for grub-devel@gnu.org; Tue, 28 Mar 2006 10:52:19 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr11.xs4all.nl (8.13.6/8.13.6) with ESMTP id k2SFoSqa060938
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 17:50:29 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87mzfaucv9.fsf@hardknott.home.whinlatter.ukfsn.org>
	<78dd8feceb07f278c681b8dca5906864@penguinppc.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Tue, 28 Mar 2006 17:51:04 +0200
In-Reply-To: <78dd8feceb07f278c681b8dca5906864@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 28 Mar 2006 09:24:31 -0600")
Message-ID: <87fyl2600n.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: [patch] Distribute grub-install.in for powerpc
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
X-List-Received-Date: Tue, 28 Mar 2006 15:50:32 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Mar 28, 2006, at 3:39 AM, Roger Leigh wrote:
>
>> The attached patch distributes grub-install.in for powerpc.
>
> Thanks for the patch! However, don't we want to distribute
> grub-install, not grub-install.in?

We distribute it for the PC already, so I think we can better do the
same for the PPC.  So for consistency reasons we either have to
include it, or remove the other.

I think we should distribute all sourcefiles so people can reproduce
everything.  Besides that, grub-install depends on how you configure
GRUB.  Because of that reason we should not distribute it.

--
Marco




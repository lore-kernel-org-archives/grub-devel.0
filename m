Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Et1nA-0003cZ-Ke
	for mharc-grub-devel@gnu.org; Sun, 01 Jan 2006 06:54:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Et1eM-0002my-H1
	for grub-devel@gnu.org; Sun, 01 Jan 2006 06:45:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Et1aH-0002PL-NQ
	for grub-devel@gnu.org; Sun, 01 Jan 2006 06:41:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Et1Zo-0002Mg-FV
	for grub-devel@gnu.org; Sun, 01 Jan 2006 06:40:42 -0500
Received: from [194.109.24.23] (helo=smtp-vbr3.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Et1af-0000hz-Dw
	for grub-devel@gnu.org; Sun, 01 Jan 2006 06:41:33 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr3.xs4all.nl (8.13.3/8.13.3) with ESMTP id k01Bd37q008574
	for <grub-devel@gnu.org>; Sun, 1 Jan 2006 12:39:03 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <W985297393317121136098832@webmail2>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sun, 01 Jan 2006 12:39:10 +0100
In-Reply-To: <W985297393317121136098832@webmail2> (Andre Smith's message of
	"Sun, 01 Jan 2006 07:00:32 +0000")
Message-ID: <87hd8o9nz5.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: GRUB2 Compilation Error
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
X-List-Received-Date: Sun, 01 Jan 2006 11:54:23 -0000

"Andre Smith" <andre-smith@speakeasy.net> writes:

> I attempted to compile GRUB2 on Ubuntu Linux and I got the following message:
>
> make: *** No rule to make target `util/powerpc/ieee1275/grub-install.in', needed by `grub-install'.  Stop.

I think you can fix this by running autoconf.

> As I mentioned, I am new to the development process, but is this as
> simple as it seems; a make rule missing for powerpc ieee1275. I did
> get much further than using my Mac since Linux didn't barf on nested
> functions.

If something is missing, it is generic.

--
Marco




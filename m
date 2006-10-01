Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GU1eO-0007Qb-79
	for mharc-grub-devel@gnu.org; Sun, 01 Oct 2006 09:46:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GU1eM-0007OP-6U
	for grub-devel@gnu.org; Sun, 01 Oct 2006 09:46:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GU1eL-0007MP-38
	for grub-devel@gnu.org; Sun, 01 Oct 2006 09:46:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GU1eK-0007M5-Sw
	for grub-devel@gnu.org; Sun, 01 Oct 2006 09:46:32 -0400
Received: from [194.109.24.32] (helo=smtp-vbr12.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52)
	id 1GU1k4-0007Pp-JA; Sun, 01 Oct 2006 09:52:28 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id k91DkQkG046001;
	Sun, 1 Oct 2006 15:46:27 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E1GTv5F-0005LV-GP@savannah.gnu.org>
	<1159685273.1946.7.camel@diesel>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 01 Oct 2006 15:54:28 +0200
In-Reply-To: <1159685273.1946.7.camel@diesel> (Hollis Blanchard's message of
	"Sun, 01 Oct 2006 01:47:52 -0500")
Message-ID: <87y7s0ta3v.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Cc: jordi@gnu.org
Subject: Re: grub2 ChangeLog kern/ieee1275/ieee1275.c kern/p...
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
X-List-Received-Date: Sun, 01 Oct 2006 13:46:34 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Sun, 2006-10-01 at 06:45 +0000, Hollis Blanchard wrote:
>> 
>>                 * term/ieee1275/ofconsole.c (grub_ofconsole_init): Call
>>                 `grub_ieee1275_interpret'. 
>
> FYI, this commit fixes the problem of video not being initialized on the
> last generation of PowerMacs.

That's great, thanks a lot for fixing this!  I have CC'ed Jordi,
hopefully the problems he encountered are fixed now.

--
Marco




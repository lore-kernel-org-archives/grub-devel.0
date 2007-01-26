Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HATXN-0008Vc-QS
	for mharc-grub-devel@gnu.org; Fri, 26 Jan 2007 11:02:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HATXN-0008Uw-04
	for grub-devel@gnu.org; Fri, 26 Jan 2007 11:02:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HATXL-0008Rm-Hc
	for grub-devel@gnu.org; Fri, 26 Jan 2007 11:02:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HATXL-0008RI-Bx
	for grub-devel@gnu.org; Fri, 26 Jan 2007 11:02:47 -0500
Received: from smtp-vbr11.xs4all.nl ([194.109.24.31])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HATXK-00031J-Lr
	for grub-devel@gnu.org; Fri, 26 Jan 2007 11:02:46 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr11.xs4all.nl (8.13.8/8.13.8) with ESMTP id l0QG2jFj058132
	for <grub-devel@gnu.org>; Fri, 26 Jan 2007 17:02:46 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1169724331.3386.51.camel@pluto>
	<200701261258.20645.okuji@enbug.org> <1169813855.3386.78.camel@pluto>
Mail-Copies-To: mgerards@xs4all.nl
Date: Fri, 26 Jan 2007 17:03:22 +0100
In-Reply-To: <1169813855.3386.78.camel@pluto> (Lubomir Kundrak's message of
	"Fri, 26 Jan 2007 13:17:35 +0100")
Message-ID: <871wlh6aid.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: [PATCH] Making use of argp in GRUB utilities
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
X-List-Received-Date: Fri, 26 Jan 2007 16:02:49 -0000

Lubomir Kundrak <lkundrak@redhat.com> writes:

>> I preferred that libargp would be included in our source tree so that it would 
>> be used when argp is not found in a system, but I guess Marco hasn't done it 
>> yet. This depends on which is more convenient for users, using an external 
>> shared library, or using our own. In GRUB Legacy, I included getopt for *BSD, 
>> and I got positive answers. So I feel that it would be better to include.
>
> Sound reasonable. Would it be of any use if I converted other utils to
> make use of argp in my spare time?

It seems either that Okuji doesn't care or doesn't know yet.  I
personally prefer argp because it is easy to use, flexible and less
work to maintain.  And like you said, less code... less code normally
means less bugs.

So it depends on Okuji what to do.  If he doesn't care I would be
happy with such a patch.

--
Marco




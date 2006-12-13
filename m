Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuUPD-0000tw-Gd
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 08:44:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuUPB-0000rj-8u
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:44:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuUP9-0000pv-DP
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:44:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuUP9-0000pa-6C
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:44:15 -0500
Received: from [194.109.24.26] (helo=smtp-vbr6.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuUP8-0004m8-WF
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:44:15 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr6.xs4all.nl (8.13.8/8.13.8) with ESMTP id kBDDiCRi041447
	for <grub-devel@gnu.org>; Wed, 13 Dec 2006 14:44:13 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <457D964F.9070101@lockie.ca> <87vekgymkh.fsf@xs4all.nl>
	<20061213132522.GG19641@fencepost>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 13 Dec 2006 14:55:25 +0100
In-Reply-To: <20061213132522.GG19641@fencepost> (Thomas Schwinge's message of
	"Wed, 13 Dec 2006 14:25:22 +0100")
Message-ID: <87ejr3zyr6.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: AMD64 configure error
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
X-List-Received-Date: Wed, 13 Dec 2006 13:44:17 -0000

Thomas Schwinge <tschwinge@gnu.org> writes:

Hi Thomas,

> On Wed, Dec 13, 2006 at 02:03:58PM +0100, Marco Gerards wrote:
>> James Lockie <bjlockie@lockie.ca> writes:
>> > checking if start is defined by the compiler... no
>> > checking if _start is defined by the compiler... no
>> > configure: error: neither start nor _start is defined
>> 
>> The reason this happens is that the 64 bits compiler is used to test
>> these things, while we do not need this 64 bits compiler.  This is
>> *VERY* annoying.
>> 
>> Does someone know how we can fix this properly?
>
> If I could get (shell) access to such a 64-bit system, I could have a
> look.

Thanks a lot for this offer!  At the moment I am working on something
for work and have to reboot quite often.  But after this is done I
will give you an account on this box (I guess this will be after the
weekend).

--
Marco




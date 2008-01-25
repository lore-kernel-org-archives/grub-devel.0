Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JIKOs-0002RK-Fk
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2008 03:59:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JIKOp-0002Oi-Rv
	for grub-devel@gnu.org; Fri, 25 Jan 2008 03:58:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JIKOo-0002M4-6n
	for grub-devel@gnu.org; Fri, 25 Jan 2008 03:58:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JIKOo-0002Lq-12
	for grub-devel@gnu.org; Fri, 25 Jan 2008 03:58:58 -0500
Received: from smtp-vbr15.xs4all.nl ([194.109.24.35])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JIKOn-0007d2-Jq
	for grub-devel@gnu.org; Fri, 25 Jan 2008 03:58:57 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr15.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0P8wtSN000193
	for <grub-devel@gnu.org>; Fri, 25 Jan 2008 09:58:56 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4794EC4B.8080301@prolly.org> <200801240949.22350.okuji@enbug.org>
	<20080124124205.GH2249@thorin> <200801242210.14814.okuji@enbug.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Fri, 25 Jan 2008 10:00:17 +0100
In-Reply-To: <200801242210.14814.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Thu, 24 Jan 2008 22:10:14 +0100")
Message-ID: <87bq7al1pa.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: netboot/UNDI status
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
X-List-Received-Date: Fri, 25 Jan 2008 08:59:00 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Thursday 24 January 2008 13:42, Robert Millan wrote:
>> Well, if we can collaborate by sharing the same driver collection that's
>> even better, of course.  This was done for GRUB Legacy, right?
>
> Sure. I had a very short conversation with gpxe developers last year, and we 
> have agreed that we should share work. In GRUB Legacy, we tried to keep 
> etherboot drivers as intact as possible, and we contributed back by providing 
> bug fixes. IMO, this should be continued in GRUB 2 as well.

Please correct me if I am wrong, but aren't some files licensed under
the GPL, with an additional demand that you shouldn't use it outside
etherboot?

I will have to check this to be sure.  But something to wrap their
drivers for GRUB 2 so it cooperates would be nice...  I just do not
like glue code that much...

--
Marco




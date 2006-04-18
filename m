Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FVquC-0000eF-CZ
	for mharc-grub-devel@gnu.org; Tue, 18 Apr 2006 10:10:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FVquA-0000bM-8I
	for grub-devel@gnu.org; Tue, 18 Apr 2006 10:10:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FVqu8-0000Yj-1x
	for grub-devel@gnu.org; Tue, 18 Apr 2006 10:10:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FVqu7-0000YP-RH
	for grub-devel@gnu.org; Tue, 18 Apr 2006 10:10:07 -0400
Received: from [194.109.24.32] (helo=smtp-vbr12.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FVqv0-0007yd-MK
	for grub-devel@gnu.org; Tue, 18 Apr 2006 10:11:03 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.6/8.13.6) with ESMTP id k3IEA5VZ000551
	for <grub-devel@gnu.org>; Tue, 18 Apr 2006 16:10:06 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <8C8310592E4DD3B-2074-90B1@mblkn-m17.sysops.aol.com>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Tue, 18 Apr 2006 16:11:27 +0200
In-Reply-To: <8C8310592E4DD3B-2074-90B1@mblkn-m17.sysops.aol.com>
	(wbanks79@netscape.net's message of "Tue,
	18 Apr 2006 09:46:05 -0400")
Message-ID: <87y7y3ynw0.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: GRUB2 fs support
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
X-List-Received-Date: Tue, 18 Apr 2006 14:10:10 -0000

wbanks79@netscape.net writes:

> I was wondering if someone is actively working on the reiserfs support
> for grub2
> and if not that I'd be able to attempt this task.

No, not at the moment.  Do you want to work on reiser3 or reiser4?

Some people suggested using the namesys library for adding reiser4
support, but I do not think it is a good option because it is rather
big.  Hopefully the on disk datastructures for reiser4 are quite
stable (as in fixed).

If you have questions about the GRUB 2 part of the job, feel free to
contact me, either by mail or via IRC.

--
Marco




Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuTbP-0004rZ-1T
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 07:52:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuTbN-0004qk-IO
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:52:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuTbM-0004pn-F1
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:52:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuTbM-0004pj-AM
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:52:48 -0500
Received: from [194.109.24.28] (helo=smtp-vbr8.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuTbM-0007zK-7q
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:52:48 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.8/8.13.8) with ESMTP id kBDCqknU002963
	for <grub-devel@gnu.org>; Wed, 13 Dec 2006 13:52:46 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <457D964F.9070101@lockie.ca>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 13 Dec 2006 14:03:58 +0100
In-Reply-To: <457D964F.9070101@lockie.ca> (James Lockie's message of "Mon, 11
	Dec 2006 12:33:03 -0500")
Message-ID: <87vekgymkh.fsf@xs4all.nl>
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
X-List-Received-Date: Wed, 13 Dec 2006 12:52:49 -0000

James Lockie <bjlockie@lockie.ca> writes:

> checking if start is defined by the compiler... no
> checking if _start is defined by the compiler... no
> configure: error: neither start nor _start is defined

The reason this happens is that the 64 bits compiler is used to test
these things, while we do not need this 64 bits compiler.  This is
*VERY* annoying.

Does someone know how we can fix this properly?  And please don't come
with the add libraries bullshit, I won't do this.  GRUB 2 used to
compile fine to me, after which it was broken about 6 months ago.
This makes it very hard/annoying to me to work on GRUB 2 because my
primary systems are x86_64.

--
Marco




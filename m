Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSb3P-0003N6-GJ
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 13:19:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSb3N-0003LK-OD
	for grub-devel@gnu.org; Mon, 11 Aug 2008 13:19:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSb3L-0003Ib-Sq
	for grub-devel@gnu.org; Mon, 11 Aug 2008 13:19:33 -0400
Received: from [199.232.76.173] (port=48499 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSb3L-0003IP-OB
	for grub-devel@gnu.org; Mon, 11 Aug 2008 13:19:31 -0400
Received: from smtp-vbr15.xs4all.nl ([194.109.24.35]:4127)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KSb3L-0003F4-0T
	for grub-devel@gnu.org; Mon, 11 Aug 2008 13:19:31 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr15.xs4all.nl (8.13.8/8.13.8) with ESMTP id m7BHJTfo095500
	for <grub-devel@gnu.org>; Mon, 11 Aug 2008 19:19:30 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48a04fce.3c432c0a.185e.ffffe7e9SMTPIN_ADDED@mx.google.com>
	<4EDC0971DA234DE69A57C17D30812C79@hp2003>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 11 Aug 2008 19:22:53 +0200
In-Reply-To: <4EDC0971DA234DE69A57C17D30812C79@hp2003> (y. volta's message of
	"Mon, 11 Aug 2008 23:41:38 +0800")
Message-ID: <87hc9r8o0i.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] add pkzip support for gzio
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
X-List-Received-Date: Mon, 11 Aug 2008 17:19:34 -0000

Hi,

"y.volta" <y.volta@gmail.com> writes:

>     i've made a little patch for pkziped ( deflate mode ) file. by
> using this, we can have both gunzip and pkunzip supported: they have
> only header different with the same file. ;-)
>
>     please note, if your file is too small, pkzip will not compress it
> but store the orginal data to the output file.

Isn't this patented?

--
Marco




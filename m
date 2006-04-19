Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWCNM-0002pc-Vb
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 09:05:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWCNK-0002pO-SN
	for grub-devel@gnu.org; Wed, 19 Apr 2006 09:05:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWCNI-0002ow-9j
	for grub-devel@gnu.org; Wed, 19 Apr 2006 09:05:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWCNI-0002ot-6a
	for grub-devel@gnu.org; Wed, 19 Apr 2006 09:05:40 -0400
Received: from [194.109.24.26] (helo=smtp-vbr6.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FWCOO-0005yK-Kx
	for grub-devel@gnu.org; Wed, 19 Apr 2006 09:06:48 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr6.xs4all.nl (8.13.6/8.13.6) with ESMTP id k3JD5X1I014215
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 15:05:36 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <Pine.LNX.4.64.0604191910210.7064@boston.corp.fedex.com>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Wed, 19 Apr 2006 15:06:57 +0200
In-Reply-To: <Pine.LNX.4.64.0604191910210.7064@boston.corp.fedex.com> (Jeff
	Chua's message of "Wed, 19 Apr 2006 19:16:37 +0800 (SGT)")
Message-ID: <8764l5emtq.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: 1) too big kernel on 1.92. 2) unrecognized: %lex-param.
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
X-List-Received-Date: Wed, 19 Apr 2006 13:05:43 -0000

Jeff Chua <jeff84@silk.corp.fedex.com> writes:

> I tried to use the latest CVS, but got the following errors when
> compiling ...
>
>
> include/grub/script.h:27:29: grub_script.tab.h: No such file or directory
>
> bison -d -p grub_script_yy -b grub_script ./normal/parser.y
> ./normal/parser.y:54: unrecognized: %lex-param
> ./normal/parser.y:54:    Skipping to next %
> ./normal/parser.y:55: unrecognized: %parse-param
> ./normal/parser.y:55:    Skipping to next %

Which bison version do you use?

I have bison version 2.0.

--
Marco




Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GupOD-0005eq-0z
	for mharc-grub-devel@gnu.org; Thu, 14 Dec 2006 07:08:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GupOA-0005df-N5
	for grub-devel@gnu.org; Thu, 14 Dec 2006 07:08:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GupO8-0005bo-Qq
	for grub-devel@gnu.org; Thu, 14 Dec 2006 07:08:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GupO8-0005bk-OP
	for grub-devel@gnu.org; Thu, 14 Dec 2006 07:08:36 -0500
Received: from [194.109.24.21] (helo=smtp-vbr1.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GupO8-0003Hi-1x
	for grub-devel@gnu.org; Thu, 14 Dec 2006 07:08:36 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr1.xs4all.nl (8.13.8/8.13.8) with ESMTP id kBEC8Yd8038769
	for <grub-devel@gnu.org>; Thu, 14 Dec 2006 13:08:35 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20061022144651.GD6928@fencepost>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 14 Dec 2006 13:19:49 +0100
In-Reply-To: <20061022144651.GD6928@fencepost> (Thomas Schwinge's message of
	"Sun, 22 Oct 2006 16:46:51 +0200")
Message-ID: <87ejr27jq2.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Conditionally building `grub-emu'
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
X-List-Received-Date: Thu, 14 Dec 2006 12:08:39 -0000

Thomas Schwinge <tschwinge@gnu.org> writes:

Hi Thomas,

> On request / suggestion / whatever ;-) of Marco I created the following
> patch.

Thanks a lot for doing this!

[...]

> The only remaining problem --- which only happens if building without
> having `grub-emu' enabled --- is the following one:

[...]

Is this fixed already by what Okuji proposed (and possibly committed)?

--
Marco




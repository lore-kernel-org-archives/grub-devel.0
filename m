Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1COu1B-0002qE-Mv
	for mharc-grub-devel@gnu.org; Tue, 02 Nov 2004 03:27:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1COu18-0002pk-5o
	for grub-devel@gnu.org; Tue, 02 Nov 2004 03:27:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1COu17-0002pR-GE
	for grub-devel@gnu.org; Tue, 02 Nov 2004 03:27:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1COu17-0002pG-CX
	for grub-devel@gnu.org; Tue, 02 Nov 2004 03:27:49 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1COtsk-0000nx-CG
	for grub-devel@gnu.org; Tue, 02 Nov 2004 03:19:10 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 5F612984C
	for <grub-devel@gnu.org>; Tue,  2 Nov 2004 09:15:58 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 23775-01 for <grub-devel@gnu.org>;
	Tue,  2 Nov 2004 09:15:56 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 358F39848
	for <grub-devel@gnu.org>; Tue,  2 Nov 2004 09:15:56 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id E5565C046
	for <grub-devel@gnu.org>; Tue,  2 Nov 2004 09:15:55 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <FB6B44E7-2C9A-11D9-8335-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 02 Nov 2004 09:15:57 +0000
In-Reply-To: <FB6B44E7-2C9A-11D9-8335-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 2 Nov 2004 00:46:53 -0600")
Message-ID: <87y8hkehma.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] fix keyboard read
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
X-List-Received-Date: Tue, 02 Nov 2004 08:27:50 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> This patch fixes keyboard input on the briQ; with the existing code it
> tends to loop forever printing the same character. The "read" method
> returns 0 *or* a negative number on failure. Apparently CodeGen uses
> negative numbers in their firmware, while I guess Apple does not (or
> we would have seen this problem long ago).

Did you test the patch on both the old world and new world
macintoshes?

> 2004-11-02  Hollis Blanchard  <hollis@penguinppc.org>
>
>          * term/powerpc/ieee1275/ofconsole.c (grub_ofconsole_readkey):
> Test
>          `actual' for negativity.

The changelog does not seem to be formatted correctly, or why does it
looks messed up here?

Thanks,
Marco




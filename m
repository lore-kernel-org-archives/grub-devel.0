Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EtW2V-00050B-NM
	for mharc-grub-devel@gnu.org; Mon, 02 Jan 2006 15:12:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EtW2T-0004yR-CS
	for grub-devel@gnu.org; Mon, 02 Jan 2006 15:12:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EtW2Q-0004xi-Lw
	for grub-devel@gnu.org; Mon, 02 Jan 2006 15:12:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EtW2Q-0004xf-I0
	for grub-devel@gnu.org; Mon, 02 Jan 2006 15:12:14 -0500
Received: from [194.109.24.22] (helo=smtp-vbr2.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EtW3W-0001gg-Mo
	for grub-devel@gnu.org; Mon, 02 Jan 2006 15:13:23 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr2.xs4all.nl (8.13.3/8.13.3) with ESMTP id k02KANEG045763
	for <grub-devel@gnu.org>; Mon, 2 Jan 2006 21:10:25 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <247878a1a3ba32e60a89ff5f7a9272ab@penguinppc.org>
	<87slst871q.fsf@xs4all.nl>
	<a564c1d26ef2b0298483ba6952786faf@penguinppc.org>
	<87mzie5zc0.fsf@xs4all.nl>
	<2a1f26550bcf5fa3c91fa4f9342b8267@penguinppc.org>
	<87bqyu5xf4.fsf@xs4all.nl>
	<3db920de53672a5a46ebe46ecbec9b37@penguinppc.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Mon, 02 Jan 2006 21:10:24 +0100
In-Reply-To: <3db920de53672a5a46ebe46ecbec9b37@penguinppc.org> (Hollis
	Blanchard's message of "Mon, 2 Jan 2006 14:03:26 -0600")
Message-ID: <874q4mjsr3.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: [patch] memory commands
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
X-List-Received-Date: Mon, 02 Jan 2006 20:12:17 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Jan 2, 2006, at 11:53 AM, Marco Gerards wrote:
>
>> How about trap?  I didn't understand that part.  In that case you
>> write the trap instruction to that address?  Shouldn't you flush the
>> instruction cache in that case?
>
> Yes, and I do.

Oh, I must have read over it, sorry.

>> Have you considered adding a feature so instead of an address a symbol
>> name can be used? :-)
>
> So far I haven't wanted a feature like that, but in the future it
> could be added.

Right.

--
Marco




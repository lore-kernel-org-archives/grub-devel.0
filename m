Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CyGyM-0002Oy-Tx
	for mharc-grub-devel@gnu.org; Mon, 07 Feb 2005 17:03:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CyGyH-0002LY-TR
	for grub-devel@gnu.org; Mon, 07 Feb 2005 17:03:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CyGyB-0002IY-4d
	for grub-devel@gnu.org; Mon, 07 Feb 2005 17:03:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CyGyA-0002Hj-UP
	for grub-devel@gnu.org; Mon, 07 Feb 2005 17:02:58 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CyGiP-0006Z0-7g
	for grub-devel@gnu.org; Mon, 07 Feb 2005 16:46:41 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id AC0D99899
	for <grub-devel@gnu.org>; Mon,  7 Feb 2005 22:46:40 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 00638-03 for <grub-devel@gnu.org>;
	Mon,  7 Feb 2005 22:46:38 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id B019C9859
	for <grub-devel@gnu.org>; Mon,  7 Feb 2005 22:46:38 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 71C07C045
	for <grub-devel@gnu.org>; Mon,  7 Feb 2005 22:46:38 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <41D837A2.7080501@yahoo.fr> <41EFE2D6.7070302@yahoo.fr>
	<87sm4kqj8s.fsf@marco.marco-g.com> <4207BB1D.9040400@yahoo.fr>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 07 Feb 2005 21:46:44 +0000
In-Reply-To: <4207BB1D.9040400@yahoo.fr> (Vincent Pelletier's message of
	"Mon, 07 Feb 2005 20:01:49 +0100")
Message-ID: <878y60t54r.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [PATCH] sun partition map support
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
X-List-Received-Date: Mon, 07 Feb 2005 22:03:09 -0000

Vincent Pelletier <subdino2004@yahoo.fr> writes:

> Here is the second version, with changes requested by Marco.

Great!  Thanks! :)

This patch will be committed on Friday, if I don't hear anything
before then.

> 2005-02-07  Vincent Pelletier  <subdino2004@yahoo.fr>
> ~    * partmap/sun.c: File added.
> ~    * conf/i386-pc.rmk: References to partmap/sun.c added.
> ~      include/grub/partition.h, util/grub-emu.c: Likewise.

It's not clear where it got added from this.  I'll fix this when
committing the patch.

> References to sun partition map may also have to be added to apple rmk
> file, but as I can't test it I didn't.

Sure, I'll do that.

In the code you had:

+  p = (struct grub_partition *) grub_malloc (sizeof (struct grub_partition));
+  if (p)
+    {

That indents a huge block of code.  I will change that to:

+  p = (struct grub_partition *) grub_malloc (sizeof (struct grub_partition));
+  if (!p)
+    return grub_errno;

Please send patches using the content-type text/x-patch.  You send it
as audio/x-mp3 so it started some audio player here when I tried
viewing it. :-/

Thanks,
Marco




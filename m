Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Clpgu-00080P-H8
	for mharc-grub-devel@gnu.org; Tue, 04 Jan 2005 09:29:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Clpgr-0007zy-QK
	for grub-devel@gnu.org; Tue, 04 Jan 2005 09:29:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Clpgp-0007zJ-Uk
	for grub-devel@gnu.org; Tue, 04 Jan 2005 09:29:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Clpgp-0007zG-R4
	for grub-devel@gnu.org; Tue, 04 Jan 2005 09:29:39 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ClpU5-0005pA-Bp
	for grub-devel@gnu.org; Tue, 04 Jan 2005 09:16:29 -0500
Received: from vscan-ca.han.nl (mars.han.nl [145.74.129.116])
	by mail-cn.han.nl (Postfix) with ESMTP id 15D308521
	for <grub-devel@gnu.org>; Tue,  4 Jan 2005 15:10:29 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.51])
	by vscan-ca.han.nl (mars.han.nl [145.74.129.116]) (amavisd-new,
	port 10024)
	with LMTP id 06542-01-90; Tue,  4 Jan 2005 15:10:26 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 0711E8AD6; Tue,  4 Jan 2005 15:10:26 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id 9FDE7C05B; Tue,  4 Jan 2005 15:10:25 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050103031209.GA28369@miracle> <87is6e7j52.fsf@marco.marco-g.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 04 Jan 2005 14:09:55 +0000
In-Reply-To: <87is6e7j52.fsf@marco.marco-g.com> (Marco Gerards's message of
	"Mon, 03 Jan 2005 13:10:49 +0000")
Message-ID: <87pt0ljnf0.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-ca.han.nl
Cc: 
Subject: Re: grub-mkimage and module loading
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
X-List-Received-Date: Tue, 04 Jan 2005 14:29:42 -0000

Marco Gerards <metgerards@student.han.nl> writes:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> This is the updated version of the mkimage patch for PPC. It has been
>> tested on PowerPC, but only compile-tested on x86.
>
> Really nice.  Thanks a lot!
>
> There are still a few issues with this patch, but all of those are
> quite small.  I will review it once again and commit this patch.
>
> In the meanwhile I will try to fix the PC port, if it was broken.
> Hopefully I have time to do this today, otherwise it will be tomorrow.

I have committed the patch, even without testing.  The PC port is for
the moment officially broken. :)

I will fix this today and perhaps tomorrow if it takes a bit more
time, so don't worry about that.

Thanks,
Marco




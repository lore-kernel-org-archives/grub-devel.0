Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CacWp-0005k4-7v
	for mharc-grub-devel@gnu.org; Sat, 04 Dec 2004 11:12:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CacWm-0005iL-L2
	for grub-devel@gnu.org; Sat, 04 Dec 2004 11:12:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CacWl-0005hV-NK
	for grub-devel@gnu.org; Sat, 04 Dec 2004 11:12:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33)
	id 1CacWl-0005hE-Ie; Sat, 04 Dec 2004 11:12:55 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34)
	id 1CacMd-0007qU-B4; Sat, 04 Dec 2004 11:02:27 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 5863EB9CC; Sat,  4 Dec 2004 16:40:12 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 04520-04; Sat,  4 Dec 2004 16:40:10 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id A5829B9C4; Sat,  4 Dec 2004 16:40:09 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id 23A37C05C; Sat,  4 Dec 2004 16:40:09 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87actg8ehq.fsf@marco.marco-g.com>
	<87oehn5a94.fsf@marco.marco-g.com> <87u0r7cjcr.fsf@marco.marco-g.com>
	<200412031818.45358.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 04 Dec 2004 15:39:02 +0000
In-Reply-To: <200412031818.45358.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Fri, 3 Dec 2004 18:18:45 +0100")
Message-ID: <874qj2xecp.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Cc: savannah-hackers@gnu.org
Subject: Re: Partition modules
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
X-List-Received-Date: Sat, 04 Dec 2004 16:12:57 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Tuesday 30 November 2004 18:55, Marco Gerards wrote:
>> Until now no-one replied.  I will apply this patch next Thursday if
>> no one reports a problem with it.
>
> Sorry. I just forgot to reply. Your patch is ok for me.

For some reason I can not commit this patch.  I get the following
message:

cvs commit: [15:39:54] waiting for uid65534's lock in /cvsroot/grub/grub2/disk/powerpc/ieee1275

Can someone please help me with this problem?

Thanks,
Marco




Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CafGF-00006f-JY
	for mharc-grub-devel@gnu.org; Sat, 04 Dec 2004 14:08:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CafGC-000051-1s
	for grub-devel@gnu.org; Sat, 04 Dec 2004 14:08:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CafG8-0008V9-Hl
	for grub-devel@gnu.org; Sat, 04 Dec 2004 14:07:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33)
	id 1CafG8-0008TU-Fh; Sat, 04 Dec 2004 14:07:56 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34)
	id 1Caf66-0005ch-Bl; Sat, 04 Dec 2004 13:57:34 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 4CE39935C; Sat,  4 Dec 2004 19:42:56 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 27421-03; Sat,  4 Dec 2004 19:42:54 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id BC5028CA6; Sat,  4 Dec 2004 19:42:53 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id A1D58C065; Sat,  4 Dec 2004 19:42:51 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: "Michael J. Flickinger" <mjflick@gnu.org>
References: <87actg8ehq.fsf@marco.marco-g.com>
	<200412031818.45358.okuji@enbug.org>
	<874qj2xecp.fsf@marco.marco-g.com>
	<200412041230.17136.mjflick@gnu.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 04 Dec 2004 18:41:44 +0000
In-Reply-To: <200412041230.17136.mjflick@gnu.org> (Michael J. Flickinger's
	message of "Sat, 4 Dec 2004 12:30:17 -0500")
Message-ID: <87mzwtx5w7.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Cc: The development of GRUB 2 <grub-devel@gnu.org>, savannah-hackers@gnu.org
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
X-List-Received-Date: Sat, 04 Dec 2004 19:08:01 -0000

"Michael J. Flickinger" <mjflick@gnu.org> writes:

>> cvs commit: [15:39:54] waiting for uid65534's lock in
>> /cvsroot/grub/grub2/disk/powerpc/ieee1275
>>
>> Can someone please help me with this problem?
>>
> This should be fixed now.

It is, thanks a lot.  The patch is applied now.

Thanks,
Marco




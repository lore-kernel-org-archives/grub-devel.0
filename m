Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Cda8J-0002Q1-6v
	for mharc-grub-devel@gnu.org; Sun, 12 Dec 2004 15:15:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Cda8F-0002NZ-8r
	for grub-devel@gnu.org; Sun, 12 Dec 2004 15:15:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Cda8E-0002N1-AV
	for grub-devel@gnu.org; Sun, 12 Dec 2004 15:15:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Cda8E-0002My-8D
	for grub-devel@gnu.org; Sun, 12 Dec 2004 15:15:50 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CdZxo-0001AB-Vs
	for grub-devel@gnu.org; Sun, 12 Dec 2004 15:05:05 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 5AAEB8CE4
	for <grub-devel@gnu.org>; Sun, 12 Dec 2004 20:58:12 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 11249-10 for <grub-devel@gnu.org>;
	Sun, 12 Dec 2004 20:58:09 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 8844A8B48
	for <grub-devel@gnu.org>; Sun, 12 Dec 2004 20:58:09 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 47994C057
	for <grub-devel@gnu.org>; Sun, 12 Dec 2004 20:58:09 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <41BCA01E.7090305@yahoo.fr>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 12 Dec 2004 19:57:10 +0000
In-Reply-To: <41BCA01E.7090305@yahoo.fr> (Vincent Pelletier's message of
	"Sun, 12 Dec 2004 20:46:38 +0100")
Message-ID: <87oegzffxl.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: SPT& &bugreport about ext2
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
X-List-Received-Date: Sun, 12 Dec 2004 20:15:51 -0000

Vincent Pelletier <subdino2004@yahoo.fr> writes:

Hi Vincent,

Thanks a lot for your bug report.

> I found that it cames from a grub_free call in the last lines of
> grub_ext2_dir function, and caused by "grub_ext2_iterate_dir (fdiro,
> iterate);".

Ok, I will have a look at this and fix this ASAP.

> Moreover, the "fail" label is reached when data malloc fails, so it
> tries to free an unallocated area in case of problem.

It is no problem to call grub_free when the pointer is a null pointer.

Thanks,
Marco




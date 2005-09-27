Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EKLjw-0003PG-SV
	for mharc-grub-devel@gnu.org; Tue, 27 Sep 2005 16:07:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EKLjr-0003LU-I1
	for grub-devel@gnu.org; Tue, 27 Sep 2005 16:07:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EKLji-0003Fa-Fe
	for grub-devel@gnu.org; Tue, 27 Sep 2005 16:07:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EKLjh-00036t-Sx
	for grub-devel@gnu.org; Tue, 27 Sep 2005 16:07:34 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EKLaz-0002NG-Sk
	for grub-devel@gnu.org; Tue, 27 Sep 2005 15:58:34 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id DCB668F40
	for <grub-devel@gnu.org>; Tue, 27 Sep 2005 21:58:32 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 24177-05 for <grub-devel@gnu.org>;
	Tue, 27 Sep 2005 21:58:32 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 10BD78B51
	for <grub-devel@gnu.org>; Tue, 27 Sep 2005 21:58:32 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id C447CC045
	for <grub-devel@gnu.org>; Tue, 27 Sep 2005 21:58:31 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <433937D7.30748.AAAC1F@localhost>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 27 Sep 2005 21:58:32 +0200
In-Reply-To: <433937D7.30748.AAAC1F@localhost> (Joseph M. Dupre's message of
	"Tue, 27 Sep 2005 12:15:19 -0700")
Message-ID: <87d5mu1dw7.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Is Disk-on-Chip (DOC) support planned?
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
X-List-Received-Date: Tue, 27 Sep 2005 20:07:45 -0000

"Joseph M Dupre (AVAB Inc.)" <dupre@avab.com> writes:

> Q: Is there any intent to incorporate Disk-on-Chip support within 
> future releases of grub?
>
> For a while there was a patch maintained by the Linux MTD developers 
> (http://www.linux-mtd.infradead.org) to enable GRUB to boot from a 
> Disk-on-Chip (DOC) flash device.  The most recent patch was for grub-
> 2003-11-10.  There appears to be multiple dependency problems which 
> makes using this patch today difficult.  (Specific versions of GCC, 
> autoconf and automake are required to build).
>
> If there was a DOC patch that worked with the curent grub CVS, would 
> you consider incorporating it? 

The patch you are talking about is for GRUB Legacy, this mailinglist
is about GRUB 2.

Personally I wouldn't mind such support.  Can you please describe what
this support means?  I assume it is just a filesystem that needs to be
supported?  I don't have the hardware, but implementing the filesystem
should be easy if someone can give me an image of a filesystem.

--
Marco





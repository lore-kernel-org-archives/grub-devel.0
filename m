Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Crdq1-0005Mh-IS
	for mharc-grub-devel@gnu.org; Thu, 20 Jan 2005 10:03:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CrdoM-0004FV-IQ
	for grub-devel@gnu.org; Thu, 20 Jan 2005 10:01:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CrdoI-0004CN-FZ
	for grub-devel@gnu.org; Thu, 20 Jan 2005 10:01:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CrdoG-00043H-C5
	for grub-devel@gnu.org; Thu, 20 Jan 2005 10:01:20 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CrdU2-0004Qx-1E
	for grub-devel@gnu.org; Thu, 20 Jan 2005 09:40:26 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 329AF8B1F
	for <grub-devel@gnu.org>; Thu, 20 Jan 2005 15:37:40 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 19726-04 for <grub-devel@gnu.org>;
	Thu, 20 Jan 2005 15:37:39 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 4630E8D9B
	for <grub-devel@gnu.org>; Thu, 20 Jan 2005 15:37:39 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 1066AC045
	for <grub-devel@gnu.org>; Thu, 20 Jan 2005 15:37:39 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <41CB1C53.4000501@yahoo.fr>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 20 Jan 2005 14:37:25 +0000
In-Reply-To: <41CB1C53.4000501@yahoo.fr> (Vincent Pelletier's message of
	"Thu, 23 Dec 2004 20:28:19 +0100")
Message-ID: <874qhcupy2.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [PATCH] util/i386/pc/grub-setup.c : now sets the config
 partition number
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
X-List-Received-Date: Thu, 20 Jan 2005 15:03:07 -0000

Vincent Pelletier <subdino2004@yahoo.fr> writes:

> 2004-12-23  Vincent Pelletier  <subdino2004@yahoo.fr>
>
> 	* util/i386/pc/grub-setup.c (setup): Add local function
> 	`find_partition_map'.  Initialize and deinitialize the pc
> 	partition map support.  Check for `pc_partition_map' instead
> 	of `pc'.  Correctly access the partition data.

This patch fixes a stupid bug I introduced.  Unless someone has a
problem with this patch, it will be committed on Wednesday.

Thanks,
Marco




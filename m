Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Cw46A-0002Sx-7S
	for mharc-grub-devel@gnu.org; Tue, 01 Feb 2005 14:54:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cw45z-0002Km-NW
	for grub-devel@gnu.org; Tue, 01 Feb 2005 14:53:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cw45t-0002HN-AT
	for grub-devel@gnu.org; Tue, 01 Feb 2005 14:53:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cw45s-0002FK-TB
	for grub-devel@gnu.org; Tue, 01 Feb 2005 14:53:48 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Cw3pC-00012o-Bw
	for grub-devel@gnu.org; Tue, 01 Feb 2005 14:36:34 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 5A6468FE1
	for <grub-devel@gnu.org>; Tue,  1 Feb 2005 20:30:32 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 30879-04 for <grub-devel@gnu.org>;
	Tue,  1 Feb 2005 20:30:30 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 778318FA7
	for <grub-devel@gnu.org>; Tue,  1 Feb 2005 20:30:30 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 334DCC04B
	for <grub-devel@gnu.org>; Tue,  1 Feb 2005 20:30:30 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050201045632.GC3969@zulo.hadrons.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 01 Feb 2005 19:30:28 +0000
In-Reply-To: <20050201045632.GC3969@zulo.hadrons.org> (Guillem Jover's
	message of "Tue, 1 Feb 2005 05:56:32 +0100")
Message-ID: <877jlskrhn.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: new ELF loader module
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
X-List-Received-Date: Tue, 01 Feb 2005 19:54:00 -0000

Guillem Jover <guillem@hadrons.org> writes:

Hi Guillem,

> This patch merges some of the ELF static image loading functionality
> into an independent elf module. Please test on PPC as I've only tested
> this on x86.

Thanks for this patch.  I will comment on it after I tested it.

Thanks,
Marco




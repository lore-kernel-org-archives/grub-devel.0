Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KWuQG-0002Pq-Fu
	for mharc-grub-devel@gnu.org; Sat, 23 Aug 2008 10:49:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KWuQF-0002Pd-Sp
	for grub-devel@gnu.org; Sat, 23 Aug 2008 10:48:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KWuQE-0002PR-EZ
	for grub-devel@gnu.org; Sat, 23 Aug 2008 10:48:59 -0400
Received: from [199.232.76.173] (port=36117 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KWuQE-0002PO-Ag
	for grub-devel@gnu.org; Sat, 23 Aug 2008 10:48:58 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:60361
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1KWuQD-0007bL-HQ
	for grub-devel@gnu.org; Sat, 23 Aug 2008 10:48:57 -0400
Received: from pinux (unknown [77.210.166.177])
	by mail.pina.cat (Postfix) with ESMTP id C4454288F30C3
	for <grub-devel@gnu.org>; Sat, 23 Aug 2008 16:48:55 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id 4C95C19E09; Sat, 23 Aug 2008 16:48:48 +0200 (CEST)
Date: Sat, 23 Aug 2008 16:48:48 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20080823144848.GA25123@pina.cat>
References: <20080823144313.GA24757@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080823144313.GA24757@pina.cat>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Warning if grub.cfg not found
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
X-List-Received-Date: Sat, 23 Aug 2008 14:49:00 -0000


Hi,

On Aug/23/2008, Carles Pina i Estany wrote:

> b) in normal/cmdline.c in grub_cmdline_run if I receive a nested == -1 I
> show the warning

maybe somebody prefers to macrofy this -1 to CFG_GRUB_NOT_FOUND ? Or -1
is clear enough?

Thanks,

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info



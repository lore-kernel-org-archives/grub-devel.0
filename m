Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGv1f-0002wt-3H
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2009 08:50:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGv1c-0002um-Q8
	for grub-devel@gnu.org; Sat, 05 Dec 2009 08:50:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGv1Y-0002rT-R8
	for grub-devel@gnu.org; Sat, 05 Dec 2009 08:50:16 -0500
Received: from [199.232.76.173] (port=46017 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGv1Y-0002rB-H2
	for grub-devel@gnu.org; Sat, 05 Dec 2009 08:50:12 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:40184
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NGv1Y-00018S-1B
	for grub-devel@gnu.org; Sat, 05 Dec 2009 08:50:12 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 4F074288F2FE0
	for <grub-devel@gnu.org>; Sat,  5 Dec 2009 14:50:10 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 4A9E81A9DF; Sat,  5 Dec 2009 13:50:18 +0000 (GMT)
Date: Sat, 5 Dec 2009 13:50:18 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091205135018.GA9765@pina.cat>
References: <20091205095436.GA29725@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091205095436.GA29725@pina.cat>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Grub2 hanging in (my) qemu
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 05 Dec 2009 13:50:17 -0000


Hello,

On Dec/05/2009, Carles Pina i Estany wrote:

> Doing some tests in Grub2 and my qemu (same environtment than some days
> ago): when I move the cursor down in the main menu Grub2 hangs.

I forgot to mention it: Vladimir fixed in in revno 1913.

-- 
Carles Pina i Estany
	http://pinux.info



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GSFr8-00021R-8x
	for mharc-grub-devel@gnu.org; Tue, 26 Sep 2006 12:32:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GSFr6-000209-O5
	for grub-devel@gnu.org; Tue, 26 Sep 2006 12:32:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GSFr3-0001yB-4F
	for grub-devel@gnu.org; Tue, 26 Sep 2006 12:32:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GSFr2-0001y4-St
	for grub-devel@gnu.org; Tue, 26 Sep 2006 12:32:20 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GSFvi-0001fU-Ge
	for grub-devel@gnu.org; Tue, 26 Sep 2006 12:37:10 -0400
Received: from 138.red-62-57-141.user.auna.net ([62.57.141.138]
	helo=khazad.dyndns.org)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GSFqz-0001M2-N9
	for grub-devel@gnu.org; Tue, 26 Sep 2006 18:32:18 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GSFr5-0002xA-UB
	for grub-devel@gnu.org; Tue, 26 Sep 2006 18:32:23 +0200
Date: Tue, 26 Sep 2006 18:32:18 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060926163218.GA11293@khazad.dyndns.org>
References: <20060925100927.GA21876@khazad.dyndns.org>
	<20060926024223.59197.qmail@web32703.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20060926024223.59197.qmail@web32703.mail.mud.yahoo.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: Re: grub 2 on debian amd64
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
X-List-Received-Date: Tue, 26 Sep 2006 16:32:25 -0000

On Mon, Sep 25, 2006 at 07:42:23PM -0700, Colin Lamarre wrote:
> Hi,
> 
> I set out to install grub 2 on a debian/amd64, win2k, xp machine just
> for fun, kinda like the jackass of computing. I don't see any simple
> way, has anyone put together an easy 2 step proc yet? Kew code btw,
> must be difficult to debug, good luck!

If you're using the debian package, grub-install "(hd0)" && update-grub -y
should do.

Except it's broken now =), so wait for next upload or use CVS.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.



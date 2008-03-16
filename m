Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jb0HC-0001gw-DC
	for mharc-grub-devel@gnu.org; Sun, 16 Mar 2008 17:20:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jb0HB-0001fD-9m
	for grub-devel@gnu.org; Sun, 16 Mar 2008 17:20:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jb0HA-0001dl-BH
	for grub-devel@gnu.org; Sun, 16 Mar 2008 17:20:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jb0HA-0001dV-5k
	for grub-devel@gnu.org; Sun, 16 Mar 2008 17:20:16 -0400
Received: from mtaout3.012.net.il ([84.95.2.7])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bhyoram@zahav.net.il>) id 1Jb0H9-0004Qx-Pn
	for grub-devel@gnu.org; Sun, 16 Mar 2008 17:20:16 -0400
Received: from [10.0.0.1] ([192.117.162.160])
	by i_mtaout3.012.net.il (HyperSendmail v2004.12)
	with ESMTPA id <0JXU00FZ7EKCRKS2@i_mtaout3.012.net.il> for
	grub-devel@gnu.org; Sun, 16 Mar 2008 23:33:49 +0200 (IST)
Date: Sun, 16 Mar 2008 23:19:57 +0200
From: yoram bar haim <bhyoram@zahav.net.il>
In-reply-to: <1205700552.10969.15.camel@dv>
X-012-Sender: bhyoram@inter.net.il
To: grub-devel@gnu.org
Message-id: <200803162319.57246.bhyoram@zahav.net.il>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: 7BIT
Content-disposition: inline
References: <200803162241.25560.bhyoram@zahav.net.il>
	<1205700552.10969.15.camel@dv>
User-Agent: KMail/1.9.7
X-detected-kernel: by monty-python.gnu.org: Solaris 9.1
Subject: Re: whereis grub shell ?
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
X-List-Received-Date: Sun, 16 Mar 2008 21:20:17 -0000

On Sunday 16 March 2008 22:49:12 Pavel Roskin wrote:
> On Sun, 2008-03-16 at 22:41 +0200, yoram bar haim wrote:
> > Hello all
> > I am new to this list so I first would like to thank all the people doing
> > good work here.
> > and after that, I complied grub 1.96, and could not find anything look
> > like a grub shell that can be run from user-space. am i missing something
> > here ? where is it ?
>
> It's optional.  Please give "--enable-grub-emu" to configure.  The name
> of the executable is "grub-emu".

I found out how to make it work for me, thanks, it seems to hold when I start 
it without --root-dir

-- 
This message was sent from Debian GNU/Linux lenny/sid



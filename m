Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jb03I-0006WM-Oh
	for mharc-grub-devel@gnu.org; Sun, 16 Mar 2008 17:05:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jb03H-0006Vl-6L
	for grub-devel@gnu.org; Sun, 16 Mar 2008 17:05:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jb03G-0006VW-AX
	for grub-devel@gnu.org; Sun, 16 Mar 2008 17:05:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jb03G-0006VT-7x
	for grub-devel@gnu.org; Sun, 16 Mar 2008 17:05:54 -0400
Received: from mtaout1.012.net.il ([84.95.2.1])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bhyoram@zahav.net.il>) id 1Jb03F-0001SE-Na
	for grub-devel@gnu.org; Sun, 16 Mar 2008 17:05:53 -0400
Received: from [10.0.0.1] ([192.117.162.160])
	by i_mtaout1.012.net.il (HyperSendmail v2004.12)
	with ESMTPA id <0JXU00GDXDWEOBC2@i_mtaout1.012.net.il> for
	grub-devel@gnu.org; Sun, 16 Mar 2008 23:19:27 +0200 (IST)
Date: Sun, 16 Mar 2008 23:05:34 +0200
From: yoram bar haim <bhyoram@zahav.net.il>
In-reply-to: <1205700552.10969.15.camel@dv>
X-012-Sender: bhyoram@inter.net.il
To: grub-devel@gnu.org
Message-id: <200803162305.35112.bhyoram@zahav.net.il>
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
X-List-Received-Date: Sun, 16 Mar 2008 21:05:55 -0000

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

Thanks
I suspected that, but grub-emu just make my terminal show nothing, so I can't 
even tell if it works or not, the only thing I can see is the "verbose" info 
messages.
Well, i guess I will have to start working on this... :)

-- 
This message was sent from Debian GNU/Linux lenny/sid



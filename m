Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KA3qg-0006F8-Ou
	for mharc-grub-devel@gnu.org; Sat, 21 Jun 2008 10:13:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KA3qe-0006Ep-Nv
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:13:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KA3qd-0006Ea-63
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:13:48 -0400
Received: from [199.232.76.173] (port=36729 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KA3qd-0006EX-25
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:13:47 -0400
Received: from aybabtu.com ([69.60.117.155]:42647)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KA3qc-0000pE-NO
	for grub-devel@gnu.org; Sat, 21 Jun 2008 10:13:46 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KA3nw-0003IL-2w
	for grub-devel@gnu.org; Sat, 21 Jun 2008 16:11:00 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KA3qC-0006Oq-AO
	for grub-devel@gnu.org; Sat, 21 Jun 2008 16:13:20 +0200
Date: Sat, 21 Jun 2008 16:13:20 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080621141319.GA24465@thorin>
References: <1213874531.10018.5.camel@localhost> <20080619122137.GB9906@thorin>
	<1213883167.10018.11.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1213883167.10018.11.camel@localhost>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Small fix in i386 grub-setup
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
X-List-Received-Date: Sat, 21 Jun 2008 14:13:49 -0000

On Thu, Jun 19, 2008 at 03:46:07PM +0200, Javier Martín wrote:
> El jue, 19-06-2008 a las 14:21 +0200, Robert Millan escribió:
> > On Thu, Jun 19, 2008 at 01:22:11PM +0200, Javier Martín wrote:
> > > Hi there - I have found that a grub-setup in i386 recently got borked,
> > > and now inserts the core.img filename twice in the path while looking
> > > for it the second time: the program tried to find the file
> > > "/boot/grubcore.img/core.img" which is obviously wrong. This is a fix,
> > > or so I think - it seems the right thing given the function prototype
> > > and it works for me.
> > 
> > Thanks.  Please could you include a ChangeLog entry?
> > 
> 
> Oops. There's a small typo in my ChangeLog entry (pc-grub-setup.c
> instead of pc/grub-setup.c). It has been corrected in this version

Committed, thank you.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)



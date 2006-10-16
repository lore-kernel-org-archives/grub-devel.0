Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GZSlT-0000Co-4D
	for mharc-grub-devel@gnu.org; Mon, 16 Oct 2006 09:44:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GZSlR-0000Ad-Nf
	for grub-devel@gnu.org; Mon, 16 Oct 2006 09:44:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GZSlN-0008UI-Rx
	for grub-devel@gnu.org; Mon, 16 Oct 2006 09:44:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GZSlN-0008Ty-Ng
	for grub-devel@gnu.org; Mon, 16 Oct 2006 09:44:17 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GZSuV-0006DP-HD
	for grub-devel@gnu.org; Mon, 16 Oct 2006 09:53:43 -0400
Received: from [87.219.167.193] (helo=khazad.dyndns.org)
	by aybabtu.com with esmtpsa (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GZSl7-00042J-39
	for grub-devel@gnu.org; Mon, 16 Oct 2006 15:44:01 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GZSlQ-0006RO-Cl
	for grub-devel@gnu.org; Mon, 16 Oct 2006 15:44:20 +0200
Date: Mon, 16 Oct 2006 15:44:20 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061016134420.GC24543@khazad.dyndns.org>
References: <200610151651.32868.okuji@enbug.org>
	<20061015153104.GA12994@coresystems.de>
	<87irilfgkg.wl%jeroen@vrijschrift.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87irilfgkg.wl%jeroen@vrijschrift.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: Re: GRUB 1.95 is released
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
X-List-Received-Date: Mon, 16 Oct 2006 13:44:22 -0000

On Sun, Oct 15, 2006 at 10:51:43PM +0200, Jeroen Dekkers wrote:
> At Sun, 15 Oct 2006 17:31:04 +0200,
> Stefan Reinauer wrote:
> > 
> > * Yoshinori K. Okuji <okuji@enbug.org> [061015 16:51]:
> > > * Number partitions from 1 instead of 0. For instance, the first
> > >   partition of "hd0" is now "hd0,1" but not "hd0,0".
> >  
> > Hm. What's the reason for being inconsistent here?
> > 
> > If changing the partition naming scheme, I would have thought it'd
> > become hd1,1. But why is the first disk 0 and the first partition 1?
> 
> IIRC the BSDs, Solaris and GNU/Hurd start counting with 0 for their
> disks, it might make sense to be consistent with those operating
> systems.

..and Linux starts counting with 'a' which is not closer to 1 than it is to 0
anyway.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.



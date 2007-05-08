Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HlK0Z-0002EE-7P
	for mharc-grub-devel@gnu.org; Tue, 08 May 2007 03:21:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HlK0W-0002Du-Dl
	for grub-devel@gnu.org; Tue, 08 May 2007 03:21:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HlK0T-0002Di-Uq
	for grub-devel@gnu.org; Tue, 08 May 2007 03:21:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HlK0T-0002Df-Od
	for grub-devel@gnu.org; Tue, 08 May 2007 03:21:09 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HlJtP-0005xw-LU
	for grub-devel@gnu.org; Tue, 08 May 2007 03:13:51 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HlJtO-00060E-DN
	for grub-devel@gnu.org; Tue, 08 May 2007 09:13:50 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HlJug-0002PD-MA
	for grub-devel@gnu.org; Tue, 08 May 2007 09:15:10 +0200
Date: Tue, 8 May 2007 09:15:10 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070508071510.GA8960@aragorn>
References: <200705061558.l46Fw22b030347@correoredir01.dinaserver.com>
	<20070507190400.GA23505@aragorn>
	<200705072132.44519.okuji@enbug.org>
	<200705072148.29164.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200705072148.29164.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: floppy image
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
X-List-Received-Date: Tue, 08 May 2007 07:21:13 -0000

On Mon, May 07, 2007 at 09:48:29PM +0200, Yoshinori K. Okuji wrote:
> On Monday 07 May 2007 21:32, Yoshinori K. Okuji wrote:
> > On Monday 07 May 2007 21:04, Robert Millan wrote:
> > > Do you have an idea on how to build these floppy images?  The
> > > instructions about concatenating boot.img with core.img don't work here.
> >
> > Strange... it worked in the past, but doesn't now. There must be a bug.
> 
> Ah, no. After I recompiled it from scratch, I can just create a floppy image:
> 
> $ cat boot.img core.img | dd of=foo.img seek=0 conv=notrunc

Ah yes, works for me now.  I forgot to create my own core.img for this (what
is included in the core.img that is installed in /usr/lib/grub ?)

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.



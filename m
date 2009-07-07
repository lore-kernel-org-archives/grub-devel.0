Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MOG5t-0001zX-HP
	for mharc-grub-devel@gnu.org; Tue, 07 Jul 2009 15:12:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MOG5r-0001zS-56
	for grub-devel@gnu.org; Tue, 07 Jul 2009 15:12:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MOG5m-0001zG-4A
	for grub-devel@gnu.org; Tue, 07 Jul 2009 15:12:42 -0400
Received: from [199.232.76.173] (port=36458 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MOG5m-0001zD-0b
	for grub-devel@gnu.org; Tue, 07 Jul 2009 15:12:38 -0400
Received: from c60.cesmail.net ([216.154.195.49]:40885)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MOG5l-0003Lb-JS
	for grub-devel@gnu.org; Tue, 07 Jul 2009 15:12:37 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 07 Jul 2009 15:12:36 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 8AE6834C6A
	for <grub-devel@gnu.org>; Tue,  7 Jul 2009 15:20:57 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090707184102.GB14645@thorin>
References: <20090705222007.l8b1dpgoco048cok-cebfxv@webmail.spamcop.net>
	<20090707184102.GB14645@thorin>
Content-Type: text/plain
Date: Tue, 07 Jul 2009 15:12:34 -0400
Message-Id: <1246993954.3393.1.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Linux loader breakage fixed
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
X-List-Received-Date: Tue, 07 Jul 2009 19:12:43 -0000

On Tue, 2009-07-07 at 20:41 +0200, Robert Millan wrote:
> On Sun, Jul 05, 2009 at 10:20:07PM -0400, Pavel Roskin wrote:
> > Hello!
> >
> > I have just fixed a breakage in the Linux loader that was committed  
> > yesterday.  Linux would not be able to mount the root partition.  If  
> > anyone ended up with an unbootable system, please use linux16 and  
> > initrd16 instead on linux and initrd commands in the menu.
> 
> Sorry, my bad.  It looked so obvious that 0x36 + 0x04 == 0x40... ;-)

I know ;-)

-- 
Regards,
Pavel Roskin



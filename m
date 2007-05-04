Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hk6OB-0000Kb-Dn
	for mharc-grub-devel@gnu.org; Fri, 04 May 2007 18:36:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hk6O9-0000KP-Tl
	for grub-devel@gnu.org; Fri, 04 May 2007 18:36:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hk6O8-0000K8-72
	for grub-devel@gnu.org; Fri, 04 May 2007 18:36:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hk6O7-0000K3-UG
	for grub-devel@gnu.org; Fri, 04 May 2007 18:36:31 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hk6HR-0005zs-8S
	for grub-devel@gnu.org; Fri, 04 May 2007 18:29:37 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Hk6HQ-00045W-5f
	for grub-devel@gnu.org; Sat, 05 May 2007 00:29:36 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Hk6IV-0000jC-BN
	for grub-devel@gnu.org; Sat, 05 May 2007 00:30:43 +0200
Date: Sat, 5 May 2007 00:30:43 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070504223043.GA2776@aragorn>
References: <20070503185011.GA23556@aragorn> <876479ous6.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <876479ous6.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: [PATCH] terminal is not set back to console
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
X-List-Received-Date: Fri, 04 May 2007 22:36:34 -0000

On Fri, May 04, 2007 at 10:30:33AM +0200, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > When using gfxterm, and booting a kernel in this mode, Linux won't be able to
> > print anything to the console.  This patch fixes it so that terminal is set
> > back to normal console during deinitialisation.
> >
> > Tested and known to work, although I'm not 1:1 sure if this is the right place
> > to do it.
> 
> Feel free to apply this patch.

Ok, if you insist..

Committed.  I've left the other platforms untouched since I'm not familiar
about them.  Maybe that needs to be reviewed.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBu3P-000388-7r
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 13:15:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBu3N-000361-1y
	for grub-devel@gnu.org; Wed, 03 Jun 2009 13:15:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBu3I-00033T-2n
	for grub-devel@gnu.org; Wed, 03 Jun 2009 13:15:04 -0400
Received: from [199.232.76.173] (port=43861 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBu3H-00033L-QZ
	for grub-devel@gnu.org; Wed, 03 Jun 2009 13:14:59 -0400
Received: from c60.cesmail.net ([216.154.195.49]:20156)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MBu3H-00024O-Di
	for grub-devel@gnu.org; Wed, 03 Jun 2009 13:14:59 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 03 Jun 2009 13:14:58 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id DA23D34C6D
	for <grub-devel@gnu.org>; Wed,  3 Jun 2009 13:18:16 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1244037076.3429.24.camel@fz.local>
References: <1243863443.11160.10.camel@mj>
	<1243937582.3400.15.camel@fz.local> <1244035737.3429.23.camel@fz.local>
	<1244037076.3429.24.camel@fz.local>
Content-Type: text/plain
Date: Wed, 03 Jun 2009 13:14:56 -0400
Message-Id: <1244049296.18003.4.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 (2.26.1-2.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Data loss at savannah.gnu.org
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
X-List-Received-Date: Wed, 03 Jun 2009 17:15:05 -0000

On Wed, 2009-06-03 at 15:51 +0200, Felix Zielcke wrote:
> Am Mittwoch, den 03.06.2009, 15:28 +0200 schrieb Felix Zielcke:
> > 
> > Luckly they now found a working backup from May 27 [0]
> > 
> > http://lists.gnu.org/archive/html/savannah-users/2009-06/msg00027.html
> > I checked it out with rsync and verified it with `svnadmin verify'
> > It's up to rev 2238 so we only have to do 2 commits again.
> 
> Just noticed that they actually even restored it to that backup.
> I commited the 2 missing revs now, so we're back in business again.

Thank you!  The git mirroring is continuing.  Now back to coding.

-- 
Regards,
Pavel Roskin



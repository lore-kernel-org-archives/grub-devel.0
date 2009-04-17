Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LupEg-0008Gw-Bn
	for mharc-grub-devel@gnu.org; Fri, 17 Apr 2009 10:40:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LupEc-0008FH-ES
	for grub-devel@gnu.org; Fri, 17 Apr 2009 10:40:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LupEW-0008Db-Ds
	for grub-devel@gnu.org; Fri, 17 Apr 2009 10:40:04 -0400
Received: from [199.232.76.173] (port=47985 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LupEW-0008DQ-8a
	for grub-devel@gnu.org; Fri, 17 Apr 2009 10:40:00 -0400
Received: from mx20.gnu.org ([199.232.41.8]:48817)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <ward@gnu.org>) id 1LupEV-0005Ub-Tx
	for grub-devel@gnu.org; Fri, 17 Apr 2009 10:40:00 -0400
Received: from io.pong.be ([208.94.48.42])
	by mx20.gnu.org with esmtp (Exim 4.60) (envelope-from <ward@gnu.org>)
	id 1LupEU-0003qD-Ot
	for grub-devel@gnu.org; Fri, 17 Apr 2009 10:39:58 -0400
Received: from terminus-est.gnu.org ([66.92.78.210]:40798
	helo=countzero.vandewege.net)
	by io.pong.be with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <ward@gnu.org>) id 1LupEQ-000436-AR
	for grub-devel@gnu.org; Fri, 17 Apr 2009 10:39:54 -0400
Date: Fri, 17 Apr 2009 10:39:53 -0400
From: Ward Vandewege <ward@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090417143953.GA24704@localdomain>
References: <20090415213416.GA27790@localdomain> <1239832242.8204.3.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1239832242.8204.3.camel@mj>
X-URL: http://pong.be/
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by io.pong.be: Error: This connection is not (no
	longer?) in the cache.
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: r2074 broke ata module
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
X-List-Received-Date: Fri, 17 Apr 2009 14:40:08 -0000

On Wed, Apr 15, 2009 at 05:50:42PM -0400, Pavel Roskin wrote:
> On Wed, 2009-04-15 at 17:34 -0400, Ward Vandewege wrote:
> > Hi there,
> > 
> > I tried to use the ata module today in combination with grub2's coreboot
> > code, but found that it broke in r2074, specifically by this hunk:
> 
> Actually, I was looking at the warnings, and it looks like the warnings
> about grub_pci_iterate() are directly related to this problem.
> 
> This patch should help.

Confirmed, this fixes ata for me.

Thanks!
Ward.




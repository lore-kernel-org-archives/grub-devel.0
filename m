Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5jSn-0003pE-Hc
	for mharc-grub-devel@gnu.org; Mon, 09 Jun 2008 11:39:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5jSl-0003ox-P7
	for grub-devel@gnu.org; Mon, 09 Jun 2008 11:39:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5jSj-0003ok-El
	for grub-devel@gnu.org; Mon, 09 Jun 2008 11:39:14 -0400
Received: from [199.232.76.173] (port=57571 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5jSj-0003oh-8W
	for grub-devel@gnu.org; Mon, 09 Jun 2008 11:39:13 -0400
Received: from c60.cesmail.net ([216.154.195.49]:24296)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K5jSi-0000rY-U2
	for grub-devel@gnu.org; Mon, 09 Jun 2008 11:39:13 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 09 Jun 2008 11:39:10 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 297E3619058;
	Mon,  9 Jun 2008 11:39:10 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: Colin D Bennett <colin@gibibit.com>
In-Reply-To: <20080609073005.35ebdf2f@gibibit.com>
References: <20080605224516.5f0eae02@gibibit.com>
	<20080606021101.swp2mg5r8kksk0kw-cebfxv@webmail.spamcop.net>
	<1212793059.1893.22.camel@dv>  <20080609073005.35ebdf2f@gibibit.com>
Content-Type: text/plain
Date: Mon, 09 Jun 2008 11:39:09 -0400
Message-Id: <1213025949.22401.2.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Installing GRUB 2 on a CompactFlash card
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
X-List-Received-Date: Mon, 09 Jun 2008 15:39:16 -0000

On Mon, 2008-06-09 at 07:30 -0700, Colin D Bennett wrote:
> On Fri, 06 Jun 2008 18:57:39 -0400
> Pavel Roskin <proski@gnu.org> wrote:
> 
> > P.S. Current GRUB is broken.  Please use the version as of June 5.  If
> > ext3 is involved, use the version from May 19.  That won't have UUID,
> > but it would be safer.
> > 
> > Things may be fixed soon, even hours from now, but I cannot give any
> > promises.  Sorry for inconvenience.
> 
> What is the problem with post-June 5 GRUB?  Has it been fixed?  I will
> use June 5 CVS for now then.

It's fixed now.  It was an incorrect change to the code handling
partitions in userspace utilities.

-- 
Regards,
Pavel Roskin



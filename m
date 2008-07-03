Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEU81-0001PT-00
	for mharc-grub-devel@gnu.org; Thu, 03 Jul 2008 15:06:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEU7y-0001Od-Qi
	for grub-devel@gnu.org; Thu, 03 Jul 2008 15:05:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEU7y-0001OE-8a
	for grub-devel@gnu.org; Thu, 03 Jul 2008 15:05:58 -0400
Received: from [199.232.76.173] (port=47418 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEU7x-0001O4-SQ
	for grub-devel@gnu.org; Thu, 03 Jul 2008 15:05:57 -0400
Received: from c60.cesmail.net ([216.154.195.49]:44423)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KEU7x-00033V-FB
	for grub-devel@gnu.org; Thu, 03 Jul 2008 15:05:57 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 03 Jul 2008 15:06:04 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id A4021618F22
	for <grub-devel@gnu.org>; Thu,  3 Jul 2008 15:05:56 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <871w2a6bkb.fsf@xs4all.nl>
References: <1214964880.7362.17.camel@dv> <1214966028.9353.95.camel@localhost>
	<20080702002031.7gkuoel14wg80c0k-cebfxv@webmail.spamcop.net>
	<486BBEF1.6000105@nic.fi> <1215021108.29069.4.camel@dv>
	<87bq1e7so2.fsf@xs4all.nl> <1215109795.4585.17.camel@dv>
	<871w2a6bkb.fsf@xs4all.nl>
Content-Type: text/plain
Date: Thu, 03 Jul 2008 15:05:55 -0400
Message-Id: <1215111955.4585.49.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Eliminating grub_size_t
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
X-List-Received-Date: Thu, 03 Jul 2008 19:05:59 -0000

On Thu, 2008-07-03 at 20:56 +0200, Marco Gerards wrote:
> Pavel Roskin <proski@gnu.org> writes:

> > I think I'll try to make grub_size_t 32-bit everywhere and see if it's
> > going to make any difference or help discover some issues.
> 
> Please don't.  I'd rather stick to integers, such change will only
> slow down GRUB with no gain.

Integers are 32-bit on all platforms we support.  Moreover, long is
32-bit on all platforms we support except SPARC, which is basically on
life support (I didn't look at the x86_64 EFI changes yet).

Anyway, I'd like to stop this thread until I have specific code.
Otherwise, I have to explain what I mean instead of showing it.

-- 
Regards,
Pavel Roskin



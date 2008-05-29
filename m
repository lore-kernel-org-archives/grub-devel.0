Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1ng3-0007x6-Hv
	for mharc-grub-devel@gnu.org; Thu, 29 May 2008 15:20:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1ng1-0007wO-No
	for grub-devel@gnu.org; Thu, 29 May 2008 15:20:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1ng0-0007vf-3S
	for grub-devel@gnu.org; Thu, 29 May 2008 15:20:41 -0400
Received: from [199.232.76.173] (port=44200 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1nfz-0007vX-Tt
	for grub-devel@gnu.org; Thu, 29 May 2008 15:20:39 -0400
Received: from c60.cesmail.net ([216.154.195.49]:8475)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K1nfz-0000yI-KZ
	for grub-devel@gnu.org; Thu, 29 May 2008 15:20:39 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 29 May 2008 15:20:38 -0400
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 850D5619058
	for <grub-devel@gnu.org>; Thu, 29 May 2008 15:20:38 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <03CD1BFAE1C5E943B6268B7A573E96037F25B3@deeres01.ebgroup.elektrobit.com>
References: <03CD1BFAE1C5E943B6268B7A573E96037F25B3@deeres01.ebgroup.elektrobit.com>
Content-Type: text/plain
Date: Thu, 29 May 2008 15:20:37 -0400
Message-Id: <1212088837.4265.3.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 (2.22.1-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub long delays loading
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
X-List-Received-Date: Thu, 29 May 2008 19:20:42 -0000

On Thu, 2008-05-29 at 10:41 +0200, Guenter.Ebermann@elektrobit.com
wrote:
> Hello,
> 
> I'am running Grub on a standard i386 compatible PC. Grub comes pre-compiled
> from debian stable distribution.

This mailing list is about GRUB2.  I heard it's available in Debian, but
I'm not sure about the stable distribution.

If you want to try GRUB2, please get the current version:

cvs -d :pserver:anoncvs@cvs.savannah.gnu.org:/cvsroot/grub co grub2

The mailing list about GRUB1 is bug-grub@gnu.org

-- 
Regards,
Pavel Roskin



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NT01e-0006bO-BN
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 16:36:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NT01c-0006YD-DB
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:36:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NT01X-0006L4-HS
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:36:11 -0500
Received: from [199.232.76.173] (port=56688 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NT01X-0006Ks-Am
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:36:07 -0500
Received: from mx20.gnu.org ([199.232.41.8]:25713)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NT01W-0000xV-UX
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:36:07 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NT01W-0000Yw-3W
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:36:06 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NT01U-0001NV-Hw
	for grub-devel@gnu.org; Thu, 07 Jan 2010 22:36:04 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NT01U-0006x3-1S
	for grub-devel@gnu.org; Thu, 07 Jan 2010 22:36:04 +0100
Date: Thu, 7 Jan 2010 22:36:04 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100107213604.GF26340@thorin>
References: <4B44D161.8040702@labri.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B44D161.8040702@labri.fr>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Invalid symbol table on NetBSD boot
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Jan 2010 21:36:12 -0000

On Wed, Jan 06, 2010 at 07:07:29PM +0100, Grégoire Sutre wrote:
>
> A similar problem is mentioned in the archives of the mailing list [1].  
> I tried to adapt the patch given in [1] to the current trunk, but with  
> no luck.

I suggest you test if GRUB Legacy's Multiboot loader supports this
properly, as the code I used derives from that.

(be careful though, GRUB Legacy has a unified "kernel" command so when
given a kernel of NetBSD it might not use Multiboot automatically)

> And the patch focuses on multiboot, so I guess it would not  
> solve the problem with knetbsd.

I believe NetBSD kernel developers (that'd be jmmv) implemented Multiboot
support in order to avoid duplication of efforts.  I think it's appropiate
to consider knetbsd loader as "legacy" and resolve this problem in our
multiboot loader.

(but I'm not against improving knetbsd loader of course)

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi



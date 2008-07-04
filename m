Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEoky-0000ed-Kf
	for mharc-grub-devel@gnu.org; Fri, 04 Jul 2008 13:07:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEokx-0000eD-3O
	for grub-devel@gnu.org; Fri, 04 Jul 2008 13:07:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEokw-0000dp-B4
	for grub-devel@gnu.org; Fri, 04 Jul 2008 13:07:34 -0400
Received: from [199.232.76.173] (port=42795 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEokw-0000dm-7z
	for grub-devel@gnu.org; Fri, 04 Jul 2008 13:07:34 -0400
Received: from c60.cesmail.net ([216.154.195.49]:52853)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KEokv-0006w2-Pb
	for grub-devel@gnu.org; Fri, 04 Jul 2008 13:07:33 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 04 Jul 2008 13:07:32 -0400
Received: from pool-71-175-118-78.phlapa.east.verizon.net
	(pool-71-175-118-78.phlapa.east.verizon.net [71.175.118.78]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 04 Jul 2008
	13:07:32 -0400
Message-ID: <20080704130732.xtvmz0baecc04wc8-cebfxv@webmail.spamcop.net>
Date: Fri, 04 Jul 2008 13:07:32 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080703001716.13881.1754.stgit@dv.roinet.com>
	<87lk0i6cxo.fsf@xs4all.nl> <1215118211.2734.8.camel@dv>
	<871w2927ia.fsf@xs4all.nl>
In-Reply-To: <871w2927ia.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Enable writing to ATA devices, fix several bugs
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
X-List-Received-Date: Fri, 04 Jul 2008 17:07:35 -0000

Quoting Marco Gerards <mgerards@xs4all.nl>:

>> I cannot get the ata module to recognize the hard drive on my test
>> machine, so more work is needed to test it on the real hardware.
>
> Right, this needs more work.  I will have another look at ATA soon :-)

That would be great!

>> If you check Linux include/linux/ata.h, 1 is ATA_ERR, and we really need
>> ata_ok(), which checks multiple flags.  So it's clearly material for a
>> separate patch.
>
> No, I cannot check the Linux code.  AFAIK this can cause copyright
> problems.  But I agree that more and better error checking is
> required.

I know.  That's why I'll write it from specifications or maybe I'll  
take it from the GNU/Hurd code.

-- 
Regards,
Pavel Roskin



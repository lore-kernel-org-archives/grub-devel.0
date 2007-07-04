Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I6Ahz-00042c-Ix
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2007 15:40:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I6Ahx-00041u-TV
	for grub-devel@gnu.org; Wed, 04 Jul 2007 15:40:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I6Ahx-00041W-66
	for grub-devel@gnu.org; Wed, 04 Jul 2007 15:40:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I6Ahx-00041N-2e
	for grub-devel@gnu.org; Wed, 04 Jul 2007 15:40:13 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1I6Ahw-0000tl-A2
	for grub-devel@gnu.org; Wed, 04 Jul 2007 15:40:12 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 539443D1F87A7
	for <grub-devel@gnu.org>; Thu,  5 Jul 2007 02:05:29 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id B617B3D1F876E
	for <grub-devel@gnu.org>; Thu,  5 Jul 2007 02:05:28 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Wed, 4 Jul 2007 21:40:15 +0200
User-Agent: KMail/1.9.4
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200707042140.15118.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000296, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: GPL version 3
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
X-List-Received-Date: Wed, 04 Jul 2007 19:40:14 -0000

Hello,

I would like to discuss the possibility of migrating to GPL version 3. As you 
know, GPLv3 has been published, and all GNU software is recommended to 
migrate from GPLv2 to GPLv3.

When we look at only GRUB 2, there should be no problem. Nearly all code is 
copyrighted by the Free Software Foundation, Inc., and the rest is licensed 
under GPLv2 or later (such as LZO). The disadvantage I can think of is only 
that we will not be able to reuse GPLv2-only code in the future (e.g. Linux), 
but I don't think this is so important, because we have always been producing 
code ourselves for technical reasons.

My question is about GRUB Legacy. As GRUB Legacy contains some GPLv2-only code 
from Linux, it is not easy to migrate to GPLv3. If we want to migrate, we 
must drop out such code, and rewrite that or port code from GRUB 2. Honestly, 
I don't think this is worth doing.

So I bet that GRUB Legacy should remain under GPLv2. But this can cause some 
problem potentially. Let's say, we find the same bug both in GRUB Legacy and 
in GRUB 2. In the current trend, the bug would be fixed in GRUB 2 sooner. But 
this fix may not be backported to GRUB Legacy as it is, once GRUB 2 migrates 
to GPLv3, because of the license incompatibility. Thus this means that the 
maintenance of GRUB Legacy would be harder.

Given the fact that nobody is really willing to maintain GRUB Legacy, we need 
to consider which is more important, migrating to GPLv3, or keeping it easy 
to backport fixes to GRUB Legacy from GRUB 2. I myself prefer to migrate to 
GPLv3, and just forget about GRUB Legacy, of which I have been dreaming all 
the time. But I think it would be fair to ask others' opinions before making 
the decision.

So what do you think?

Okuji



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I6Do9-0004lj-Am
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2007 18:58:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I6Do7-0004hk-GQ
	for grub-devel@gnu.org; Wed, 04 Jul 2007 18:58:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I6Do5-0004fG-2T
	for grub-devel@gnu.org; Wed, 04 Jul 2007 18:58:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I6Do4-0004fD-T5
	for grub-devel@gnu.org; Wed, 04 Jul 2007 18:58:44 -0400
Received: from khepri.openbios.org ([80.190.231.112])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <stepan@openbios.org>) id 1I6Do4-0008RW-9k
	for grub-devel@gnu.org; Wed, 04 Jul 2007 18:58:44 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.67)
	(envelope-from <stepan@openbios.org>) id 1I6Do2-00019b-RT
	for grub-devel@gnu.org; Thu, 05 Jul 2007 00:58:42 +0200
Date: Thu, 5 Jul 2007 00:58:42 +0200
From: Stefan Reinauer <stepan@coresystems.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070704225842.GB32653@coresystems.de>
References: <200707042140.15118.okuji@enbug.org> <87bqerkh8x.wl@dekkers.cx>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87bqerkh8x.wl@dekkers.cx>
X-Operating-System: Linux 2.6.22-rc2-git7-43-default on an x86_64
User-Agent: Mutt/1.5.15 (2007-04-06)
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
X-detected-kernel: Linux 2.6 (newer, 3)
Subject: Re: GPL version 3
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
X-List-Received-Date: Wed, 04 Jul 2007 22:58:48 -0000

* Jeroen Dekkers <jeroen@vrijschrift.org> [070704 23:10]:
> At Wed, 4 Jul 2007 21:40:15 +0200,
> Yoshinori K. Okuji wrote:
> > So I bet that GRUB Legacy should remain under GPLv2. But this can cause some 
> > problem potentially. Let's say, we find the same bug both in GRUB Legacy and 
> > in GRUB 2. In the current trend, the bug would be fixed in GRUB 2 sooner. But 
> > this fix may not be backported to GRUB Legacy as it is, once GRUB 2 migrates 
> > to GPLv3, because of the license incompatibility. Thus this means that the 
> > maintenance of GRUB Legacy would be harder.

These sound very much like house made problems, invented to push a
conversion to GPL3. Why would it be any harder to maintain Grub legacy?

1. There is no shared code between GRUB2 and Grub Legacy

2. Just have all the patches GPLv2 or later, and it will automatically
   be GPLv3 or GPLv2, whatever applies. 

> Are you sure about this? Given that we've assigned copyright to the
> FSF, the FSF can decide under which free software license to license
> that code. So I don't really see why we can't release the same code
> under GPLv2 or later in GRUB Legacy and under GPLv3 or later in GRUB2.
 
Yes, it is simply not the author's choice anymore, but the FSF's. At
least in some countries of the world.

Stefan

-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/



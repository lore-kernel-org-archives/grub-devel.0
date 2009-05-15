Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4mm6-0003c0-1W
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 22:03:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4mm4-0003bb-1G
	for grub-devel@gnu.org; Thu, 14 May 2009 22:03:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4mlz-0003bI-6Z
	for grub-devel@gnu.org; Thu, 14 May 2009 22:03:47 -0400
Received: from [199.232.76.173] (port=50602 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4mly-0003bE-VI
	for grub-devel@gnu.org; Thu, 14 May 2009 22:03:43 -0400
Received: from fed1rmmtao103.cox.net ([68.230.241.43]:36232)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1M4mly-0005PG-Aa
	for grub-devel@gnu.org; Thu, 14 May 2009 22:03:42 -0400
Received: from fed1rmimpo02.cox.net ([70.169.32.72]) by fed1rmmtao103.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP
	id <20090515020329.VMUJ2915.fed1rmmtao103.cox.net@fed1rmimpo02.cox.net>
	for <grub-devel@gnu.org>; Thu, 14 May 2009 22:03:29 -0400
Received: from mail.phx1.kidfixit.com ([70.176.72.70])
	by fed1rmimpo02.cox.net with bizsmtp
	id re3V1b0081Wz6ty04e3VDU; Thu, 14 May 2009 22:03:29 -0400
X-Authority-Analysis: v=1.0 c=1 a=_9h49IHzQGQA:10 a=5tMPAm-dHYkA:10
	a=Vt2AcnKqAAAA:8 a=mDV3o1hIAAAA:8 a=F8hYwJOlAAAA:8 a=up-X0YpDAAAA:8
	a=gJCwXocM_CQoSy_D2TkA:9 a=8J6vxqm8uKx_OGrG78xTwN9q_mUA:4
	a=ii61gXl28gQA:10
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 45B0380824E1
	for <grub-devel@gnu.org>; Fri, 15 May 2009 02:03:24 +0000 (UTC)
References: <7abf96460905100214p5fcfee46i26fe7e7dcfc1b306@mail.gmail.com>
Message-ID: <cone.1242353003.622559.26809.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 14 May 2009 19:03:23 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [REQUEST]: GRUB2 - As replacement for the Windows BootLoader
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
X-List-Received-Date: Fri, 15 May 2009 02:03:48 -0000

Chip Panarchy writes:

> If not, can we please work on a [PATCH] for GRUB2 to add support for
> the Windows kernel?

Does this work?

   insmod ntfs
   set root=(hd0,1)
   chainloader bootmgr

I don't have Vista/2008 so I can't test . . .

Perhaps bean's "loadbin" could be extended to support wrapping bootmgr: 
http://www.mail-archive.com/grub-devel@gnu.org/msg03902.html
http://svn.gna.org/viewcvs/grubutil/

P.S: You might get more interest from the ReactOS crew (but NT5, not NT6, is 
their target right now) 
http://svn.reactos.org/svn/reactos/trunk/reactos/boot/freeldr/

-joey



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ls3K7-0007AY-CC
	for mharc-grub-devel@gnu.org; Thu, 09 Apr 2009 19:06:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ls3K5-00078p-AQ
	for grub-devel@gnu.org; Thu, 09 Apr 2009 19:06:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ls3K0-00077v-Rn
	for grub-devel@gnu.org; Thu, 09 Apr 2009 19:06:16 -0400
Received: from [199.232.76.173] (port=33520 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ls3K0-00077s-MU
	for grub-devel@gnu.org; Thu, 09 Apr 2009 19:06:12 -0400
Received: from fed1rmmtao107.cox.net ([68.230.241.39]:39294)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1Ls3K0-0003VX-4g
	for grub-devel@gnu.org; Thu, 09 Apr 2009 19:06:12 -0400
Received: from fed1rmimpo02.cox.net ([70.169.32.72]) by fed1rmmtao107.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP id
	<20090409230611.UVXD10385.fed1rmmtao107.cox.net@fed1rmimpo02.cox.net>
	for <grub-devel@gnu.org>; Thu, 9 Apr 2009 19:06:11 -0400
Received: from mail.phx1.kidfixit.com ([70.176.72.70])
	by fed1rmimpo02.cox.net with bizsmtp
	id db691b00F1Wz6ty04b6AEw; Thu, 09 Apr 2009 19:06:10 -0400
X-Authority-Analysis: v=1.0 c=1 a=jRZAZsOlORMA:10 a=h88OPwvWgeIA:10
	a=6I5d2MoRAAAA:8 a=5CRK9YoI5p9vCV4KSL8A:9
	a=lpCe_pAmpcP2Pxsj_MxiVFnY9HcA:4 a=QzJ-j4Woh04A:10
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id A6E3B806BA89
	for <grub-devel@gnu.org>; Thu,  9 Apr 2009 23:06:09 +0000 (UTC)
References: <7abf96460904072108g4f682722xd441a8cffad4a8ad@mail.gmail.com>
	<49DC4F6B.4080501@gmail.com>
Message-ID: <cone.1239318369.346408.3361.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 09 Apr 2009 16:06:09 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: GRUB2 - Please add support for 64-bit FreeBSD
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
X-List-Received-Date: Thu, 09 Apr 2009 23:06:17 -0000

 phcoder writes:

> Hello, could you do a research and tell me which binary format does 
> bsd64 use, the handoff CPU and the arguments on the stack?

*planes fly over my head*

Does this help?
http://svn.freebsd.org/viewvc/base?view=revision&revision=114379

I got that from looking over the svn log for FBSD-HEAD:/boot/loader:
http://svn.freebsd.org/viewvc/base/head/sys/boot/i386/loader/main.c?view=log 

Gosh, I wish there was a git mirror of freebsd-base...

-joey



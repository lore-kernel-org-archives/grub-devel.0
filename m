Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JaznE-0002lV-7s
	for mharc-grub-devel@gnu.org; Sun, 16 Mar 2008 16:49:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JaznC-0002kf-Mb
	for grub-devel@gnu.org; Sun, 16 Mar 2008 16:49:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jazn8-0002h3-Ta
	for grub-devel@gnu.org; Sun, 16 Mar 2008 16:49:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jazn8-0002gu-NV
	for grub-devel@gnu.org; Sun, 16 Mar 2008 16:49:14 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Jazn8-0005ib-Ax
	for grub-devel@gnu.org; Sun, 16 Mar 2008 16:49:14 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 16 Mar 2008 16:49:13 -0400
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id CEA13619058
	for <grub-devel@gnu.org>; Sun, 16 Mar 2008 16:49:12 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200803162241.25560.bhyoram@zahav.net.il>
References: <200803162241.25560.bhyoram@zahav.net.il>
Content-Type: text/plain
Date: Sun, 16 Mar 2008 16:49:12 -0400
Message-Id: <1205700552.10969.15.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-3.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: whereis grub shell ?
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
X-List-Received-Date: Sun, 16 Mar 2008 20:49:19 -0000

On Sun, 2008-03-16 at 22:41 +0200, yoram bar haim wrote:
> Hello all
> I am new to this list so I first would like to thank all the people doing good 
> work here.
> and after that, I complied grub 1.96, and could not find anything look like a 
> grub shell that can be run from user-space. am i missing something here ? 
> where is it ?

It's optional.  Please give "--enable-grub-emu" to configure.  The name
of the executable is "grub-emu".

-- 
Regards,
Pavel Roskin



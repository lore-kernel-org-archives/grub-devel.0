Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEqb8-0002ct-PJ
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 16:10:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEqb7-0002aW-J8
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:10:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEqb3-0002WD-8Z
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:10:05 -0400
Received: from [199.232.76.173] (port=40728 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEqb3-0002Vt-1M
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:10:01 -0400
Received: from c60.cesmail.net ([216.154.195.49]:17028)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MEqb2-0003gD-FC
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:10:00 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 11 Jun 2009 16:09:58 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 2B05734C6A
	for <grub-devel@gnu.org>; Thu, 11 Jun 2009 16:14:30 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4A3161C6.3040405@t-online.de>
References: <E1MESar-000663-Ax@cvs.savannah.gnu.org>
	<4A315D61.8060705@t-online.de>
	<d7ead6de0906111245l94e612gb7d5182f99db10a7@mail.gmail.com>
	<4A3161C6.3040405@t-online.de>
Content-Type: text/plain
Date: Thu, 11 Jun 2009 16:09:57 -0400
Message-Id: <1244750997.9926.0.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [2290] 2009-06-10 Pavel Roskin <proski@gnu.org>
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
X-List-Received-Date: Thu, 11 Jun 2009 20:10:05 -0000

On Thu, 2009-06-11 at 21:57 +0200, Christian Franke wrote:
> Complete linking is not used during build but during configure. The 
> following tests rely on it:
> 
> grub_PROG_LD_BUILD_ID_NONE
> grub_CHECK_BSS_START_SYMBOL
> grub_CHECK_END_SYMBOL
> 
> I would suggest to undo commit 2290 for now.

OK, I'll undo it unless I find an easy fix today.

-- 
Regards,
Pavel Roskin



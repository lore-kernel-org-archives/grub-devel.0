Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MM8cc-00029Z-FJ
	for mharc-grub-devel@gnu.org; Wed, 01 Jul 2009 18:49:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MM8cb-00029F-Gz
	for grub-devel@gnu.org; Wed, 01 Jul 2009 18:49:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MM8cX-00027t-2b
	for grub-devel@gnu.org; Wed, 01 Jul 2009 18:49:45 -0400
Received: from [199.232.76.173] (port=40916 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MM8cW-00027q-Tk
	for grub-devel@gnu.org; Wed, 01 Jul 2009 18:49:40 -0400
Received: from c60.cesmail.net ([216.154.195.49]:40730)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MM8cW-0007VS-Aq
	for grub-devel@gnu.org; Wed, 01 Jul 2009 18:49:40 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 01 Jul 2009 18:49:38 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 0B16934C6D
	for <grub-devel@gnu.org>; Wed,  1 Jul 2009 18:57:08 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <26199-98075@sneakemail.com>
References: <26199-98075@sneakemail.com>
Content-Type: text/plain
Date: Wed, 01 Jul 2009 18:49:36 -0400
Message-Id: <1246488576.2576.0.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Patch for make install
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
X-List-Received-Date: Wed, 01 Jul 2009 22:49:45 -0000

On Tue, 2009-06-30 at 22:20 +0200, Yves BLUSSEAU wrote:
> Hi,
> 
> this patch correct installation of headers files on Mac OSX.
> 
> Bug:
>        cp: ./include/grub/cpu is a directory (not copied).
> 
> I have done a make install under OSX and linux after applying the  
> patch. Now it works on the 2 systems.

Your patch works on FreeBSD 7.2, so I've applied it with my ChangeLog
entry.

-- 
Regards,
Pavel Roskin



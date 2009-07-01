Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLo6G-0006c5-16
	for mharc-grub-devel@gnu.org; Tue, 30 Jun 2009 20:55:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLo6D-0006aK-Sr
	for grub-devel@gnu.org; Tue, 30 Jun 2009 20:54:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLo68-0006Ta-Jv
	for grub-devel@gnu.org; Tue, 30 Jun 2009 20:54:56 -0400
Received: from [199.232.76.173] (port=45073 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLo68-0006T4-Ei
	for grub-devel@gnu.org; Tue, 30 Jun 2009 20:54:52 -0400
Received: from c60.cesmail.net ([216.154.195.49]:54384)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MLo67-0003aB-Kh
	for grub-devel@gnu.org; Tue, 30 Jun 2009 20:54:51 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 30 Jun 2009 20:54:49 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 1C31934C6D
	for <grub-devel@gnu.org>; Tue, 30 Jun 2009 21:02:11 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <26199-98075@sneakemail.com>
References: <26199-98075@sneakemail.com>
Content-Type: text/plain
Date: Tue, 30 Jun 2009 20:54:47 -0400
Message-Id: <1246409687.31826.29.camel@mj>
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
X-List-Received-Date: Wed, 01 Jul 2009 00:54:58 -0000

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

Please provide the ChangeLog entry.  It's important that you explain the
patch.

I'd like to have a look how it would affect FreeBSD.  I remember that
there were more problems with header installation on FreeBSD 7.2, but I
didn't have a chance to take a close look.

-- 
Regards,
Pavel Roskin



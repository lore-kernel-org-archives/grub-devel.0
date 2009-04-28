Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lyn22-0003xh-KN
	for mharc-grub-devel@gnu.org; Tue, 28 Apr 2009 09:07:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lyn20-0003wE-Jo
	for grub-devel@gnu.org; Tue, 28 Apr 2009 09:07:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lyn1w-0003uf-TK
	for grub-devel@gnu.org; Tue, 28 Apr 2009 09:07:28 -0400
Received: from [199.232.76.173] (port=52862 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lyn1w-0003ub-Oe
	for grub-devel@gnu.org; Tue, 28 Apr 2009 09:07:24 -0400
Received: from c60.cesmail.net ([216.154.195.49]:34413)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Lyn1w-0008Kb-DK
	for grub-devel@gnu.org; Tue, 28 Apr 2009 09:07:24 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 28 Apr 2009 09:07:23 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id C6D5734C6A
	for <grub-devel@gnu.org>; Tue, 28 Apr 2009 09:05:16 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1240906893.8040.829.camel@ezra>
References: <1240531791.4507.236.camel@ezra>  <1240899898.24914.10.camel@mj>
	<1240906893.8040.829.camel@ezra>
Content-Type: text/plain
Date: Tue, 28 Apr 2009 09:07:21 -0400
Message-Id: <1240924041.1136.1.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 (2.26.1-2.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-mkconfig for combined serial and console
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
X-List-Received-Date: Tue, 28 Apr 2009 13:07:29 -0000

On Tue, 2009-04-28 at 20:21 +1200, Daniel Reurich wrote:

> I did before I posted.  grub-mkconfig seems to have been designed around
> the (false) assumption that one would only ever want a single terminal
> interface rather than the option to choose at boot time, and thus only
> allows either console or serial but not both.
> 
> I believe GRUB_TIMEOUT has nothing to do with the --timeout option of
> the terminal module.

I agree, but GRUB_SERIAL_COMMAND may be what you need.  grub-mkconfig is
not the strongest part of GRUB, so if it doesn't meet your needs, please
patch it and share your changes with us if they are suitable for general
use.

-- 
Regards,
Pavel Roskin



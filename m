Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGN1R-0000B3-7e
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2009 20:59:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGN1P-0000Ay-UJ
	for grub-devel@gnu.org; Mon, 15 Jun 2009 20:59:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGN1L-0000Am-CT
	for grub-devel@gnu.org; Mon, 15 Jun 2009 20:59:31 -0400
Received: from [199.232.76.173] (port=51408 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGN1L-0000Aj-9f
	for grub-devel@gnu.org; Mon, 15 Jun 2009 20:59:27 -0400
Received: from c60.cesmail.net ([216.154.195.49]:42490)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MGN1K-0005I5-Ni
	for grub-devel@gnu.org; Mon, 15 Jun 2009 20:59:27 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 15 Jun 2009 20:59:24 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id C8F4B34C6D
	for <grub-devel@gnu.org>; Mon, 15 Jun 2009 21:04:33 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0905300744v64b3e62dg5baeca1a42ac578b@mail.gmail.com>
References: <d7ead6de0905300744v64b3e62dg5baeca1a42ac578b@mail.gmail.com>
Content-Type: text/plain
Date: Mon, 15 Jun 2009 20:59:22 -0400
Message-Id: <1245113962.27324.4.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 4/18] Simplify sed script and make awk script more robust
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
X-List-Received-Date: Tue, 16 Jun 2009 00:59:32 -0000

On Sat, 2009-05-30 at 16:44 +0200, Vladimir 'phcoder' Serbinenko wrote:
> sed on apple's platform is more limited here is workaround. awk needs
> a check not to make module depend on itself in some cases

Sorry for not being able to review this series earlier.  This patch
doesn't seem to be properly explained.  It's not clear is you are
simplifying the expression without loss in functionality or you chose to
ignore some cases.

-- 
Regards,
Pavel Roskin



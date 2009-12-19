Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NM8L7-0005FK-Ql
	for mharc-grub-devel@gnu.org; Sat, 19 Dec 2009 18:03:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NM8L6-0005Ez-7H
	for grub-devel@gnu.org; Sat, 19 Dec 2009 18:03:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NM8L1-0005E2-MX
	for grub-devel@gnu.org; Sat, 19 Dec 2009 18:03:55 -0500
Received: from [199.232.76.173] (port=59345 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NM8L1-0005Dy-ID
	for grub-devel@gnu.org; Sat, 19 Dec 2009 18:03:51 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:39001
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NM8L1-0001Jn-1U
	for grub-devel@gnu.org; Sat, 19 Dec 2009 18:03:51 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 706BB2841553A
	for <grub-devel@gnu.org>; Sun, 20 Dec 2009 00:03:48 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 14ED5CBA34; Sat, 19 Dec 2009 23:04:07 +0000 (GMT)
Date: Sat, 19 Dec 2009 23:04:07 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091219230407.GA14061@pina.cat>
References: <20091219014154.GA15826@pina.cat> <20091219015644.GA20195@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091219015644.GA20195@pina.cat>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: version string in normal/main.c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 19 Dec 2009 23:03:56 -0000


Hi,

On Dec/19/2009, Carles Pina i Estany wrote:
> 
> Hi,
> 
> On Dec/19/2009, Carles Pina i Estany wrote:
> 
> > Something to improve before committing?
> 
> New patch with a missing grub_free.

reviewed in IRC and committed.

-- 
Carles Pina i Estany
	http://pinux.info



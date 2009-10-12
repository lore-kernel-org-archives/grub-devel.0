Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MxUUK-0000LR-3S
	for mharc-grub-devel@gnu.org; Mon, 12 Oct 2009 19:39:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MxUUI-0000Kg-Ln
	for grub-devel@gnu.org; Mon, 12 Oct 2009 19:39:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MxUUG-0000KM-7A
	for grub-devel@gnu.org; Mon, 12 Oct 2009 19:39:33 -0400
Received: from [199.232.76.173] (port=58361 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MxUUG-0000KC-1k
	for grub-devel@gnu.org; Mon, 12 Oct 2009 19:39:32 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:35718 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>)
	id 1MxUUC-0000ld-82; Mon, 12 Oct 2009 19:39:28 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 7D3A3C8C2A3;
	Mon, 12 Oct 2009 16:39:44 -0700 (PDT)
Date: Mon, 12 Oct 2009 16:39:44 -0700 (PDT)
Message-Id: <20091012.163944.49304084.davem@davemloft.net>
To: grub-devel@gnu.org, phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <4AD34F1D.2060009@gmail.com>
References: <20091012.032838.82254107.davem@davemloft.net>
	<1255361384.27987.8.camel@mj> <4AD34F1D.2060009@gmail.com>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: proski@gnu.org, bean123ch@gmail.com
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Mon, 12 Oct 2009 23:39:34 -0000

From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Date: Mon, 12 Oct 2009 17:45:33 +0200

> Another idea: we could use nm to generate list of functions in libgcc.

Yes, 'nm' would work too.



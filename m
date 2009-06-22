Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIrNd-0008A3-6x
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 17:48:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIrNb-00089B-8Y
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:48:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIrNW-00087q-Tx
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:48:42 -0400
Received: from [199.232.76.173] (port=56744 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIrNW-00087n-NC
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:48:38 -0400
Received: from mx20.gnu.org ([199.232.41.8]:27512)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MIrNW-0006ea-85
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:48:38 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <proski@gnu.org>) id 1MIrNV-0004m1-CN
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:48:37 -0400
Received: from unknown (HELO smtprelay1.cesmail.net) ([192.168.1.111])
	by c60.cesmail.net with ESMTP; 22 Jun 2009 17:48:22 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay1.cesmail.net (Postfix) with ESMTPSA id EB8CB34C69
	for <grub-devel@gnu.org>; Mon, 22 Jun 2009 17:48:21 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4A3C89ED.9020000@t-online.de>
References: <E1MHIC7-000500-F0@cvs.savannah.gnu.org>
	<4A3BEF72.1050005@t-online.de> <1245447191.672.5.camel@mj>
	<4A3C89ED.9020000@t-online.de>
Content-Type: text/plain
Date: Mon, 22 Jun 2009 17:48:20 -0400
Message-Id: <1245707300.5069.4.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [2342] 2009-06-18  Vladimir Serbinenko  <phcoder@gmail.com>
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
X-List-Received-Date: Mon, 22 Jun 2009 21:48:43 -0000

On Sat, 2009-06-20 at 09:04 +0200, Christian Franke wrote:

> I would prefer an output here even if the test done isn't a 'real' 
> configure check. Would also make sense when we later apply your
> 'Use common linker script for all i386-pc systems' suggestion.
> 
> But if you want to remove this messages it is also fine with me.
> 
> Same would then possibly also apply to the
> AC_MSG_CHECKING([for command to convert module to ELF format])
> a few lines below.

At least it doesn't produce a long line starting with a dash that looks
out of place.

-- 
Regards,
Pavel Roskin



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M19pm-0003KI-8p
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 21:52:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M19pk-0003Jy-28
	for grub-devel@gnu.org; Mon, 04 May 2009 21:52:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M19pf-0003JB-Hv
	for grub-devel@gnu.org; Mon, 04 May 2009 21:52:35 -0400
Received: from [199.232.76.173] (port=34189 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M19pf-0003J6-99
	for grub-devel@gnu.org; Mon, 04 May 2009 21:52:31 -0400
Received: from c60.cesmail.net ([216.154.195.49]:50597)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1M19pe-0007Gk-Si
	for grub-devel@gnu.org; Mon, 04 May 2009 21:52:31 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 04 May 2009 21:52:30 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 04 May 2009
	21:52:29 -0400
Message-ID: <20090504215229.68en5wmyo4wkkwc4-cebfxv@webmail.spamcop.net>
Date: Mon, 04 May 2009 21:52:29 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <1241482404.4453.37.camel@mj>
	<20090504.171552.70929563.davem@davemloft.net>
In-Reply-To: <20090504.171552.70929563.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Provide grub_dl_ref() and grub_dl_unref() for GRUB_UTIL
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
X-List-Received-Date: Tue, 05 May 2009 01:52:36 -0000

Quoting David Miller <davem@davemloft.net>:

> Change looks great, but probably you want to explicitly mention
> all of the C files where you got rid of the CPP conditional
> tests.

OK, will do.

-- 
Regards,
Pavel Roskin



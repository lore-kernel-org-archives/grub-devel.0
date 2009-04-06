Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lqrld-0004mR-8y
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2009 12:33:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lqrlc-0004li-Dz
	for grub-devel@gnu.org; Mon, 06 Apr 2009 12:33:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LqrlX-0004hW-PT
	for grub-devel@gnu.org; Mon, 06 Apr 2009 12:33:48 -0400
Received: from [199.232.76.173] (port=35746 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LqrlX-0004hJ-Iy
	for grub-devel@gnu.org; Mon, 06 Apr 2009 12:33:43 -0400
Received: from c60.cesmail.net ([216.154.195.49]:48810)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LqrlX-0004Ow-8S
	for grub-devel@gnu.org; Mon, 06 Apr 2009 12:33:43 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 06 Apr 2009 12:33:31 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id BCCB134C6D
	for <grub-devel@gnu.org>; Mon,  6 Apr 2009 12:34:39 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <49DA2CEF.3050404@gmail.com>
References: <49AEEF72.5050000@gmail.com> <49C3EF85.5080908@gmail.com>
	<49D726DF.4010601@gmail.com> <200904052348.15540.okuji@enbug.org>
	<49D9D0E6.5090706@gmail.com> <1239033183.8986.30.camel@mj>
	<49DA263E.7060803@gmail.com> <1239034857.8986.36.camel@mj>
	<49DA2CEF.3050404@gmail.com>
Content-Type: text/plain
Date: Mon, 06 Apr 2009 12:33:29 -0400
Message-Id: <1239035609.8986.42.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] parttool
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
X-List-Received-Date: Mon, 06 Apr 2009 16:33:48 -0000

On Mon, 2009-04-06 at 18:25 +0200, phcoder wrote:

> The problem is that the exact available options depend on partition type 
> so you have to specify
> parttool <partition> help
> Unfortunately for now you have to load the module pcpart.mod manually. 
> I'll fix this problem by making parttool load the corresponding module 
> automatically

OK.  And please put "parttool PARTITION help" in quotes and capitalize
sentences.  It took me some time to understand what the help says.

-- 
Regards,
Pavel Roskin



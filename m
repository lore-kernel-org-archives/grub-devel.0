Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMFy8-0000Ju-6l
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 01:35:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMFy6-0000Ia-GR
	for grub-devel@gnu.org; Fri, 25 Jul 2008 01:35:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMFy3-0000Fr-Q8
	for grub-devel@gnu.org; Fri, 25 Jul 2008 01:35:52 -0400
Received: from [199.232.76.173] (port=46464 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMFy3-0000Fe-FC
	for grub-devel@gnu.org; Fri, 25 Jul 2008 01:35:51 -0400
Received: from c60.cesmail.net ([216.154.195.49]:33098)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KMFy3-0000NC-53
	for grub-devel@gnu.org; Fri, 25 Jul 2008 01:35:51 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 25 Jul 2008 01:35:50 -0400
Received: from pool-71-175-128-210.phlapa.east.verizon.net
	(pool-71-175-128-210.phlapa.east.verizon.net [71.175.128.210]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 25 Jul 2008
	01:35:49 -0400
Message-ID: <20080725013549.pbj1j9gj4sosowo0-cebfxv@webmail.spamcop.net>
Date: Fri, 25 Jul 2008 01:35:49 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <414717.45608.qm@web31604.mail.mud.yahoo.com>
In-Reply-To: <414717.45608.qm@web31604.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Linking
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
X-List-Received-Date: Fri, 25 Jul 2008 05:35:54 -0000

Quoting Viswesh S <viswesh_vichu@yahoo.com>:

> I have modified the conf/common.mk accordingly as shown below.

It's a generated file.  Please modify conf/common.rmk instead and run  
autogen.sh.

-- 
Regards,
Pavel Roskin



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOo36-00041K-Ph
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2008 00:51:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOo34-0003yk-2T
	for grub-devel@gnu.org; Tue, 12 Feb 2008 00:51:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOo31-0003wP-AG
	for grub-devel@gnu.org; Tue, 12 Feb 2008 00:51:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOo31-0003w8-0Q
	for grub-devel@gnu.org; Tue, 12 Feb 2008 00:51:15 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JOo30-0001YK-Nc
	for grub-devel@gnu.org; Tue, 12 Feb 2008 00:51:14 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 12 Feb 2008 00:51:13 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Tue, 12 Feb 2008
	00:51:13 -0500
Message-ID: <20080212005113.nlirwi2ko4gkg80s@webmail.spamcop.net>
Date: Tue, 12 Feb 2008 00:51:13 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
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
Subject: Rename update-grub to grub-update?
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
X-List-Received-Date: Tue, 12 Feb 2008 05:51:18 -0000

Hello!

All grub binaries installed in $prefix/bin and $prefix/sbin start with  
"grub-" except mbchk and update-grub.  mbchk is probably not meant to  
be grub specific, but update-grub is.

I think it would be logical to rename update-grub to grub-update.  Objections?

-- 
Regards,
Pavel Roskin



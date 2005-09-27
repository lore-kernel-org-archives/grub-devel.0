Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EKL3L-00083w-Lt
	for mharc-grub-devel@gnu.org; Tue, 27 Sep 2005 15:23:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EKL3G-000815-4f
	for grub-devel@gnu.org; Tue, 27 Sep 2005 15:23:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EKKvH-0006Sx-HM
	for grub-devel@gnu.org; Tue, 27 Sep 2005 15:15:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EKKvE-0006Hl-AN
	for grub-devel@gnu.org; Tue, 27 Sep 2005 15:15:24 -0400
Received: from [208.176.144.228] (helo=ns1.pwrseries.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EKKvD-0007rm-Vr
	for grub-devel@gnu.org; Tue, 27 Sep 2005 15:15:24 -0400
Received: from jmd (w238.z208176144.sjc-ca.dsl.cnc.net [208.176.144.238])
	(authenticated bits=0)
	by ns1.pwrseries.com (8.12.8/8.12.8) with ESMTP id j8RIqYYu025042
	(version=TLSv1/SSLv3 cipher=DES-CBC3-SHA bits=168 verify=NO)
	for <grub-devel@gnu.org>; Tue, 27 Sep 2005 11:52:34 -0700
From: "Joseph M Dupre (AVAB Inc.)" <dupre@avab.com>
To: grub-devel@gnu.org
Date: Tue, 27 Sep 2005 12:15:19 -0700
MIME-Version: 1.0
Message-ID: <433937D7.30748.AAAC1F@localhost>
Priority: normal
X-mailer: Pegasus Mail for Windows (4.21c)
Content-type: text/plain; charset=US-ASCII
Content-transfer-encoding: 7BIT
Content-description: Mail message body
Subject: Is Disk-on-Chip (DOC) support planned?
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
X-List-Received-Date: Tue, 27 Sep 2005 19:23:42 -0000

Q: Is there any intent to incorporate Disk-on-Chip support within 
future releases of grub?

For a while there was a patch maintained by the Linux MTD developers 
(http://www.linux-mtd.infradead.org) to enable GRUB to boot from a 
Disk-on-Chip (DOC) flash device.  The most recent patch was for grub-
2003-11-10.  There appears to be multiple dependency problems which 
makes using this patch today difficult.  (Specific versions of GCC, 
autoconf and automake are required to build).

If there was a DOC patch that worked with the curent grub CVS, would 
you consider incorporating it? 

- Joe



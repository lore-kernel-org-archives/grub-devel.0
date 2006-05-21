Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fhqmt-0004aB-Do
	for mharc-grub-devel@gnu.org; Sun, 21 May 2006 12:28:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fhqms-0004a2-4m
	for grub-devel@gnu.org; Sun, 21 May 2006 12:28:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fhqmn-0004Zg-O7
	for grub-devel@gnu.org; Sun, 21 May 2006 12:28:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fhqmn-0004Zd-IQ
	for grub-devel@gnu.org; Sun, 21 May 2006 12:28:09 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fhqqb-0007WG-5F
	for grub-devel@gnu.org; Sun, 21 May 2006 12:32:05 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id B882C3CAA6516
	for <grub-devel@gnu.org>; Sun, 21 May 2006 19:58:26 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 8E44A3CAA6515
	for <grub-devel@gnu.org>; Sun, 21 May 2006 19:58:26 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 21 May 2006 18:28:07 +0200
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200605211828.07911.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.499848, version=0.17.2
Subject: bug and reaction about nested functions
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
X-List-Received-Date: Sun, 21 May 2006 16:28:14 -0000

Please add comments on this bug entry if you want to prohibit executable 
stacks:

http://gcc.gnu.org/bugzilla/show_bug.cgi?id=27702

Okuji



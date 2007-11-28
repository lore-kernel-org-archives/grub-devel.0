Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IxQeP-0004K7-1C
	for mharc-grub-devel@gnu.org; Wed, 28 Nov 2007 12:24:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IxQeN-0004II-Ab
	for grub-devel@gnu.org; Wed, 28 Nov 2007 12:24:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IxQeL-0004FN-4J
	for grub-devel@gnu.org; Wed, 28 Nov 2007 12:24:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IxQeK-0004F3-O5
	for grub-devel@gnu.org; Wed, 28 Nov 2007 12:24:36 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <computerpro@cfl.rr.com>) id 1IxQeK-0008WD-Bi
	for grub-devel@gnu.org; Wed, 28 Nov 2007 12:24:36 -0500
Received: from localhost.localdomain ([70.121.142.58])
	by cdptpa-omta01.mail.rr.com with ESMTP id
	<20071128172430.EVCA27254.cdptpa-omta01.mail.rr.com@localhost.localdomain>
	for <grub-devel@gnu.org>; Wed, 28 Nov 2007 17:24:30 +0000
Message-ID: <474DA47A.3020504@cfl.rr.com>
Date: Wed, 28 Nov 2007 12:25:14 -0500
From: Vince Radice <computerpro@cfl.rr.com>
User-Agent: Thunderbird 2.0.0.5 (X11/20070727)
MIME-Version: 1.0
To: Grub <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Guidance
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
X-List-Received-Date: Wed, 28 Nov 2007 17:24:39 -0000

I am having a problem with GRUB 1 and 2.  It seems that neither version 
correctly works with my IDE controller.  I have 2 hdds but grub (both 
versions) only recognize the first.  From what I can determine, I am 
unique in having this problem and the only way to get it fixed is to do 
it myself.  So, here is my request - can someone point me to the module 
that would determine the type of IDE controller installed where I would 
have to insert some code to have the controller report the correct 
number of hdds attached?  I have downloaded the source code for grub2.

Any guidance would be greatly appreciated.

Thank you,
Vince Radice



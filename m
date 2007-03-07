Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HOuvl-0004YK-Ts
	for mharc-grub-devel@gnu.org; Wed, 07 Mar 2007 07:07:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HOuvj-0004XQ-VI
	for grub-devel@gnu.org; Wed, 07 Mar 2007 07:07:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HOuvg-0004WR-VB
	for grub-devel@gnu.org; Wed, 07 Mar 2007 07:07:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HOuvg-0004WM-OT
	for grub-devel@gnu.org; Wed, 07 Mar 2007 07:07:36 -0500
Received: from relay.udl.es ([193.144.10.29] helo=relay3.udl.es)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <adrian15@raulete.net>) id 1HOuva-0000Up-7w
	for grub-devel@gnu.org; Wed, 07 Mar 2007 07:07:30 -0500
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay3.udl.es (8.13.7/8.13.7) with ESMTP id l27C73ad014210
	for <grub-devel@gnu.org>; Wed, 7 Mar 2007 13:07:16 +0100
Received: from [172.16.51.9] (PL-CAP009.udl.net [172.16.51.9])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id l27Bumq13791
	for <grub-devel@gnu.org>; Wed, 7 Mar 2007 12:56:48 +0100 (MET)
Message-ID: <45EEA87F.5090109@raulete.net>
Date: Wed, 07 Mar 2007 12:56:47 +0100
From: adrian15 <adrian15@raulete.net>
User-Agent: Thunderbird 1.5.0.8 (X11/20061107)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(relay3.udl.es [10.69.4.19]); Wed, 07 Mar 2007 13:07:16 +0100 (CET)
X-Virus-Scanned: ClamAV 0.88.7/2759/Wed Mar  7 00:54:09 2007 on relay3.udl.es
X-Virus-Status: Clean
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: uuid support on grub2 status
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
X-List-Received-Date: Wed, 07 Mar 2007 12:07:40 -0000

	Hi,

I am intereested on reading uuid from ext2 partitions. I've been 
searching on grub2 source code and I suppose it is very similar to the 
fs->label function (or whatever it is), maybe only a transformation from 
binary UUID to ascii UUID is the only complicated thing to add.

		But before implementing anything...

	Has anyone worked on uuid support for ext2 on grub2?		
	
adrian15



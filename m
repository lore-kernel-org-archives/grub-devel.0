Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DHTui-0008GE-ST
	for mharc-grub-devel@gnu.org; Fri, 01 Apr 2005 16:42:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DHTug-0008FJ-KE
	for grub-devel@gnu.org; Fri, 01 Apr 2005 16:42:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DHTue-0008EV-Q5
	for grub-devel@gnu.org; Fri, 01 Apr 2005 16:42:45 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DHTue-0008Dd-Ew
	for grub-devel@gnu.org; Fri, 01 Apr 2005 16:42:44 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.34) id 1DHTaa-0002j7-J0
	for grub-devel@gnu.org; Fri, 01 Apr 2005 16:22:03 -0500
Received: from [62.26.116.129] (helo=webmail.tiscali.de)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DHSQ1-0000kg-5s
	for grub-devel@gnu.org; Fri, 01 Apr 2005 15:07:01 -0500
Received: from [169.254.101.1] (213.54.96.227) by webmail.tiscali.de
	(7.0.036.1) (authenticated as matthias.christian@tiscali.de)
	id 4238E84A000833DB for grub-devel@gnu.org;
	Fri, 1 Apr 2005 22:06:59 +0200
Message-ID: <424DA9DC.6050803@tiscali.de>
Date: Fri, 01 Apr 2005 22:06:52 +0200
From: Matthias-Christian Ott <matthias.christian@tiscali.de>
User-Agent: Mozilla Thunderbird 1.0 (X11/20050108)
X-Accept-Language: de-DE, de, en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-15; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Some questions towards the boo tsequence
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
X-List-Received-Date: Fri, 01 Apr 2005 21:42:47 -0000

Hi!
I'm currently developing a small OS. But I have some questions towards 
the boot sequence:
Grub (0.9.6) is installed in the MBR of the Harddisk (512 Byte - Stage 
1) than grub loads Stage 2 which is located at a fixed address 
(specified in stage1.h), but who is this location linked an inode and 
marked as used (e.g. in the ext bitmap)? And doesn't it conflict with 
the file system? And how can I instruct grub to load a file from a not 
specified location which is maybe splited without updating it every time 
the location changes?
Maybe there are some documents which include the answers to my questions 
and dome additional information.

Thanks
Matthias-Christian Ott



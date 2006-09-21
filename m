Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQWjE-0006Uz-Pk
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2006 18:09:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQWjD-0006S9-KJ
	for grub-devel@gnu.org; Thu, 21 Sep 2006 18:09:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQWj9-0006IU-Ma
	for grub-devel@gnu.org; Thu, 21 Sep 2006 18:09:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQWj9-0006I9-J1
	for grub-devel@gnu.org; Thu, 21 Sep 2006 18:09:03 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GQWmk-00053f-NQ
	for grub-devel@gnu.org; Thu, 21 Sep 2006 18:12:46 -0400
Received: from 138.red-62-57-141.user.auna.net ([62.57.141.138]
	helo=khazad.dyndns.org)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1GQWiu-0006AK-7l; Fri, 22 Sep 2006 00:08:48 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1GQWil-0003T1-0k; Fri, 22 Sep 2006 00:08:39 +0200
Date: Fri, 22 Sep 2006 00:08:38 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20060921220838.GA12991@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
User-Agent: Mutt/1.5.13 (2006-08-11)
Cc: "Yoshinori K. Okuji" <okuji@enbug.org>
Subject: Regression with grub-probefs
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
X-List-Received-Date: Thu, 21 Sep 2006 22:09:07 -0000


Looks like grub-probefs is broken in current CVS:

$ sudo grub-probefs -v /
grub-probefs: info: changing current directory to /dev
[...]
grub-probefs: info: /dev/hda1 starts from 63
grub-probefs: info: opening the device hd0
grub-probefs: info: the size of hd0 is 156301488
grub-probefs: info: opening the device `/dev/hda'
grub-probefs: info: DOS partition 0 starts from 63
grub-probefs: info: opening hd0,0
grub-probefs: info: the size of hd0 is 156301488
grub-probefs: error: unknown device

I've performed a binary search and found that it stopped working after:

2006-06-05  Yoshinori K. Okuji  <okuji@enbug.org>

	Count partitions from 1 instead of 0 in the string representation
	of partitions. Still use 0-based internally.

I'm not sure if this applies to device.map.  Note that grub-mkdevicemap both
from before and after this commit generates the same output for me.

My (hand-editted) file is:

$ cat /boot/grub/device.map
(hd0)	/dev/hda

I also tried with (hd1) and even (hd-1), with same result.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.



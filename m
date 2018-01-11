Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eZecy-0005mi-6V
	for mharc-grub-devel@gnu.org; Thu, 11 Jan 2018 10:18:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43554)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jparmele@bruno>) id 1eZeQM-0000i2-OQ
	for grub-devel@gnu.org; Thu, 11 Jan 2018 10:05:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jparmele@bruno>) id 1eZeQJ-00077l-Fo
	for grub-devel@gnu.org; Thu, 11 Jan 2018 10:05:46 -0500
Received: from [201.203.221.117] (port=58532 helo=bruno.wildbear.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jparmele@bruno>) id 1eZeQJ-00075M-97
	for grub-devel@gnu.org; Thu, 11 Jan 2018 10:05:43 -0500
Received: by bruno.wildbear.com (Postfix, from userid 503)
	id 28C961BE14C6; Thu, 11 Jan 2018 08:29:42 -0600 (CST)
Received: from localhost (localhost [127.0.0.1])
	by bruno.wildbear.com (Postfix) with ESMTP id D52A31BE02C4
	for <grub-devel@gnu.org>; Thu, 11 Jan 2018 08:29:42 -0600 (CST)
Date: Thu, 11 Jan 2018 08:29:42 -0600 (CST)
From: Joseph Parmelee <jparmele@bruno>
To: grub-devel@gnu.org
Subject: Can't read md0 with grub
Message-ID: <alpine.LNX.2.20.1801110817070.501@bruno>
User-Agent: Alpine 2.20 (LNX 67 2015-01-07)
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset=US-ASCII
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 201.203.221.117
X-Mailman-Approved-At: Thu, 11 Jan 2018 10:18:47 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Jan 2018 15:05:47 -0000

Good morning:

I have been using a raid1 array (version 09) with grub for several years. 
My grub.cfg file loads module mdraid09.mod which seems to work.  Suddenly 
grub cannot see /boot/vmlimuz-4.14.11 or /boot/vmlinuz-4.14.12 and always 
loads /boot/vmlinuz-4.14.10 at boot even though /boot/vmlinuz is a soft 
link to newer kernels.  What is wrong.  Thanks in advance for any help.

Yours,

Joseph W. Parmelee
jparmele@wildbear.com



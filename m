Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xr8Wo-00077n-9R
	for mharc-grub-devel@gnu.org; Wed, 19 Nov 2014 11:54:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49121)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aperry@snowmoose.com>) id 1Xr8Wf-0006wQ-70
	for grub-devel@gnu.org; Wed, 19 Nov 2014 11:54:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aperry@snowmoose.com>) id 1Xr8WX-0003UP-1I
	for grub-devel@gnu.org; Wed, 19 Nov 2014 11:54:41 -0500
Received: from outbound-relay.guardedhost.com ([216.239.133.251]:9868)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aperry@snowmoose.com>) id 1Xr8WW-0003Tz-SF
	for grub-devel@gnu.org; Wed, 19 Nov 2014 11:54:32 -0500
Received: from relay.omnis.com (ten-mx01.omnis.com [216.239.133.141])
	by outbound-relay.guardedhost.com (Postfix) with ESMTP id
	3jjVVV0nZrz3y9Z
	for <grub-devel@gnu.org>; Wed, 19 Nov 2014 16:54:26 +0000 (GMT)
Received: from [192.168.0.46] (174-21-146-214.tukw.qwest.net [174.21.146.214])
	(Authenticated sender: aperry@snowmoose.com)
	by relay.omnis.com (Postfix) with ESMTPSA id 3jjVVT2ScZzybT
	for <grub-devel@gnu.org>; Wed, 19 Nov 2014 16:54:25 +0000 (GMT)
From: Alan Perry <aperry@snowmoose.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
Subject: HTTP with other ports
Message-Id: <E6FB7321-6988-4F71-9278-597AB16DF483@snowmoose.com>
Date: Wed, 19 Nov 2014 08:54:24 -0800
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
X-Mailer: iPhone Mail (11D257)
X-Virus-Scanned: clamav-milter 0.98.4 at ten-mx01.omnis.com
X-Virus-Status: Clean
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse-Id: 657803fc-160c-4397-9006-d7e3d43ae481
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 216.239.133.251
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 Nov 2014 16:54:49 -0000

Has anyone come up with a general way to change the port number in the http m=
odule? Right now it is hard coded to be 80, but it is very common to do HTTP=
 over another port number.

I was thinking about extending the device name syntax for network devices an=
d/or adding a 'default port' (with a command to set it) to go with default s=
erver. I did an implementation that works for my needs but don't think it is=
 a good general purpose implementation.

Has anyone else done work here or have ideas for using alternate port number=
s with HTTP?

alan



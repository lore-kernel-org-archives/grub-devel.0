Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SS5sq-0001Br-69
	for mharc-grub-devel@gnu.org; Wed, 09 May 2012 08:20:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51784)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lokesh_c@hotmail.com>) id 1SS5si-0001Bj-VT
	for grub-devel@gnu.org; Wed, 09 May 2012 08:20:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lokesh_c@hotmail.com>) id 1SS5se-0001dN-76
	for grub-devel@gnu.org; Wed, 09 May 2012 08:20:36 -0400
Received: from snt0-omc3-s32.snt0.hotmail.com ([65.55.90.171]:19485)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lokesh_c@hotmail.com>) id 1SS5se-0001d9-2Z
	for grub-devel@gnu.org; Wed, 09 May 2012 08:20:32 -0400
Received: from SNT115-W33 ([65.55.90.136]) by snt0-omc3-s32.snt0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.4675); 
	Wed, 9 May 2012 05:20:30 -0700
Message-ID: <SNT115-W338456B150A25D934ADA8DE5110@phx.gbl>
X-Originating-IP: [128.107.239.233]
From: lokesh c <lokesh_c@hotmail.com>
To: <grub-devel@gnu.org>
Subject: uefi pxe boot with latest grub2
Date: Wed, 9 May 2012 05:20:29 -0700
Importance: Normal
In-Reply-To: <SNT115-W399B9E9557938F5FCCB4BEE5110@phx.gbl>
References: <SNT115-W399B9E9557938F5FCCB4BEE5110@phx.gbl>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginalArrivalTime: 09 May 2012 12:20:30.0121 (UTC)
	FILETIME=[1FAFB190:01CD2DDE]
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
X-Received-From: 65.55.90.171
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
X-List-Received-Date: Wed, 09 May 2012 12:20:42 -0000




=A0Hi=2C am trying pxe boot in latest trunk. I wouldn't get this pxeboot to=
 work. grub2 gets loaded and it goes to grub menu. With debugs enabled I se=
e below logs


=A0kern/disk.c:230: Opening `tftp=2C172.23.25.142'...
=A0disk/efi/efidisk.c:463: opening tftp
=A0kern/disk.c:312: Opening `tftp=2C172.23.25.142' failed.
=A0kern/disk.c:326: Closing `tftp'.


=A0I didn't see efinet code getting invoked. Would u tell me whats missing?


=A0Thanks
=A0-Lokesh
 		 	   		  =


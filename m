Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TLkJA-00013Y-V5
	for mharc-grub-devel@gnu.org; Tue, 09 Oct 2012 20:37:56 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44597)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TLkJ8-00012y-O6
	for grub-devel@gnu.org; Tue, 09 Oct 2012 20:37:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TLkJ7-0005mt-Gs
	for grub-devel@gnu.org; Tue, 09 Oct 2012 20:37:54 -0400
Received: from qmta12.emeryville.ca.mail.comcast.net ([76.96.27.227]:49934)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TLkJ7-0005mS-7c
	for grub-devel@gnu.org; Tue, 09 Oct 2012 20:37:53 -0400
Received: from omta17.emeryville.ca.mail.comcast.net ([76.96.30.73])
	by qmta12.emeryville.ca.mail.comcast.net with comcast
	id 900l1k0091afHeLACCdrJZ; Wed, 10 Oct 2012 00:37:51 +0000
Received: from [192.168.1.145] ([24.9.205.42])
	by omta17.emeryville.ca.mail.comcast.net with comcast
	id 9CYp1k00R0vQSkg8dCYq3F; Wed, 10 Oct 2012 00:32:51 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1283)
Subject: Re: Signature verification in GRUB
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <alpine.DEB.2.02.1210091456130.27430@salmon-of-wisdom>
Date: Tue, 9 Oct 2012 18:32:49 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <0A339188-C432-43E9-AE19-23713E88A26E@colorremedies.com>
References: <alpine.DEB.2.02.1210091456130.27430@salmon-of-wisdom>
To: Geoffrey Thomas <gthomas@mokafive.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1283)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 76.96.27.227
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
X-List-Received-Date: Wed, 10 Oct 2012 00:37:55 -0000

Google
"secure boot" site:mjg59.dreamwidth.org

Basically Fedora 18 will be the first Fedora to support UEFI Secure =
Boot. They are moving to a shim bootloader before GRUB2 because GRUB2 is =
GPLv3 licensed, which requires making signing keys available =
(Installation Method requirement) so users can still make their own =
modifications and boot the system with those modifications.

The way I understand it is Fedora will use their own shim signed with =
the Microsoft key, then have the shim load GRUB2. So everything has to =
be signed or the adventure is pointless.

Another strategy is what SUSE is doing, which is a bit different, and =
worth looking into as well. This most recent post may be most applicable =
but sorta depends on understanding the background:
http://mjg59.dreamwidth.org/17542.html


Chris Murphy=


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xhjfa-0005J5-9H
	for mharc-grub-devel@gnu.org; Fri, 24 Oct 2014 14:33:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37240)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XhjfS-0005Il-NN
	for grub-devel@gnu.org; Fri, 24 Oct 2014 14:33:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XhjfM-0006Kj-QJ
	for grub-devel@gnu.org; Fri, 24 Oct 2014 14:32:54 -0400
Received: from [50.115.112.57] (port=57628 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XhjfM-0006Jk-I7
	for grub-devel@gnu.org; Fri, 24 Oct 2014 14:32:48 -0400
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:50066
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XhgfE-002ced-Rj
	for grub-devel@gnu.org; Fri, 24 Oct 2014 09:20:28 -0600
From: Chris Murphy <lists@colorremedies.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Subject: GRUB booting Mac OS X (xnu)
Message-Id: <23F75FF8-A1AA-4BE0-9CB6-1AC8C7F78CD3@colorremedies.com>
Date: Fri, 24 Oct 2014 09:20:32 -0600
To: "grub-devel@gnu.org GNU GRUB" <grub-devel@gnu.org>
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Fri, 24 Oct 2014 18:33:00 -0000

We need to re-evaluate how GRUB will boot OS X for the following =
reasons:

1. Apple OS X 10.10 (just released) now by default converts for =
existing, and new installs, the partition to use their "LVM-like" =
technology, called Core Storage. Neither GRUB nor Linux can read this =
format. So the xnu module can't locate xnu to directly boot it, nor do =
grub-mkconfig+os-prober even find that there's an OS X installation =
available, to know to create boot entries for it. This is probably the =
biggest show stopper problem; as a majority of OS X users are expected =
to be using 10.10 by the end of the year, if historical upgrade behavior =
applies.

2. Increasingly, users are using OS X's full disk encryption (FileVault =
2), which likewise uses Core Storage. GRUB xnu modules can't boot this =
either, even if the user hasn't upgraded to OS X 10.10 (applies to 10.7 =
released 4 years ago, and newer OS versions).

3. The existing GRUB xnu modules don't support signature verification, =
so it's a problem for distributions that create a prebaked grubx64.efi =
that's signed, because potentially arbitrary code can be executed by =
including the xnu module in the prebaked binary. So distributions aren't =
doing this, meaning it's not available, and thus xnu based boot entries =
for OS X fail (and have been failing for a couple years).

4. Since OS X 10.8 there's no longer a 32-bit kernel, so the 32-bit =
kernel boot option is obsolete.

My suggestion is that GRUB chainload the Apple bootloader, which is =
found on an unencrypted HFS+ formatted volume, with a unique partition =
type GUID: 426F6F74-0000-11AA-AA11-00306543ECAC (Apple Boot partition), =
colloquially called "Recovery HD". This used to work with GRUB2 of some =
version (?) but isn't anymore and I'm not sure why.
https://savannah.gnu.org/bugs/?42954
https://bugzilla.redhat.com/show_bug.cgi?id=3D1128374

Once the Apple bootloader is chainloaded, it can of course read Core =
Storage volumes, encrypted or not, and properly ask for user =
authentication if the volume is encrypted. So it seems like the simplest =
solution.


Chris Murphy=


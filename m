Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IVX7b-0005H7-SB
	for mharc-grub-devel@gnu.org; Wed, 12 Sep 2007 14:39:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IVX7a-0005H2-15
	for grub-devel@gnu.org; Wed, 12 Sep 2007 14:39:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IVX7X-0005Ge-JF
	for grub-devel@gnu.org; Wed, 12 Sep 2007 14:39:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IVX7X-0005GJ-BU
	for grub-devel@gnu.org; Wed, 12 Sep 2007 14:39:27 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IVX7W-00020b-CX
	for grub-devel@gnu.org; Wed, 12 Sep 2007 14:39:27 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IVX7N-0006Yz-1a
	for grub-devel@gnu.org; Wed, 12 Sep 2007 20:39:17 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IVX7E-0005Yy-Kr
	for grub-devel@gnu.org; Wed, 12 Sep 2007 20:39:08 +0200
Date: Wed, 12 Sep 2007 20:39:08 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070912183908.GA21153@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Subject: GRUB 2 used in Debian win32-loader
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
X-List-Received-Date: Wed, 12 Sep 2007 18:39:30 -0000


Hi,

I'd like to let you know that win32-loader, the package in Debian that enables
an easy migration path for Windows users, is now using GRUB 2, alongside
with Bean's NTFS driver and his grubutil boot mechanism.

Statisticaly, this means 150-200 people per week will be downloading and
running GRUB 2 from http://goodbye-microsoft.com/ to start a Debian installation
process on their formerly Windows machines.  For a few seconds they will be
GRUB 2 users even if they don't know it ;-)

Ah, and it's also making its way to official Debian CDs.  Expect it to be
there for lenny.  You can see a video of GRUB 2 in action (in the context of
win32-loader use demo) here:

  http://people.debian.org/~rmh/d-i/win32-loader/autorun/

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)



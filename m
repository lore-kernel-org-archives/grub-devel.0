Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eCBFk-0005GM-CF
	for mharc-grub-devel@gnu.org; Tue, 07 Nov 2017 16:17:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40742)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1eCBFh-0005FZ-1L
	for grub-devel@gnu.org; Tue, 07 Nov 2017 16:17:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1eCBFb-0003D3-Ff
	for grub-devel@gnu.org; Tue, 07 Nov 2017 16:17:44 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:56473)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1eCBFb-0003C7-8g
	for grub-devel@gnu.org; Tue, 07 Nov 2017 16:17:39 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1eCBFW-000vTv-CP>; Tue, 07 Nov 2017 22:17:34 +0100
Received: from p5dc1506d.dip0.t-ipconnect.de ([93.193.80.109]
	helo=[192.168.178.71]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1eCBFW-000c3d-4w>; Tue, 07 Nov 2017 22:17:34 +0100
Subject: Re: [PATCH] ls: prevent double open
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Snowberg <eric.snowberg@oracle.com>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	Daniel Kiper <daniel.kiper@oracle.com>
References: <1508184672-164532-1-git-send-email-eric.snowberg@oracle.com>
	<CAEaD8JMmtoVXdVhooWv6DFkZxxeODyjE=-D1yRmscqgq=hakmw@mail.gmail.com>
	<CF489EC2-C22E-4964-B31F-6D849A7B53C1@oracle.com>
	<CAEaD8JO8jOK5O+XaFSVKBKs4VTyGb7gxptfsb-CuZ4t7Zp4w0w@mail.gmail.com>
	<F667102D-C83C-4BF4-9584-570B15B89899@oracle.com>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <4ccce9c6-adb6-5711-519f-dc258e492ea9@physik.fu-berlin.de>
Date: Tue, 7 Nov 2017 22:17:34 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.4.0
MIME-Version: 1.0
In-Reply-To: <F667102D-C83C-4BF4-9584-570B15B89899@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 93.193.80.109
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 130.133.4.66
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
X-List-Received-Date: Tue, 07 Nov 2017 21:17:47 -0000

Hi Daniel and Eric!

Is there any progress on these patches?

May I suggest that we continue with the remaining SPARC patches first if
there is still disagreement on the patches that have been posted so far?

I fear that this will fall into oblivion again and we continue to be stuck
with SILO :(.

Please be assured that the Debian sparc64 porters are very happy to help
with any issues that might arise with the patches, be it in the form of
testing or helping to fix potential bugs.

Your work is highly appreciated and much anticipated :).

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


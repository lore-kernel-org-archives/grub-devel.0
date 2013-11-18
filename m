Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ViQxS-00087x-3Y
	for mharc-grub-devel@gnu.org; Mon, 18 Nov 2013 10:41:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54417)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ViQxP-00087r-FC
	for grub-devel@gnu.org; Mon, 18 Nov 2013 10:41:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ViQxO-0006Qy-Ds
	for grub-devel@gnu.org; Mon, 18 Nov 2013 10:41:47 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:40054
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ViQxO-0006Qb-7g
	for grub-devel@gnu.org; Mon, 18 Nov 2013 10:41:46 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1ViQxM-0006sj-FP
	for grub-devel@gnu.org; Mon, 18 Nov 2013 15:41:44 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1ViQgD-00068a-Dd
	for grub-devel@gnu.org; Mon, 18 Nov 2013 15:24:01 +0000
Date: Mon, 18 Nov 2013 15:24:00 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Broken gfxterm_menu tests
Message-ID: <20131118152359.GA22921@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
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
X-List-Received-Date: Mon, 18 Nov 2013 15:41:48 -0000

The gfxterm_menu functional tests fail for me:

  gfxterm_menu:
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:18 failed: 0xcc233c83 vs
  0xa948d513
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:17 failed: 0xcc233c83 vs
  0xa948d513
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:15 failed: 0x4facdedc vs
  0xab22150c
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:14 failed: 0x4facdedc vs
  0xab22150c
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:13 failed: 0x4facdedc vs
  0xab22150c
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:12 failed: 0x58950884 vs
  0xbc1bc354
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:11 failed: 0x58950884 vs
  0xbc1bc354
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:10 failed: 0x58950884 vs
  0xbc1bc354
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:9 failed: 0x8c5a6902 vs
  0x68d4a2d2
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:8 failed: 0x8c5a6902 vs
  0x68d4a2d2
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:7 failed: 0x8c5a6902 vs
  0x68d4a2d2
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:4 failed: 0xcc233c83 vs
  0xa948d513
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:3 failed: 0x9f8f359d vs
  0xfae4dc0d
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:2 failed: 0x93189e6 vs 0x27a05926
   tests/video_checksum.c:checksum:620: assert failed: 0 Checksum
  gfxterm_ch_2560x1440xrgba8888:1 failed: 0x9f8f359d vs
  0xfae4dc0d
  [lots more of the same]

Is this specific to my environment, or is it happening for everyone?  In
the latter case I guess the checksums ought to be updated.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


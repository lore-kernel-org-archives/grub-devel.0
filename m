Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XM2la-0005Nu-He
	for mharc-grub-devel@gnu.org; Mon, 25 Aug 2014 18:29:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52119)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1XM2lT-0005Ll-JB
	for grub-devel@gnu.org; Mon, 25 Aug 2014 18:29:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1XM2lP-0001L9-4p
	for grub-devel@gnu.org; Mon, 25 Aug 2014 18:29:27 -0400
Received: from b.a.painless.aa.net.uk ([81.187.30.65]:38179)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1XM2lO-0001L1-WD
	for grub-devel@gnu.org; Mon, 25 Aug 2014 18:29:23 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by a.painless.aa.net.uk with esmtps (TLSv1:AES128-SHA:128)
	(Exim 4.77) (envelope-from <cjwatson@ubuntu.com>) id 1XM2lD-0000Ad-7J
	for grub-devel@gnu.org; Mon, 25 Aug 2014 23:29:19 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1XM2lB-0005jz-6P
	for grub-devel@gnu.org; Mon, 25 Aug 2014 23:29:09 +0100
Date: Mon, 25 Aug 2014 23:29:08 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: mips-arc build failure on xz_decompress.img
Message-ID: <20140825222907.GA22063@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 81.187.30.65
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
X-List-Received-Date: Mon, 25 Aug 2014 22:29:32 -0000

I tried to enable the mips-arc platform in Debian.  When test-building,
I first ran into a GCC uninitialised warning (promoted to an error by
-Werror), which I fixed in
http://git.savannah.gnu.org/gitweb/?p=grub.git;a=commitdiff;h=1de3a48098053aaebd35232bd73e3ce3f3fdf51c.
Following that, I get:

  if test x0 = x1; then   ../grub-macho2img xz_decompress.image xz_decompress.img; else   objcopy  -O binary  --strip-unneeded -R .note -R .comment -R .note.gnu.build-id -R .reginfo -R .rel.dyn -R .note.gnu.gold-version xz_decompress.image xz_decompress.img; fi
  BFD: Warning: Writing section `.text' to huge (ie negative) file offset 0x87cfff48.
  BFD: Warning: Writing section `.rodata' to huge (ie negative) file offset 0x87d027b8.
  BFD: Warning: Writing section `.data.rel.ro' to huge (ie negative) file offset 0x87d02834.
  BFD: Warning: Writing section `.data' to huge (ie negative) file offset 0x87d02898.
  BFD: Warning: Writing section `.got' to huge (ie negative) file offset 0x87d028a8.
  objcopy:xz_decompress.img[.text]: File truncated
  Makefile:41738: recipe for target 'xz_decompress.img' failed
  make[5]: *** [xz_decompress.img] Error 1

Any idea what's going on here?  Let me know if I need to provide more
information.

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


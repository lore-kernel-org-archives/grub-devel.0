Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ebnxe-0001Sv-Vk
	for mharc-grub-devel@gnu.org; Wed, 17 Jan 2018 08:41:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32974)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hanetzer@startmail.com>) id 1ebfDR-0001bZ-GD
	for grub-devel@gnu.org; Tue, 16 Jan 2018 23:20:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hanetzer@startmail.com>) id 1ebfDN-0002gN-Vt
	for grub-devel@gnu.org; Tue, 16 Jan 2018 23:20:45 -0500
Received: from smx-7fb.smtp.startmail.com ([37.153.204.247]:44797)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <hanetzer@startmail.com>)
	id 1ebfDN-0002fB-HO
	for grub-devel@gnu.org; Tue, 16 Jan 2018 23:20:41 -0500
Received: from smx-6f5.int1.startmail.com (smx-6f5.int1.startmail.com
	[10.116.2.63])
	by smx-7fb.smtp.startmail.com (Postfix) with ESMTPS id 8EB06B7AC0;
	Wed, 17 Jan 2018 05:20:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=startmail.com;
	s=dkim; t=1516162839;
	bh=dbQaSxDBIUim4QJqqLuKDUqro48gk9xhtPQe+6Ftlqc=;
	h=From:To:Cc:Subject:Date:From;
	b=bDRXVepoKOG6H5qN6Eley1gbBjjOkL+k3JScMtxL9KzYMyGl6aymRNFCZeX7umeUe
	YDR6f9QGHhluaLnECrVyQzvuedo8CpEhbl65e7F3P+LVqgThba0V5WUBrUJ/wc01L9
	vZyGlYP642utKq+yUaHUYQ8CAnbqIAt3ZFcqIPBiB/tZxQJw11x6tU7HWTq5jLZDrs
	vPIMmEUwgGn82IxLsyNcEUir+G+Um2Rd+MsRaNuGYsj6eiiE8DSf16uIHQl6IFVIoD
	u8cHOBoLk9FNuhAkrFIH9Pl64MVrnCCh45tSJ2DSmKu6a7S0TAXDA1fVu1PstRASte
	KyrwLLv//UlHw==
From: hanetzer@startmail.com
To: grub-devel@gnu.org
Cc: phcoder@gmail.com,
	"Marty E. Plummer" <hanetzer@startmail.com>
Subject: asus c201 chromebook, coreboot/grub help?
Date: Tue, 16 Jan 2018 22:19:47 -0600
Message-Id: <20180117041947.2119-1-hanetzer@startmail.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 37.153.204.247
X-Mailman-Approved-At: Wed, 17 Jan 2018 08:41:01 -0500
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
X-List-Received-Date: Wed, 17 Jan 2018 04:20:46 -0000

From: "Marty E. Plummer" <hanetzer@startmail.com>

Greetings,

So, I've thrown together a working coreboot for the asus c201 chromebook
(codename veyron speedy), to a degree; it gets to grub prompt fine, but
I cannot input any text with the built-in keyboard, or via an external
usb keyboard.

Basic gist of how I did it was to manually compile a grub payload
external to coreboot (it currently does not support in-tree arm grub, I
may fix that myself) and included it as an elf payload. I used
rk3288-veyron-speedy.dtb sourced from the linux git tree, and included
ec.bin to coreboot as built by the chromeos sdk chroot.
-- 
2.15.1



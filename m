Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VwclH-0001Ao-Qc
	for mharc-grub-devel@gnu.org; Fri, 27 Dec 2013 14:07:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33620)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vwcl8-0001AS-9r
	for grub-devel@gnu.org; Fri, 27 Dec 2013 14:07:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vwckz-0007Lp-TD
	for grub-devel@gnu.org; Fri, 27 Dec 2013 14:07:46 -0500
Received: from mail-la0-x22f.google.com ([2a00:1450:4010:c03::22f]:54670)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vwckz-0007Lj-Kz
	for grub-devel@gnu.org; Fri, 27 Dec 2013 14:07:37 -0500
Received: by mail-la0-f47.google.com with SMTP id ep20so4377840lab.20
	for <grub-devel@gnu.org>; Fri, 27 Dec 2013 11:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:subject:from:to:date:content-type:mime-version
	:content-transfer-encoding;
	bh=i464x2z90mLt4HuOHyYkn4NPklqcGcIUxzaENbvElLU=;
	b=mNu/87Z4w1CJwMO3zfvmIS9F9jXi3rp2aS3YTNATGab3nzf0DYS6G3RwQkQQAJgOZK
	e2up1ugVsbUQsKiPK3lm+tTaJ9DvlKqhne6fxivpcbP1gBR0we/Q4H3jqpQWBpivL2H7
	zMnYqYLUud4kEAyKZfSyZpH4wQv5GF5yN2yyeHIwJDpmDYAXwa7+nVjD9wlPyKppJqre
	gRQmMqm9dI/5zGhLgD1PzpcaFrH/VoR3s27yoU/Mq44wz9nYmHeL9kIt4qU3fph0uUah
	HJDCqiFrVWsuKI1+c4HjM0/XZr72hJsQtyperhniT9/aCc+EOm72Lx28zlhBz7vHmisL
	fmeA==
X-Received: by 10.112.50.15 with SMTP id y15mr4300036lbn.57.1388171256616;
	Fri, 27 Dec 2013 11:07:36 -0800 (PST)
Received: from [192.168.1.44] (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134]) by mx.google.com with ESMTPSA id
	qx1sm21648414lbb.15.2013.12.27.11.07.35 for <grub-devel@gnu.org>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 27 Dec 2013 11:07:36 -0800 (PST)
Message-ID: <1388171255.918.80.camel@opensuse.site>
Subject: aarch64: relocation 0x105 is not implemented yet.
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Date: Fri, 27 Dec 2013 23:07:35 +0400
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.10.2 
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22f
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
X-List-Received-Date: Fri, 27 Dec 2013 19:07:54 -0000

I tried to build RPM for aarch64; it fails building image with

[ 1273s] + ./grub-mkimage -O arm64-efi -o grub.efi --prefix= -d
grub-core all_video boot cat chain configfile echo efinet font gfxmenu
gfxterm gzio halt iso9660 jpeg minicmd normal part_apple part_msdos
part_gpt password_pbkdf2 png reboot search search_fs_uuid search_fs_file
search_label sleep test video fat loadenv linux ext2 btrfs ext2 xfs jfs
reiserfs efinet tftp mdraid09 mdraid1x lvm
[ 1273s] ./grub-mkimage: error: relocation 0x105 is not implemented yet.

Tools are

gcc48-4.8.2+r203692-2.1
binutils-2.24-1.1

This is native build, no cross.

[  420s] checking build system type... aarch64-unknown-linux-gnu
[  420s] checking host system type... aarch64-unknown-linux-gnu
[  420s] checking target system type... aarch64-suse-linux-gnu


I do not have access to build system itself (OBS) only logs are
available.



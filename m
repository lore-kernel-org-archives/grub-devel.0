Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VuosG-0005tb-1C
	for mharc-grub-devel@gnu.org; Sun, 22 Dec 2013 14:39:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44361)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vuos5-0005jn-RU
	for grub-devel@gnu.org; Sun, 22 Dec 2013 14:39:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vuorx-0000Sv-Fe
	for grub-devel@gnu.org; Sun, 22 Dec 2013 14:39:29 -0500
Received: from mail-la0-x234.google.com ([2a00:1450:4010:c03::234]:59830)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vuorx-0000Sj-7X
	for grub-devel@gnu.org; Sun, 22 Dec 2013 14:39:21 -0500
Received: by mail-la0-f52.google.com with SMTP id y1so1921110lam.39
	for <grub-devel@gnu.org>; Sun, 22 Dec 2013 11:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:subject:from:to:date:content-type:mime-version
	:content-transfer-encoding;
	bh=ZBMa+vHVigaLWnfFbGGEaeiKr7UBAOz2VAX4g73PMjA=;
	b=g2hqhk9yizr07451Lk1Ff7CCkNlhGswkqO8BvkaruOU9w/MKCeh9rgrvd4bmd8/76L
	JTHacsE5lyvdGcaewelNL0driaXbKZg8WA5p3IuTUgCzoQbEdc0JAS8nyDvPa/J31gIg
	gsh59rlCC4zDXXdpDWlBP/tgl6d0dV2SECYbLnS8g+yi6ULR8SXcPiDVddYIEHuiNtbQ
	Znc8zEqtr+JOkr/PHE3/McmduVbeGCprPKiJUN6KJNS448wq/u+eycAZUQZgECrRHfMm
	LULaJDlu6ZES2vBJE7A66cddP9FU2H3M+5aezHlfp79qYHX1PIqhdxTcKA1uQ7L3U3Eg
	IqjA==
X-Received: by 10.112.55.212 with SMTP id u20mr8622196lbp.4.1387741160120;
	Sun, 22 Dec 2013 11:39:20 -0800 (PST)
Received: from [192.168.1.44] (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134])
	by mx.google.com with ESMTPSA id bl6sm9884730lbb.5.2013.12.22.11.39.19
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 22 Dec 2013 11:39:19 -0800 (PST)
Message-ID: <1387741158.918.27.camel@opensuse.site>
Subject: arm64 in grub-mkconfig and grub-file?
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Date: Sun, 22 Dec 2013 23:39:18 +0400
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.10.2 
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::234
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
X-List-Received-Date: Sun, 22 Dec 2013 19:39:39 -0000

Should not they have explicit arm64 support? I assume, images for arm
and arm64 are different and not interchangeable?



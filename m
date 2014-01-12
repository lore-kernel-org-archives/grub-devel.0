Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2Jxb-0008Dt-R8
	for mharc-grub-devel@gnu.org; Sun, 12 Jan 2014 07:16:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36866)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2JxV-0008Dc-Cw
	for grub-devel@gnu.org; Sun, 12 Jan 2014 07:16:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2JxP-0002YT-RE
	for grub-devel@gnu.org; Sun, 12 Jan 2014 07:16:05 -0500
Received: from mail-lb0-x236.google.com ([2a00:1450:4010:c04::236]:40885)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2JxP-0002YP-JB
	for grub-devel@gnu.org; Sun, 12 Jan 2014 07:15:59 -0500
Received: by mail-lb0-f182.google.com with SMTP id l4so4612588lbv.13
	for <grub-devel@gnu.org>; Sun, 12 Jan 2014 04:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id;
	bh=NwKIEXZl94XPIMuMOWUHtdJ4Tkj/B6Ixyc/L9AoOh90=;
	b=0dxvHJWoY5BQg7f0WaixyA2pYs0XvpRYE/CeTTfivC6jZBD8yZSltN77TO3Zc5j0pK
	ojiF2oYqxYs2VZWd8XZmhxbXwbW4kjwZVzG6IqoMlUWicaPKFNQMPwCuxzocmGszyVm3
	9WmdrfJYGx3UHGNTcUPzA8dWA+OxBqfP0PHKmcamBP9lCP3Oat3EIBLMxiNvsUQT8BYu
	RgLuIWz+/cQ0dBVrInyl9rks1z1iaz0O+b9vBt/+eOibZ2Vlh53MUErHhgg1dAUFvdiX
	lc6lPK0kIgVNN7yF1RMLV83AAY6S98WZ/iRbCkiC2TSzEA70swtRTE0LJ0qiSVc5sDcm
	yQUA==
X-Received: by 10.152.234.231 with SMTP id uh7mr8005388lac.10.1389528958560;
	Sun, 12 Jan 2014 04:15:58 -0800 (PST)
Received: from localhost.localdomain (ppp91-76-163-241.pppoe.mtu-net.ru.
	[91.76.163.241])
	by mx.google.com with ESMTPSA id ko6sm2015290lac.1.2014.01.12.04.15.57
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 12 Jan 2014 04:15:58 -0800 (PST)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] look for DejaVu also in /usr/share/fonts/truetype
Date: Sun, 12 Jan 2014 16:15:54 +0400
Message-Id: <1389528954-24812-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::236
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
X-List-Received-Date: Sun, 12 Jan 2014 12:16:11 -0000

It is installed in this path on openSUSE.

---
 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 7c5d080..e80c074 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1375,7 +1375,7 @@ fi
 
 if test x"$starfield_excuse" = x; then
    for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
-     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu; do
+     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu /usr/share/fonts/truetype; do
         if test -f "$dir/DejaVuSans.$ext"; then
           DJVU_FONT_SOURCE="$dir/DejaVuSans.$ext"
           break 2
-- 
tg: (0776112..) u/dejavu-path (depends on: master)


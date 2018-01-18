Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ecFNY-0002ji-2q
	for mharc-grub-devel@gnu.org; Thu, 18 Jan 2018 13:57:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46983)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dannf@dannf.org>) id 1ecFNV-0002iB-BV
	for grub-devel@gnu.org; Thu, 18 Jan 2018 13:57:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dannf@dannf.org>) id 1ecFNR-0003pZ-Ft
	for grub-devel@gnu.org; Thu, 18 Jan 2018 13:57:33 -0500
Received: from complete.lackof.org ([198.49.126.79]:33920)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <dannf@dannf.org>) id 1ecFNR-0003ot-Ai
	for grub-devel@gnu.org; Thu, 18 Jan 2018 13:57:29 -0500
Received: from localhost (c-73-217-118-12.hsd1.co.comcast.net [73.217.118.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256
	bits)) (Client did not present a certificate)
	by complete.lackof.org (Postfix) with ESMTPSA id B902833E0051
	for <grub-devel@gnu.org>; Thu, 18 Jan 2018 11:57:26 -0700 (MST)
Date: Thu, 18 Jan 2018 11:57:26 -0700
From: dann frazier <dann.frazier@canonical.com>
To: grub-devel@gnu.org
Subject: [PATCH] Keep the native terminal active when enabling gfxterm
Message-ID: <20180118185726.GA29273@xps13.dannf>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.9.2 (2017-12-15)
X-Virus-Scanned: clamav-milter 0.99.2 at complete.lackof.org
X-Virus-Status: Clean
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 198.49.126.79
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
X-List-Received-Date: Thu, 18 Jan 2018 18:57:34 -0000

grub-mkconfig will set GRUB_TERMINAL_OUTPUT to "gfxterm" unless the user
has overridden it. On EFI systems, this will stop output from going to the
default "console" terminal. When the EFI fw console is configured to output to
both serial and video, this will cause GRUB to only display on video - while
continuing to accept input from both video and serial.

Instead of switching from "console" to "gfxterm", let's output to both.
---
 util/grub.d/00_header.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub.d/00_header.in b/util/grub.d/00_header.in
index 93a90233e..8d46fc973 100644
--- a/util/grub.d/00_header.in
+++ b/util/grub.d/00_header.in
@@ -221,7 +221,7 @@ case x${GRUB_TERMINAL_OUTPUT} in
   ;;
   x*)
     cat << EOF
-terminal_output ${GRUB_TERMINAL_OUTPUT}
+terminal_output --append ${GRUB_TERMINAL_OUTPUT}
 EOF
   ;;
 esac
-- 
2.15.1



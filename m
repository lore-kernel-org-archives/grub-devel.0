Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aO8iK-0001Nz-1X
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57437)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iF-0001DN-1I
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iE-0001rB-6k
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:34 -0500
Received: from sub5.mail.dreamhost.com ([208.113.200.129]:54590
	helo=homiemail-a114.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iE-0001r5-0Q
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:34 -0500
Received: from homiemail-a114.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a114.g.dreamhost.com (Postfix) with ESMTP id 668A8600CF22E;
	Tue, 26 Jan 2016 10:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=shealevy.com; h=from:to:cc
	:subject:date:message-id:in-reply-to:references; s=shealevy.com;
	bh=i/hPIovN5+P/r7wEOWraMDjQqlQ=; b=gsq3ev005UhzuJJlgOGkFt+qzGUb
	99PR/faa02CHOqW5j6c1cWoJ4RO53sW0s8FQP+HpluV2BMI6yvKmtHxyDKrQzvg7
	gRTQbdlgVDoj8llhB8so5ALHmJkfeeD01vQnPt9eIOOcKZgOY1I+MBN3NCGSxCoZ
	NktqnSwT1wjkXsQ=
Received: from shlevy-laptop.hsd1.nh.comcast.net.
	(c-73-186-74-217.hsd1.nh.comcast.net [73.186.74.217])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-SHA256 (128/128 bits))
	(No client certificate requested)
	(Authenticated sender: shea@shealevy.com)
	by homiemail-a114.g.dreamhost.com (Postfix) with ESMTPSA id
	F3646600CF22F; Tue, 26 Jan 2016 10:51:32 -0800 (PST)
From: Shea Levy <shea@shealevy.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 7/7] Add android_bootimg to changelog
Date: Tue, 26 Jan 2016 13:51:22 -0500
Message-Id: <1453834282-28691-8-git-send-email-shea@shealevy.com>
X-Mailer: git-send-email 2.7.0
In-Reply-To: <1453834282-28691-1-git-send-email-shea@shealevy.com>
References: <1453834282-28691-1-git-send-email-shea@shealevy.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 208.113.200.129
Cc: Shea Levy <shea@shealevy.com>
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
X-List-Received-Date: Tue, 26 Jan 2016 18:51:36 -0000

---
 ChangeLog-2015 | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ChangeLog-2015 b/ChangeLog-2015
index 869f6bf..cfab4fc 100644
--- a/ChangeLog-2015
+++ b/ChangeLog-2015
@@ -1,3 +1,7 @@
+2015-01-26  Shea Levy  <shea@shealevy.com>
+
+	Add driver for android bootimg filesystem.
+
 2015-01-23  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	* tests/file_filter/file: Really add missing file.
-- 
2.7.0



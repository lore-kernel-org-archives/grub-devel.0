Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lf2SM-0004vO-8e
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 20:33:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lf2SJ-0004uQ-UG
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:33:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lf2SJ-0004u3-BJ
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:59 -0500
Received: from [199.232.76.173] (port=33253 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lf2SI-0004tr-TN
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:59 -0500
Received: from mx20.gnu.org ([199.232.41.8]:35443)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <davem@davemloft.net>) id 1Lf2SI-00070M-KB
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:58 -0500
Received: from [74.93.104.97] (helo=sunset.davemloft.net)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Lf2SH-0007Fl-Tq
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:58 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id D0026C8D983
	for <grub-devel@gnu.org>; Wed,  4 Mar 2009 17:32:43 -0800 (PST)
Date: Wed, 04 Mar 2009 17:32:43 -0800 (PST)
Message-Id: <20090304.173243.138420567.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: [PATCH 10/10]: Strip boot block built objects.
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
X-List-Received-Date: Thu, 05 Mar 2009 01:33:00 -0000


2009-03-04 David S. Miller <davem@davemloft.net>

	* genmk.rb: Strip object files built for boot images.
---
 genmk.rb |    1 +
 1 files changed, 1 insertions(+), 0 deletions(-)

diff --git a/genmk.rb b/genmk.rb
index fe022cd..83ef639 100644
--- a/genmk.rb
+++ b/genmk.rb
@@ -61,6 +61,7 @@ MOSTLYCLEANFILES += #{deps_str}
 
 #{exe}: #{objs_str}
 	$(TARGET_CC) -o $@ $^ $(TARGET_LDFLAGS) $(#{prefix}_LDFLAGS)
+	$(STRIP) --strip-unneeded -R .note -R .comment -R .note.gnu.build-id $@
 
 " + objs.collect_with_index do |obj, i|
       src = sources[i]
-- 
1.6.2




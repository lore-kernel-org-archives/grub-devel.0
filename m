Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pc3Pj-0007gb-SN
	for mharc-grub-devel@gnu.org; Tue, 14 Mar 2023 08:05:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pc3PH-0007Wv-G4
 for grub-devel@gnu.org; Tue, 14 Mar 2023 08:05:39 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pc3PF-0008Ah-RD
 for grub-devel@gnu.org; Tue, 14 Mar 2023 08:05:31 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1678795529;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fHXwyhaLD8VN4Dk6wVAO1BiyxwaxDfYSH8ARB64EQHg=;
 b=cvMinN78s7xSnea78cH2AtJ45+vk1QUy/nzL4qWrKNS+Rh5cOhd4LMEGAIq1yx2ip952lS
 Jn/YhxLIAuUdE3YbTidaoY6pRXk3NkkbLIsEQmib5DdBfHadsWzf/3cmdyqT/PtUBEa8RV
 Vzma4jysioGY5h3FIQB4EMIOmFGCyXQ=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-124-2Ih4dR3pNvKQJL2xlbFDiQ-1; Tue, 14 Mar 2023 08:05:26 -0400
X-MC-Unique: 2Ih4dR3pNvKQJL2xlbFDiQ-1
Received: from smtp.corp.redhat.com (int-mx10.intmail.prod.int.rdu2.redhat.com
 [10.11.54.10])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id AEFE1858F09;
 Tue, 14 Mar 2023 12:05:25 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.193.107])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 7E3B1400F52;
 Tue, 14 Mar 2023 12:05:24 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Gerd Hoffmann <kraxel@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Glenn Washburn <development@efficientek.com>,
 Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH v4 8/8] util/grub.d: Activate bli module on EFI
Date: Tue, 14 Mar 2023 13:04:58 +0100
Message-Id: <20230314120458.117123-9-osteffen@redhat.com>
In-Reply-To: <20230314120458.117123-1-osteffen@redhat.com>
References: <20230314120458.117123-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.10
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Mar 2023 12:05:43 -0000

Add a new configuration drop-in file that loads the bli module and runs
the command if booting on the EFI platform.

Signed-off-by: Oliver Steffen <osteffen@redhat.com>
---
 Makefile.util.def     |  6 ++++++
 util/grub.d/25_bli.in | 25 +++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 util/grub.d/25_bli.in

diff --git a/Makefile.util.def b/Makefile.util.def
index beaef1168..d90e59b94 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -510,6 +510,12 @@ script = {
   condition = COND_HOST_LINUX;
 };
 
+script = {
+  name = '25_bli';
+  common = util/grub.d/25_bli.in;
+  installdir = grubconf;
+};
+
 script = {
   name = '30_os-prober';
   common = util/grub.d/30_os-prober.in;
diff --git a/util/grub.d/25_bli.in b/util/grub.d/25_bli.in
new file mode 100644
index 000000000..ba0f466f0
--- /dev/null
+++ b/util/grub.d/25_bli.in
@@ -0,0 +1,25 @@
+#!/usr/bin/sh
+set -e
+
+# grub-mkconfig helper script.
+# Copyright (C) 2023  Free Software Foundation, Inc.
+#
+# GRUB is free software: you can redistribute it and/or modify
+# it under the terms of the GNU General Public License as published by
+# the Free Software Foundation, either version 3 of the License, or
+# (at your option) any later version.
+#
+# GRUB is distributed in the hope that it will be useful,
+# but WITHOUT ANY WARRANTY; without even the implied warranty of
+# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+# GNU General Public License for more details.
+#
+# You should have received a copy of the GNU General Public License
+# along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+
+cat << EOF
+if [ "\$grub_platform" = "efi" ]; then
+  insmod bli
+  bli
+fi
+EOF
-- 
2.39.2



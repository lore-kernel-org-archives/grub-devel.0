Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nS2yc-0001RA-It
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2022 15:32:06 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34900)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nS2yZ-0001Q4-TV
 for grub-devel@gnu.org; Wed, 09 Mar 2022 15:32:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:29812)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nS2yW-0000Ty-Cu
 for grub-devel@gnu.org; Wed, 09 Mar 2022 15:32:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1646857917;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=sCp1Koa7NUXV4oYBUAA2oS6Ki85XsxlyAP2pZbdaGv4=;
 b=WTmLin1Lsu/PBeIrI6edddQtYxhtTWeqwWHB2sfdw3enawsJLfhh9jNoceu5vIJX/TT3EO
 t+mf2Jm9HUSdSiLjEcB7GwPy/+SQ7gLtjwzfZhHUT2vNAgENd4w1LjhABgGptAXD9Nsh6S
 tH7FlTQdR869B1A/y1IRqe/VVXDQIRw=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-656-akVyEEcwNvmq3H7iaEjW1w-1; Wed, 09 Mar 2022 15:31:56 -0500
X-MC-Unique: akVyEEcwNvmq3H7iaEjW1w-1
Received: from smtp.corp.redhat.com (int-mx02.intmail.prod.int.phx2.redhat.com
 [10.5.11.12])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id B2C538145F6
 for <grub-devel@gnu.org>; Wed,  9 Mar 2022 20:31:55 +0000 (UTC)
Received: from eesha.redhat.com (ovpn-0-19.rdu2.redhat.com [10.22.0.19])
 by smtp.corp.redhat.com (Postfix) with ESMTP id CAAB1610E7;
 Wed,  9 Mar 2022 20:31:54 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH] Drop mention of libusb from INSTALL
Date: Wed,  9 Mar 2022 15:31:51 -0500
Message-Id: <20220309203151.631740-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.12
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 09 Mar 2022 20:32:04 -0000

9d25b0da9a8cce9b3766f4e1b449d7936d5ba124 ("Remove emu libusb support.")
dropped use of libusb, but did not remove mention of it from INSTALL.

Signed-off-by: Robbie Harwood <rharwood@redhat.com>
---
 INSTALL | 2 --
 1 file changed, 2 deletions(-)

diff --git a/INSTALL b/INSTALL
index a64f63723..48608be58 100644
--- a/INSTALL
+++ b/INSTALL
@@ -36,7 +36,6 @@ For optional grub-emu features, you need:
 
 * SDL (recommended)
 * libpciaccess (optional)
-* libusb (optional)
 
 To build GRUB's graphical terminal (gfxterm), you need:
 
@@ -252,7 +251,6 @@ corresponding platform are not needed for the platform in question.
   - Additionally for emu, for host and target.
     1. SDL is looked for in standard linker directories (-lSDL) (optional)
     2. libpciaccess is looked for in standard linker directories (-lpciaccess) (optional)
-    3. libusb is looked for in standard linker directories (-lusb) (optional)
 
   - Platform-agnostic tools and data.
     1. make is the tool you execute after ./configure.
-- 
2.34.1



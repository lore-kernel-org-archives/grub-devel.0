Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1miKu1-0004VI-Jw
	for mharc-grub-devel@gnu.org; Wed, 03 Nov 2021 14:22:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57836)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1miKty-0004Ss-DB
 for grub-devel@gnu.org; Wed, 03 Nov 2021 14:22:23 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:31573)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1miKtv-0003NU-5s
 for grub-devel@gnu.org; Wed, 03 Nov 2021 14:22:21 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1635963736;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=jYLSKjWfzjHIhkPl+ilYZa/3thjIsVZat+WKb+1QiQc=;
 b=S/XaPq4/a5ZqfJpNYSo7B/6LPFmivyBE5AdIp28FJP/QAeTCR+5S2nQ1uek9B0vNgV6KW7
 bHz53D4PPG1yZ1HziXRWLNQvipaLugS9++jadbue+6WnVhqmSf03nkutOpgwDetDTErtTN
 Fan6TOSmmcZmONbEUh2VYGIb65jCD7Q=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-522-WYh-3FvXOhKbN89anuM0rw-1; Wed, 03 Nov 2021 14:22:15 -0400
X-MC-Unique: WYh-3FvXOhKbN89anuM0rw-1
Received: from smtp.corp.redhat.com (int-mx02.intmail.prod.int.phx2.redhat.com
 [10.5.11.12])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id 77BEC8066EB
 for <grub-devel@gnu.org>; Wed,  3 Nov 2021 18:22:14 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.48.25])
 by smtp.corp.redhat.com (Postfix) with ESMTP id ED57660BF1;
 Wed,  3 Nov 2021 18:22:12 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v2 0/2] Print out load addresses for .text and .data
Date: Wed,  3 Nov 2021 14:22:05 -0400
Message-Id: <20211103182207.118313-1-rharwood@redhat.com>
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
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.717,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 03 Nov 2021 18:22:24 -0000

Hi, this is a new iteration of the patches to display virtual addresses of
grub-core/kernel.exec for use in gdb.

For this iteration, I've taken Thomas's suggestion (thanks!) to address
Glenn's reviews: instead of hiding file:line numbers, they are printed on
their own line, commented out.

Be well,
--Robbie

Peter Jones (1):
  Make a "gdb" dprintf that tells us load addresses

Robbie Harwood (1):
  Add gdb-friendly output support to grub_real_dprintf()

 grub-core/kern/dl.c       | 50 +++++++++++++++++++++++++++++++++++++++
 grub-core/kern/efi/efi.c  |  4 ++--
 grub-core/kern/efi/init.c | 26 +++++++++++++++++++-
 grub-core/kern/misc.c     |  7 +++++-
 include/grub/efi/efi.h    |  2 +-
 5 files changed, 84 insertions(+), 5 deletions(-)

-- 
2.33.0



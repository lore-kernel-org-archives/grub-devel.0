Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ofp6v-0001OG-HG
	for mharc-grub-devel@gnu.org; Tue, 04 Oct 2022 17:05:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53376)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1ofp6a-0001JO-P1
 for grub-devel@gnu.org; Tue, 04 Oct 2022 17:05:42 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:25393)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1ofp6S-0008Qi-Tm
 for grub-devel@gnu.org; Tue, 04 Oct 2022 17:05:29 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1664917524;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=OQBu6gNttlkBiHRHTVUVDKg8aaNP/m+ISYnfjOHLpok=;
 b=GLaoXoBAfUHkBF0iZwHX9W3NIgHG81LPpWTXSmb3sNn38263stlyjn7jAL2mRMG5t4wAaX
 3ZiX+l7CY/m2XvMlUvWd2Hf/e3optQoxLVa90KyOEAqqP13clkQOwhVg0jRYHFQQ3kApo5
 PFzVaWtNxQckRImy11dwUn9GiDLBTdE=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-359-5Bxx4XsjOoGfVImDF67HVQ-1; Tue, 04 Oct 2022 17:05:23 -0400
X-MC-Unique: 5Bxx4XsjOoGfVImDF67HVQ-1
Received: from smtp.corp.redhat.com (int-mx09.intmail.prod.int.rdu2.redhat.com
 [10.11.54.9])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id B42D286C041;
 Tue,  4 Oct 2022 21:05:22 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.34.241])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 6C43649BB61;
 Tue,  4 Oct 2022 21:05:22 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>,
	dkiper@net-space.pl
Subject: [PATCH v4 0/1] enable checkers on grub-module-verifierxx
Date: Tue,  4 Oct 2022 17:05:19 -0400
Message-Id: <20221004210520.178232-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.9
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 04 Oct 2022 21:05:48 -0000

Address Daniel's comments on previous version.

In particular, gcc (Debian 12.2.0-3) only warns when the redefinition is
to a different value.  It gets confused by the space, so just remove it.
This causes

    gcc -x c -fsyntax-only -Iinclude -I. util/grub-module-verifierXX.c

to build without warnings.

Interdiff attached.

Be well,
--Robbie

Peter Jones (1):
  grub-module-verifierxx.c: enable running standalone checkers

 util/grub-module-verifier32.c | 2 ++
 util/grub-module-verifier64.c | 2 ++
 util/grub-module-verifierXX.c | 9 +++++++++
 3 files changed, 13 insertions(+)

Interdiff against v3:
-- 
2.35.1



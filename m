Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1opaZs-0002kG-K6
	for mharc-grub-devel@gnu.org; Mon, 31 Oct 2022 15:36:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1opaZr-0002i1-7E
 for grub-devel@gnu.org; Mon, 31 Oct 2022 15:36:07 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1opaZi-0002NV-GH
 for grub-devel@gnu.org; Mon, 31 Oct 2022 15:35:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1667244957;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=4uWGEfuN9k+cInkYwpvDT/ovHSJuGOQxLYCHiu9/6Cw=;
 b=RSYeSHPEpNxWTgaFP1klMdCNQz0e3oPdnkz3Cv1PjSeOeJ7jSlPWYISqY3dEk+gPpFhkDm
 5mh5OmoB72VRXGubAVq8B7qOfS2e1r5c78n5F12cZaEpKBMiKkyRGk1OIrDo/FAm/Arf99
 OPEOGk5+uFzS1N90V/lE0rF4LOupGqk=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-633-fnsMvAaiNbWEvSrI_Jaebw-1; Mon, 31 Oct 2022 15:35:52 -0400
X-MC-Unique: fnsMvAaiNbWEvSrI_Jaebw-1
Received: from smtp.corp.redhat.com (int-mx09.intmail.prod.int.rdu2.redhat.com
 [10.11.54.9])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 1BD7A185A792;
 Mon, 31 Oct 2022 19:35:52 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.35.111])
 by smtp.corp.redhat.com (Postfix) with ESMTP id AD965477F5C;
 Mon, 31 Oct 2022 19:35:51 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>, dkiper@net-space.pl,
 javierm@redhat.com, phcoder@gmail.com, mchang@suse.com
Subject: [PATCH v2 0/1] Add paging instructions to interactive prompt
Date: Mon, 31 Oct 2022 15:35:48 -0400
Message-Id: <20221031193549.92061-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.9
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.048,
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
X-List-Received-Date: Mon, 31 Oct 2022 19:36:07 -0000

This patch replaces the earlier "Enable pager by default" from Peter and
Javier with the solution requested by Vladimir.

Be well,
--Robbie

Robbie Harwood (1):
  normal: Add paging instructions to interactive prompt

 grub-core/normal/main.c | 4 +++-
 grub-core/normal/term.c | 6 ++++++
 include/grub/normal.h   | 1 +
 3 files changed, 10 insertions(+), 1 deletion(-)

-- 
2.35.1



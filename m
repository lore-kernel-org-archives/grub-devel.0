Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1or08c-0003r6-ML
	for mharc-grub-devel@gnu.org; Fri, 04 Nov 2022 13:05:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1or08Z-0003qc-TN
 for grub-devel@gnu.org; Fri, 04 Nov 2022 13:05:47 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1or08Y-0007ya-6U
 for grub-devel@gnu.org; Fri, 04 Nov 2022 13:05:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1667581544;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=RH7iRdq9275AsE4w35XRpPBALaNRByb/yYmPuXJ2De8=;
 b=gFMc5mG6PO5ZhU5AR5v8VfrxknIiLWv2MoNgWwkP+nqj773B7C23f7sVG0QTvYb5jSb8qU
 w704CrXIxiz1jo5zGhBu1nR4s++u+3OsHyANktGj+4ci910MWs/I6OaXhm93INMwutf1Hm
 SbaRTIbTjWAkSrA2WI/ZUOcE3WYp7QE=
Received: from mimecast-mx02.redhat.com (mx3-rdu2.redhat.com
 [66.187.233.73]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-561-vT3YmxIeMN2luo7OKrn3NA-1; Fri, 04 Nov 2022 13:05:38 -0400
X-MC-Unique: vT3YmxIeMN2luo7OKrn3NA-1
Received: from smtp.corp.redhat.com (int-mx10.intmail.prod.int.rdu2.redhat.com
 [10.11.54.10])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 73E54381796A;
 Fri,  4 Nov 2022 17:05:38 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.32.73])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 16003492B0D;
 Fri,  4 Nov 2022 17:05:38 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>, dkiper@net-space.pl,
 javierm@redhat.com, phcoder@gmail.com, mchang@suse.com
Subject: [PATCH v3 0/1] Add paging instructions to normal and help prompts
Date: Fri,  4 Nov 2022 13:05:36 -0400
Message-Id: <20221104170537.506302-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.10
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.045,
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
X-List-Received-Date: Fri, 04 Nov 2022 17:05:48 -0000

Rewrite to address review and clarifications with suggestion from Daniel
(thanks).

Be well,
--Robbie

Robbie Harwood (1):
  Add paging instructions to normal and help prompts

 grub-core/commands/help.c | 2 ++
 grub-core/normal/main.c   | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

-- 
2.35.1



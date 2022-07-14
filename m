Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oC6dQ-0000dH-1S
	for mharc-grub-devel@gnu.org; Thu, 14 Jul 2022 17:44:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50964)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oC6dO-0000c4-BN
 for grub-devel@gnu.org; Thu, 14 Jul 2022 17:44:34 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:24894)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oC6dM-00075y-5G
 for grub-devel@gnu.org; Thu, 14 Jul 2022 17:44:33 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1657835070;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Q9g2nXPi6kt8o7H3cIyAIpFCSPsGjE/77QXOyT70Zm8=;
 b=B0PrDql5rqfOOa/UDKiDAHvQLnZ11aUpt27POEaPlt3ehX3zY44jBnXfA3rZB5tcxiHVwS
 Aijsjm9QsDp0cq7So5D+zEp2H4AtHtMyqMr7l32zNxymlAo9BZxLtSHOV5fslZ+ugK9PnW
 pPn/0ygTHxC4WbLknVawQerFxllNgmA=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-454-AxGgLbnIMu-ARucGA1In5A-1; Thu, 14 Jul 2022 17:42:59 -0400
X-MC-Unique: AxGgLbnIMu-ARucGA1In5A-1
Received: from smtp.corp.redhat.com (int-mx06.intmail.prod.int.rdu2.redhat.com
 [10.11.54.6])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 19D3B85A584
 for <grub-devel@gnu.org>; Thu, 14 Jul 2022 21:42:59 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.19.65])
 by smtp.corp.redhat.com (Postfix) with ESMTP id DD5CD2166B26;
 Thu, 14 Jul 2022 21:42:58 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v3 0/1] i386: Make pmtimer tsc calibration not take 51 seconds
 to fail
Date: Thu, 14 Jul 2022 17:42:50 -0400
Message-Id: <20220714214251.20375-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.78 on 10.11.54.6
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 14 Jul 2022 21:44:35 -0000

This is actually the fourth time this patch has been posted, but last
time it was v2, so I guess we're zero-indexing.

Changes from v2:
- Rebase forward 6 months
- Grammar pass over commit message to address Paul Menzel's review

Be well,
--Robbie

Peter Jones (1):
  i386: Make pmtimer tsc calibration not take 51 seconds to fail

 grub-core/kern/i386/tsc_pmtimer.c | 112 ++++++++++++++++++++++++------
 1 file changed, 92 insertions(+), 20 deletions(-)

-- 
2.35.1



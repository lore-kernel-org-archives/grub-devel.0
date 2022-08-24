Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oQuJB-0006y7-9y
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2022 13:36:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46456)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oQuJ6-0006kM-7T
 for grub-devel@gnu.org; Wed, 24 Aug 2022 13:36:48 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:39651)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oQuJ3-0004R6-0W
 for grub-devel@gnu.org; Wed, 24 Aug 2022 13:36:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1661362604;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=rxRrkPZ2c8o8haR5cgEA8J08aHO3GRxYmXhGVPE5SpQ=;
 b=bcc4xQQkyUIY2Au/NKd8/qdux1bbtvzQX2Is2jR927vNMTzymaWynniwHMXVQouUhFT0/i
 YvVc5C9yjcoZQWfo4My/Qt1kyGCtk0Z1mOj0YqRBoD1WkbBzo6XqrFTNw834gaaDr3FwVE
 ypnBXKQ0DH+Vc6nPl17t8p0bq2MsulY=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-657-q9MK4BDFMC-Zs7jTGHDmew-1; Wed, 24 Aug 2022 13:36:41 -0400
X-MC-Unique: q9MK4BDFMC-Zs7jTGHDmew-1
Received: from smtp.corp.redhat.com (int-mx09.intmail.prod.int.rdu2.redhat.com
 [10.11.54.9])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 16814101AA47;
 Wed, 24 Aug 2022 17:36:41 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.34.5])
 by smtp.corp.redhat.com (Postfix) with ESMTP id BAF35492C3B;
 Wed, 24 Aug 2022 17:36:39 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: phcoder@gmail.com,
	Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v2 0/1] ofnet: Fix incorrect mask for ppc64
Date: Wed, 24 Aug 2022 13:36:36 -0400
Message-Id: <20220824173637.31425-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.85 on 10.11.54.9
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
X-List-Received-Date: Wed, 24 Aug 2022 17:36:48 -0000

Changes in this version:

- Replaced changed swap_bytes32(le_to_cpu32()) with be_to_cpu32().

Please note that I'm not an expert on this platform and can only perform very
basic testing there.  However, this patch is functionally the same as one
we've been carrying downstream since late 2016 without issue.

Be well,
--Robbie

Masahiro Matsuya (1):
  net/drivers/ieee1275/ofnet: fix incorrect netmask

 grub-core/net/drivers/ieee1275/ofnet.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

-- 
2.35.1



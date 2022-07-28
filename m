Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oH8LP-0004Yv-9Y
	for mharc-grub-devel@gnu.org; Thu, 28 Jul 2022 14:34:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38378)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oH8LO-0004WP-Mb
 for grub-devel@gnu.org; Thu, 28 Jul 2022 14:34:46 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:56597)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oH8LF-0001H3-VH
 for grub-devel@gnu.org; Thu, 28 Jul 2022 14:34:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1659033275;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=xQSC2ix3qMWk1eUjd2s3t+og2w38SrGjorfJr/98EAw=;
 b=VNxfjFuimhvHXJjp4PwtnJkMAeUwqvoBAXJ+NNQBA9Y3mAN4eeUtPCT41c48HmcKzKoX3H
 1CjZpA/PoORB1+5vDmKEIrYxc8V5wDhxIbPkNAU0qzPA4idEHl+mAj1EMowmx6iSESQvHC
 nQz+0ku2H7RY+O5uw5WUIw0IciKfnhA=
Received: from mimecast-mx02.redhat.com (mx3-rdu2.redhat.com
 [66.187.233.73]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-90-bDq9I29KM_GMpU61xwJl0w-1; Thu, 28 Jul 2022 14:34:33 -0400
X-MC-Unique: bDq9I29KM_GMpU61xwJl0w-1
Received: from smtp.corp.redhat.com (int-mx08.intmail.prod.int.rdu2.redhat.com
 [10.11.54.8])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 9BC58382C998;
 Thu, 28 Jul 2022 18:34:26 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.8.141])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 4C259C04482;
 Thu, 28 Jul 2022 18:34:26 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v4 0/1] i386: Make pmtimer tsc calibration not take 51 seconds
 to fail
Date: Thu, 28 Jul 2022 14:34:15 -0400
Message-Id: <20220728183416.97749-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.85 on 10.11.54.8
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Thu, 28 Jul 2022 18:34:47 -0000

This version is to address comments from dkiper's review:

- Dropped GRUB_PMTIMER_IGNORE_BAD_READS.  The "define this to turn a behavior
  off" was too confusing, especially since it hid which case (defined or no)
  we cared about.
- Move a grub_dprintf() to be more relevant.
- Adjust type of num_iter and fix spacing/line lengths.
- Drop comment styling adjustment.

Be well,
--Robbie

Peter Jones (1):
  i386: Make pmtimer tsc calibration not take 51 seconds to fail

 grub-core/kern/i386/tsc_pmtimer.c | 99 +++++++++++++++++++++++++------
 1 file changed, 80 insertions(+), 19 deletions(-)

-- 
2.35.1



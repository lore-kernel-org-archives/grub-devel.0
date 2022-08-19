Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP98h-00008g-25
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 17:02:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40782)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oP98Z-0008Vm-0m
 for grub-devel@gnu.org; Fri, 19 Aug 2022 17:02:39 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:45050)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oP98X-0003YO-LT
 for grub-devel@gnu.org; Fri, 19 Aug 2022 17:02:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1660942957;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=SGTf1PIL8CA6T0ylsG0Yt3qRyPcqit6NiJfYYcPYuRQ=;
 b=N7RzIP90rbS/a307hVgRwsRMqeVd2OoKm7hxCt+vxrByABjvv/zjLGZz7qUgM6FPaJWFRh
 Itg+0e1/NMtbf5Ch87P5VWimhYKYsSXce/fY8ULQq582R1Cz+BgG32PPS6hIdtLeHDZGu5
 vxv/UP++WkwJ5YGo7ZfxErser/Gv+Hs=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-623-r6PSnvq9MGqk4L3OJbY5WA-1; Fri, 19 Aug 2022 17:02:30 -0400
X-MC-Unique: r6PSnvq9MGqk4L3OJbY5WA-1
Received: from smtp.corp.redhat.com (int-mx02.intmail.prod.int.rdu2.redhat.com
 [10.11.54.2])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 13B0F80A0C2;
 Fri, 19 Aug 2022 21:02:30 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.32.204])
 by smtp.corp.redhat.com (Postfix) with ESMTP id D1DBD40D2827;
 Fri, 19 Aug 2022 21:02:28 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v2 0/2] Document fwsetup and fix typo
Date: Fri, 19 Aug 2022 17:02:25 -0400
Message-Id: <20220819210227.15124-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.84 on 10.11.54.2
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
X-List-Received-Date: Fri, 19 Aug 2022 21:02:39 -0000

Resend because I chunked a bunch of other stuff that didn't belong into the
original.  Original message:

As requested in review of the recent fwsetup support series, document fwsetup
(and its option), and fix a nearby typo I noticed that caused halt's options
to not render correctly.

Be well,
--Robbie

Robbie Harwood (2):
  grub.text: Document fwsetup command
  grub.texi: Fix mismatched brackets in halt command

 docs/grub.texi | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

-- 
2.35.1



Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP91B-0001Gr-6w
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 16:55:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35240)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oP917-00017A-HU
 for grub-devel@gnu.org; Fri, 19 Aug 2022 16:54:57 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:36860)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1oP913-0002Mi-6X
 for grub-devel@gnu.org; Fri, 19 Aug 2022 16:54:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1660942492;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=bLrSFhFZEjQR7wv5TboTgZnocwMvsm/2XpgpnNHblg8=;
 b=X5+CVkVOg7VEPse1FwVsUVvAmCCvfEh6D5/lI2mPKoBPeXqKwkfKEGJVl2xiKn2yJaIkDB
 6pthJ3xQlMsqQze0wYGTV/UzyeR3/w1l1cYXlY2TYMoyS7r1L4Ve2/X7cByOWH1m+mAwJe
 PiFnXfWWF1QJ+pyhcQprmiPHFAjTFbs=
Received: from mimecast-mx02.redhat.com (mx3-rdu2.redhat.com
 [66.187.233.73]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-602-HC2js0UyMu63TPAOwwBwlQ-1; Fri, 19 Aug 2022 16:54:49 -0400
X-MC-Unique: HC2js0UyMu63TPAOwwBwlQ-1
Received: from smtp.corp.redhat.com (int-mx08.intmail.prod.int.rdu2.redhat.com
 [10.11.54.8])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id D25153C025C7;
 Fri, 19 Aug 2022 20:54:48 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.32.204])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 78684C15BBA;
 Fri, 19 Aug 2022 20:54:48 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH 0/2] grub.texi: Document fwsetup and fix typo
Date: Fri, 19 Aug 2022 16:54:35 -0400
Message-Id: <20220819205444.14525-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.85 on 10.11.54.8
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
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 19 Aug 2022 20:54:57 -0000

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



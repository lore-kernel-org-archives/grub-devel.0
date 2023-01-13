Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pGQdj-0003sv-UL
	for mharc-grub-devel@gnu.org; Fri, 13 Jan 2023 15:27:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1pGQdi-0003sQ-CU
 for grub-devel@gnu.org; Fri, 13 Jan 2023 15:27:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1pGQdg-0003Ab-E9
 for grub-devel@gnu.org; Fri, 13 Jan 2023 15:27:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1673641619;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=GhuDwwFCwqFvHifPxaIsKj/x+yqbMhtHKocc8AUjAHk=;
 b=EhC/+GbVvuFCSW89V+dXRyvcKdANaiwConyQUuK33RtgsKYJzZiDQbmQTNeK5GDCm3Ul2H
 HBFXmfPYu6gAmboshv821R2G2Q+25wGsB+83RL1CgU+9vaL1O5cTDD3T4GMgVbG9aEMMCj
 x+tmTrk/waHzysW71wtUw56CkbHiIbA=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-616-ofYb0_KSO3eZjmZAxbsBpw-1; Fri, 13 Jan 2023 15:26:54 -0500
X-MC-Unique: ofYb0_KSO3eZjmZAxbsBpw-1
Received: from smtp.corp.redhat.com (int-mx10.intmail.prod.int.rdu2.redhat.com
 [10.11.54.10])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id E6916857D0D;
 Fri, 13 Jan 2023 20:26:53 +0000 (UTC)
Received: from eesha.redhat.com (unknown [10.22.34.209])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 69DFF492B00;
 Fri, 13 Jan 2023 20:26:53 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>, dkiper@net-space.pl, dja@axtens.net,
 avnish.chouhan@ibm.com, stefanb@linux.ibm.com
Subject: [PATCH v1 0/2] ppc64le: fix problems with signed boot media
Date: Fri, 13 Jan 2023 15:26:49 -0500
Message-Id: <20230113202651.15607-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.10
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-List-Received-Date: Fri, 13 Jan 2023 20:27:02 -0000

Fix three issues uncovered while trying to use the same core.elf on both
installed systems and boot media.  CCing POWER folks I have working
emails for in case they have a better way to do any of this.

Be well,
--Robbie

Robbie Harwood (2):
  Skip diskfilter on powerpc CDs
  Fix prefix and root on ppc64le CDs

 grub-core/disk/diskfilter.c |  5 +++++
 grub-core/kern/main.c       | 17 +++++++++++++++++
 2 files changed, 22 insertions(+)

-- 
2.39.0



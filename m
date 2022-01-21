Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nB12y-0005c8-80
	for mharc-grub-devel@gnu.org; Fri, 21 Jan 2022 16:02:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35658)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nB12t-0005UG-1g
 for grub-devel@gnu.org; Fri, 21 Jan 2022 16:02:07 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:31354)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nB12q-0000Ia-C6
 for grub-devel@gnu.org; Fri, 21 Jan 2022 16:02:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1642798922;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=wq1QWMbuBdb3YSMb/0+n+xDWTlt5yKxfOoGTPLe1LhI=;
 b=aMiCyJdsAawZzzu7buL9MKODXU3OnLu7F6pITee3XW1Y9w9zzMKwYhJEarWhWxWr9rJtAE
 EXBEmDpKlXRzH8wGH+hEvqeMWpWhD/w3fGRuR8A/OdHPmRi/f/3oqS6GGkzfn6VY+wmzCF
 jZuMV96degs/Jo7NbX+StbF2dH8KcME=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-269-ttCKxEqwOcK2KD8jBDgVNg-1; Fri, 21 Jan 2022 16:02:00 -0500
X-MC-Unique: ttCKxEqwOcK2KD8jBDgVNg-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.phx2.redhat.com
 [10.5.11.13])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id 8A3A6180832B;
 Fri, 21 Jan 2022 21:01:59 +0000 (UTC)
Received: from eesha.redhat.com (ovpn-0-18.rdu2.redhat.com [10.22.0.18])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 7F24C4D72E;
 Fri, 21 Jan 2022 21:01:58 +0000 (UTC)
From: Robbie Harwood <rharwood@redhat.com>
To: grub-devel@gnu.org
Cc: development@efficientek.com,
	Robbie Harwood <rharwood@redhat.com>
Subject: [PATCH v4 0/2] mkconfig: use distro sorts when available
Date: Fri, 21 Jan 2022 16:01:53 -0500
Message-Id: <20220121210155.23956-1-rharwood@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.13
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.699,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 21 Jan 2022 21:02:08 -0000

Fixed missing space in Debian invocation and restored redundant elif clause
for clarity.

Be well,
--Robbie

Robbie Harwood (2):
  Correct sorting of kernel names containing '_'
  mkconfig: use distro sorts when available

 util/grub-mkconfig_lib.in | 94 ++++++++++++++++++++++-----------------
 1 file changed, 53 insertions(+), 41 deletions(-)

-- 
2.34.1



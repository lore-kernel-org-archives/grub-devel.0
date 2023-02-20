Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pUBLQ-000376-Ia
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2023 13:57:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pUBLI-00034w-Fi
 for grub-devel@gnu.org; Mon, 20 Feb 2023 13:56:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pUBLF-0007AS-Pv
 for grub-devel@gnu.org; Mon, 20 Feb 2023 13:56:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1676919407;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5otXd9pvgbfNNBgj+ZWmIl/YUQ7aXF+7nsZo25vsKRA=;
 b=FYcEB5aAt37ilQafe1FLf9S8rNH+WwBCXhqSEcutNg9eSLdmED4TJUizqjedA2IaOez0Xc
 HZWxjN5pwQNb1KCDb11V+BB5nZDWUhBWHJNSgzqWZxKNh7N6KthddrJT/SgfADIaLqxa5o
 JDca/DbVWtDgiF8d6yUvN7fRcPXtQAg=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-582-9BJJaRYaO7SAUwH-SRdBdA-1; Mon, 20 Feb 2023 13:56:46 -0500
X-MC-Unique: 9BJJaRYaO7SAUwH-SRdBdA-1
Received: from smtp.corp.redhat.com (int-mx06.intmail.prod.int.rdu2.redhat.com
 [10.11.54.6])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 1E609802D38
 for <grub-devel@gnu.org>; Mon, 20 Feb 2023 18:56:46 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.192.42])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 8160A2166B26;
 Mon, 20 Feb 2023 18:56:45 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: kraxel@redhat.com,
	Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH v2 7/7] commands/bli: use grub_gpt_part_guid_snprint
Date: Mon, 20 Feb 2023 19:56:30 +0100
Message-Id: <20230220185630.1404033-8-osteffen@redhat.com>
In-Reply-To: <20230220185630.1404033-1-osteffen@redhat.com>
References: <20230220185630.1404033-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.6
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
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
X-List-Received-Date: Mon, 20 Feb 2023 18:56:54 -0000

Use the new function for printing the partition guid.

Signed-off-by: Oliver Steffen <osteffen@redhat.com>
---
 grub-core/commands/bli.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/grub-core/commands/bli.c b/grub-core/commands/bli.c
index 10993222d..160cbdb34 100644
--- a/grub-core/commands/bli.c
+++ b/grub-core/commands/bli.c
@@ -83,14 +83,10 @@ get_part_uuid (grub_device_t dev, char **part_uuid)
     }
 
   guid = &entry.guid;
-  *part_uuid = grub_xasprintf (
-      "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
-      grub_le_to_cpu32 (guid->data1), grub_le_to_cpu16 (guid->data2),
-      grub_le_to_cpu16 (guid->data3), guid->data4[0], guid->data4[1],
-      guid->data4[2], guid->data4[3], guid->data4[4], guid->data4[5],
-      guid->data4[6], guid->data4[7]);
+  *part_uuid = grub_calloc (GRUB_GPT_GUID_STR_LEN + 1, sizeof (char));
   if (*part_uuid == NULL)
     status = grub_errno;
+  grub_gpt_part_guid_snprint (*part_uuid, GRUB_GPT_GUID_STR_LEN + 1, guid);
 
  fail:
   grub_disk_close (disk);
-- 
2.39.2



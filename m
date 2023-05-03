Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pu9cL-0002Mz-UT
	for mharc-grub-devel@gnu.org; Wed, 03 May 2023 06:21:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1pu9cJ-0002Ii-My
 for grub-devel@gnu.org; Wed, 03 May 2023 06:21:47 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1pu9cI-0007bx-2r
 for grub-devel@gnu.org; Wed, 03 May 2023 06:21:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1683109305;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=KFIiDz9fdXn5lbMKiXTybqUi56j800NclLwk8UtTDxE=;
 b=Kyi9YNgYhFf92bTdswzrrcXv5zuTs+EpGQf3DaFaNtuJL07QHbjqzTdvEZkSGfOkw5wutR
 ER8aUrMXRhNJzuquYfWj5nSygoFgaSMWBQYErT6G9QOzid/lSAD420wM5Jkg/orGX/oLyp
 DaMZ9vKjyYfpIEk3KO/SrNOkZcku6j4=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-582-omKcy3brMiGgxhXe2KgJxA-1; Wed, 03 May 2023 06:21:44 -0400
X-MC-Unique: omKcy3brMiGgxhXe2KgJxA-1
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-3f195129aa4so30344955e9.2
 for <grub-devel@gnu.org>; Wed, 03 May 2023 03:21:44 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1683109303; x=1685701303;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=KFIiDz9fdXn5lbMKiXTybqUi56j800NclLwk8UtTDxE=;
 b=UCHbqMzimqBrUm81EiAbYDsmoVmBe+v1n1UnslUfTVtNhus4jQ7o1l8nWhqWFe/CdN
 /EDFFeWilzbRaDdTjLC9UpaSujQg+QA+xv81N3mpHtcyI0ZMCxlV6r0FV942JEL6xR/I
 tSDtGj+ang1K4JP6V6DhoUcJGMK1xHttgTVozsnE2Mau39+fAharvPGvHt2QVKgzZvtW
 AH3KB/k9eZet8pNbWBSipYbBr3kJvKON1PWO2OFtgVkT9OC25OfmznhqzqvbcqM7VUwS
 Sb/8cN6oNgVpoz2ef3OjAFn2HZFyGIOvXlPU98KzyuRMEawJd72jlFXOlQWPDgp2lqB2
 BxUg==
X-Gm-Message-State: AC+VfDzPA2+NX68EHD+m1ve+mJYCxT1YcMOh6vrCTSxw9STCZ7JxXNh2
 Tx4MXoVNSBI/MhfgqaledLFAqGnIKuKFHSs2k1Z0il6DX9SMY0/SdzJFUNlP65aQ6n1qZWTiG5m
 2fO+thy26QUY9l1hOV41HG03F0JrrTk8fepOFFuF9Ru5fLQLsq4kFF8bXOtnaRw5KYkoZTXs=
X-Received: by 2002:a7b:c5da:0:b0:3f1:9881:78bb with SMTP id
 n26-20020a7bc5da000000b003f1988178bbmr13927415wmk.21.1683109303108; 
 Wed, 03 May 2023 03:21:43 -0700 (PDT)
X-Google-Smtp-Source: ACHHUZ5UGTdlFgKnYbhupvHWSgD5UOcacMdw2iJc6q374CemEov2XKyPF/NgciPhCQRbs4x42NHX9A==
X-Received: by 2002:a7b:c5da:0:b0:3f1:9881:78bb with SMTP id
 n26-20020a7bc5da000000b003f1988178bbmr13927394wmk.21.1683109302767; 
 Wed, 03 May 2023 03:21:42 -0700 (PDT)
Received: from p1.redhat.com (ip-62-129-184-28.evc.net. [62.129.184.28])
 by smtp.gmail.com with ESMTPSA id
 f12-20020a7bcc0c000000b003f17848673fsm1439618wmh.27.2023.05.03.03.21.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 May 2023 03:21:42 -0700 (PDT)
From: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>,
 dkiper@net-space.pl
Subject: [PATCH v2 2/3] dns: add debugging messages in recv_hook() function
Date: Wed,  3 May 2023 12:21:30 +0200
Message-Id: <20230503102131.59126-2-rmetrich@redhat.com>
X-Mailer: git-send-email 2.40.1
In-Reply-To: <20230503102131.59126-1-rmetrich@redhat.com>
References: <20230503102131.59126-1-rmetrich@redhat.com>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -22
X-Spam_score: -2.3
X-Spam_bar: --
X-Spam_report: (-2.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.171,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 03 May 2023 10:21:48 -0000

Signed-off-by: Renaud Métrich <rmetrich@redhat.com>
---
 grub-core/net/dns.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/grub-core/net/dns.c b/grub-core/net/dns.c
index f28d1099f..6993a4aba 100644
--- a/grub-core/net/dns.c
+++ b/grub-core/net/dns.c
@@ -355,6 +355,7 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
 		= GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4;
 	      grub_memcpy (&(*data->addresses)[*data->naddresses].ipv4,
 			   ptr, 4);
+	      grub_dprintf ("dns", "got A 0x%x\n", (*data->addresses)[*data->naddresses].ipv4);
 	      (*data->naddresses)++;
 	      data->stop = 1;
 	      break;
@@ -365,6 +366,10 @@ recv_hook (grub_net_udp_socket_t sock __attribute__ ((unused)),
 		= GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
 	      grub_memcpy (&(*data->addresses)[*data->naddresses].ipv6,
 			   ptr, 16);
+	      grub_dprintf ("dns", "got AAAA 0x%lx%lx\n",
+		(*data->addresses)[*data->naddresses].ipv6[0],
+		(*data->addresses)[*data->naddresses].ipv6[1]
+	      );
 	      (*data->naddresses)++;
 	      data->stop = 1;
 	      break;
-- 
2.40.1



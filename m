Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jgkSB-000279-O5
	for mharc-grub-devel@gnu.org; Thu, 04 Jun 2020 03:38:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45288)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jgkSA-000270-60
 for grub-devel@gnu.org; Thu, 04 Jun 2020 03:38:18 -0400
Received: from us-smtp-1.mimecast.com ([205.139.110.61]:43927
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jgkS9-0003JF-5n
 for grub-devel@gnu.org; Thu, 04 Jun 2020 03:38:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1591256296;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=B3rDYDvz5+er8QQNZArQLFA+xxJIExsjafAmxwdlPe0=;
 b=V2IKDHFwfj/EA8+oADYKDOmMeaN84f24p5ljchtWis0aUtl9hild9PKbts8MsEkufFL7wL
 ki6G36fDiKzuQIfacbf9mQlFeMBUzLcBdFqmW82L/f/IMLuJB9yGdfnG8X6KKcUPYVAObG
 wOZf32hDBPGxihwSGB/lQPGH9EQs1js=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-284-YppmnhmVO6qMmxLpUVj60w-1; Thu, 04 Jun 2020 03:38:14 -0400
X-MC-Unique: YppmnhmVO6qMmxLpUVj60w-1
Received: by mail-wm1-f69.google.com with SMTP id h25so2494242wmb.0
 for <grub-devel@gnu.org>; Thu, 04 Jun 2020 00:38:14 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=B3rDYDvz5+er8QQNZArQLFA+xxJIExsjafAmxwdlPe0=;
 b=r2tpr26EdtxndTyIP//WhX6lc2BHh9rKB6vqE0AfWtJGoD55KRB3zpoJ6qJ3TsAE+c
 XlfzJ2W9kfk4PvzUQofkPfUnVNNmy5X/znabD6IP7Lpn2K2km8/P0xGuvQ51YAASMT6y
 2Ih+u9vDVGJrgTh5znIcCtoZYngd1ZlAteP6yG4pYnRgGcfNPGghX/+ai0OdFLF7k9Rg
 oGVZPgTndWMDfydna2EBwQx4sNPMyqPsnPYmEPuaIQjpYCTWM/ERwjg1neTDh55jPKOt
 gxfQlPmztUqmLVFD+ShG6F+gIpcLsAsQGO17PEgUFU3kUH4IRs3LGcsvsEruklvYUEAU
 Iung==
X-Gm-Message-State: AOAM531OfhC8PT1wBvltrSKirbdi+w8VDbQ3fMI5jX9OU5evGTamrR5O
 g+iQ/4tIvuYAekhVMKdYm392X+iz6LRUE7UoONuqJDwEEima8vQ4XGqeiHuFEpF2MGACvfFS4nq
 d0yzvp/s880g=
X-Received: by 2002:a1c:4b18:: with SMTP id y24mr2855549wma.102.1591256293237; 
 Thu, 04 Jun 2020 00:38:13 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzWoibl/gXngop4rRVTgUbOMZLWcjCigtrsmHVtBgPbd55f2q/cEDT+XdLiCmivRhz+KfcAQg==
X-Received: by 2002:a1c:4b18:: with SMTP id y24mr2855526wma.102.1591256293043; 
 Thu, 04 Jun 2020 00:38:13 -0700 (PDT)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 j11sm6548904wru.69.2020.06.04.00.38.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 04 Jun 2020 00:38:12 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Michael Chang <mchang@suse.com>,
 Ken Lin <ken.lin@hpe.com>, Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH 4/4] grub.texi: Add net_bootp6 document
Date: Thu,  4 Jun 2020 09:38:02 +0200
Message-Id: <20200604073802.3258703-1-javierm@redhat.com>
X-Mailer: git-send-email 2.26.2
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=205.139.110.61; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-1.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/04 01:08:38
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 04 Jun 2020 07:38:18 -0000

From: Michael Chang <mchang@suse.com>

Update grub documentation for net_bootp6 command.

Signed-off-by: Michael Chang <mchang@suse.com>
Signed-off-by: Ken Lin <ken.lin@hpe.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 docs/grub.texi | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/docs/grub.texi b/docs/grub.texi
index 1ce9993a53f..76e21524de3 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -5425,6 +5425,7 @@ This command is only available on AArch64 systems.
 * net_add_dns::                 Add a DNS server
 * net_add_route::               Add routing entry
 * net_bootp::                   Perform a bootp/DHCP autoconfiguration
+* net_bootp6::                  Perform a DHCPv6 autoconfiguration
 * net_del_addr::                Remove IP address from interface
 * net_del_dns::                 Remove a DNS server
 * net_del_route::               Remove a route entry
@@ -5482,6 +5483,24 @@ command (@pxref{net_dhcp}).
 @end deffn
 
 
+@node net_bootp6
+@subsection net_bootp6
+
+@deffn Command net_bootp6 [@var{card}]
+Perform configuration of @var{card} using DHCPv6 protocol. If no card name is
+specified, try to configure all existing cards. If configuration was
+successful, interface with name @var{card}@samp{:dhcp6} and configured address
+is added to @var{card}.
+
+@table @samp
+@item 1 (Domain Name Server)
+Adds all servers from option value to the list of servers used during name
+resolution.
+@end table
+
+@end deffn
+
+
 @node net_del_addr
 @subsection net_del_addr
 
-- 
2.26.2



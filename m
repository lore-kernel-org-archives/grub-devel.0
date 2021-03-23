Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOVta-0003lb-Nf
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 21:31:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44186)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aru@arusahni.net>) id 1lOVtY-0003ku-O6
 for grub-devel@gnu.org; Mon, 22 Mar 2021 21:31:44 -0400
Received: from out4-smtp.messagingengine.com ([66.111.4.28]:44805)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aru@arusahni.net>) id 1lOVtW-0002YG-Ql
 for grub-devel@gnu.org; Mon, 22 Mar 2021 21:31:44 -0400
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id 3D06B5C01A8
 for <grub-devel@gnu.org>; Mon, 22 Mar 2021 21:31:40 -0400 (EDT)
Received: from imap22 ([10.202.2.72])
 by compute1.internal (MEProxy); Mon, 22 Mar 2021 21:31:40 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arusahni.net; h=
 mime-version:message-id:date:from:to:subject:content-type; s=
 fm3; bh=qMGfQ84/5apBwW3+7fOrFuMQ9eZnDmfq/BBGcPJ1QYo=; b=aO1DqfGB
 pLi2xGbU9KvjKzrnB/bM3SCwk9ccHQTWlY7AMYN06RZ1Dz5Rhib7XjclsPg8Nev2
 onderWvn3utd6hbHr/4veQxFd0lLy0zkp0WKIfDlTsFoTWR2ZIkUA7PrfvcBqVkR
 twD2vh8gP+9EqEzadWnAWyOZmdxyTVw5w9pDMAfvcCZv6cL140e4nwZFFbEztd89
 KxKDx6Wkh4UdcAPuL9YKEtL8zML68+E2yfIyj4CMdwLGkr0aQREfHam/hpjkk5wp
 Wfd323J2ITzdjETLstOw7lOwSYaoQLeUWYxsu4RlFi9eyZ3ltKAZQVcMEUpV5As0
 JCk0lXtUOZYbUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:message-id
 :mime-version:subject:to:x-me-proxy:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm2; bh=qMGfQ84/5apBwW3+7fOrFuMQ9eZnD
 mfq/BBGcPJ1QYo=; b=Qp2AypQKvn4IDFFlJCexCq3BOwr0IU0zT+yYZCNNth+bB
 7oovS2tt2Sr3bWp5Wkn///ZhIMcgeRnCF3bsJCAZ3KWBxtJkCVsxXQ4dyP+J2J+z
 FO4ByHgoWvXK/hp83Yfr1oYrgsB+lnjEzePoyT1BJ1HoZa6lh8/9kNJMs1ChbIdS
 sc2DYtOb8l1w3b8A+T2uzEFcQr8XdrseaHAR0TpCDJrMX0NnqJ5tWZZoVTO8np6C
 Y8c9RVC2Ph94pNsxTxv2xVR715k7TPBHObOqLFwONHMOc8Z1N4GGnaoWyBePHoFw
 crpc3xBcIZZQiq2qRuozTUdUDdhS6/uOF2M33S28A==
X-ME-Sender: <xms:_ERZYCPgEC9RnRzoc6gJ-8eGDQbg9IyKjoEBF1fa8MtFJwaG3Yyc8w>
 <xme:_ERZYA_9yHV5UOjB5kzG046KSYLaIBYcYoTWeuQ9bkLJigofMp4p-5lAxzadD9VIB
 B-tJHF7kBLh3ly5j_c>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduledrudeghedgfeeiucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucenucfjughrpefofgggkfffhffvufgtsehttdertd
 erredtnecuhfhrohhmpedftehruhcuufgrhhhnihdfuceorghruhesrghruhhsrghhnhhi
 rdhnvghtqeenucggtffrrghtthgvrhhnpeekteeuvdfgheffteeufefgfeevfefgudduge
 fhfefhgfelheevteejfedttdejudenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgr
 mhepmhgrihhlfhhrohhmpegrrhhusegrrhhushgrhhhnihdrnhgvth
X-ME-Proxy: <xmx:_ERZYJSRI_0Zaz-QahKEtZV-GQSCpIt5N-vkJLHCDNFzoV1VEWgZzg>
 <xmx:_ERZYCtgQ45xo7GcoFiMsoGXvqVN17Q1h6D4ZQurToYesv10w920XA>
 <xmx:_ERZYKdY_kixWn7BDoSQU0iezBCxeuwspGJra42jGOI_2qc001qXkA>
 <xmx:_ERZYEoMwjpesWS_JC5r55vJxwNrzbB1WYruwALcd6gCX4OCGihWIg>
Received: by mailuser.nyi.internal (Postfix, from userid 501)
 id D5D8F62C0062; Mon, 22 Mar 2021 21:31:39 -0400 (EDT)
X-Mailer: MessagingEngine.com Webmail Interface
User-Agent: Cyrus-JMAP/3.5.0-alpha0-271-g88286cf463-fm-20210318.001-g88286cf4
Mime-Version: 1.0
Message-Id: <fdfaa6c8-3090-44c9-9748-2d77f482e717@www.fastmail.com>
Date: Mon, 22 Mar 2021 21:30:40 -0400
From: "Aru Sahni" <aru@arusahni.net>
To: grub-devel@gnu.org
Subject: [PATCH] Fix user-facing typo with an incorrect use of "it's"
Content-Type: text/plain
Received-SPF: pass client-ip=66.111.4.28; envelope-from=aru@arusahni.net;
 helo=out4-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 23 Mar 2021 01:31:45 -0000

This is my first attempted contribution to Grub. Please let me know if I need to
make any revisions or updates.

This patch does the following:
 - Since the possessive form of "it" is being used, the apostrophe must be
   omitted.

Signed-off-by: Aru Sahni <aru@arusahni.net>
---
 util/grub.d/30_os-prober.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub.d/30_os-prober.in b/util/grub.d/30_os-prober.in
index 946224812..5984e92d2 100644
--- a/util/grub.d/30_os-prober.in
+++ b/util/grub.d/30_os-prober.in
@@ -36,7 +36,7 @@ if ! command -v os-prober > /dev/null || ! command -v linux-boot-prober > /dev/n
   exit 0
 fi
 
-grub_warn "$(gettext_printf "os-prober will be executed to detect other bootable partitions.\nIt's output will be used to detect bootable binaries on them and create new boot entries.")"
+grub_warn "$(gettext_printf "os-prober will be executed to detect other bootable partitions.\nIts output will be used to detect bootable binaries on them and create new boot entries.")"
 
 OSPROBED="`os-prober | tr ' ' '^' | paste -s -d ' '`"
 if [ -z "${OSPROBED}" ] ; then
-- 
2.31.0



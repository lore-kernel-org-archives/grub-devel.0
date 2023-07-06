Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qHWpk-0005Er-HD
	for mharc-grub-devel@gnu.org; Thu, 06 Jul 2023 17:48:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qHWpj-0005Ef-8p
 for grub-devel@gnu.org; Thu, 06 Jul 2023 17:48:15 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qHWpg-0007uo-3n
 for grub-devel@gnu.org; Thu, 06 Jul 2023 17:48:15 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 23660BF2B0B
 for <grub-devel@gnu.org>; Fri,  7 Jul 2023 00:48:04 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1688680084; h=from:subject:date:message-id:to:mime-version:
 content-transfer-encoding; bh=JQCrFklYE1DySmbj4ahsrhhd5tGsXG/1XW8IWRhutUY=;
 b=UMWPGd3VYi+DqoBqtzrt5hjVht35QEOFudjVXYtJAKkvOcvU1uk/Z9gBr7eF5SI42Cm387
 UNzIvBQsf/rST32jIH5tjUK4klb0qtvJISR8q4wuRvBxlspEHIXwjohxcCUd/HRSUtpKsw
 kq1ylru8WPP8tzQq46+m7LFhcP+1rTY5IVD1gU+9hGZBhzh8IKKTBuoi9UpputB+XspR+d
 o6wv8h4HqK+gET1CQ2KX/a20zBed1PkYn3q2emVMQY9JlydInbq41Cs7Bn7CZSGn9QurIh
 QpDQooF9yrRdCrosOe3uV7aVhAQ4fahUbj1FdBQKxEi7S/rjku/X/QW4xUnsTQ==
From: ValdikSS <iam@valdikss.org.ru>
To: grub-devel@gnu.org
Subject: [PATCH 0/2] disk: use maximum number of sectors for LBA
Date: Fri,  7 Jul 2023 00:39:46 +0300
Message-ID: <20230706214750.74065-1-iam@valdikss.org.ru>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=185.177.150.13; envelope-from=iam@valdikss.org.ru;
 helo=mail.valdk.tel
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 06 Jul 2023 21:48:15 -0000

GRUB2 limits number of sectors read at once in LBA mode to the
number reported in CHS disk geometry by BIOS.
This is unnecessary, as IBM/MS INT13 Extensions allows reading
up to 127 sectors in a single call.

This fixes greatly increased boot times on WYSE C10LE x86 thin
client with Phoenix bios.

See: https://lists.gnu.org/archive/html/grub-devel/2023-07/msg00001.html




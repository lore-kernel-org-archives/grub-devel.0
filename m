Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qRZy0-0003Or-Bg
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2023 11:10:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bugbot@kernel.org>) id 1qRZfy-0006jg-Om
 for grub-devel@gnu.org; Thu, 03 Aug 2023 10:51:42 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bugbot@kernel.org>) id 1qRZfx-0002Cx-54
 for grub-devel@gnu.org; Thu, 03 Aug 2023 10:51:42 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 7134661DAD;
 Thu,  3 Aug 2023 14:51:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPS id CA0ABC433C8;
 Thu,  3 Aug 2023 14:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1691074297;
 bh=ubGWZ15K6f3ea+I+K17IdZJ2UOvyXHDVAGowVP9+UsU=;
 h=From:To:In-Reply-To:References:Subject:Date:From;
 b=r1FBab/hmRP6m0XcIbjxb6mLB0lG7JS2UQfIK6WRf5EEH4s7UabdxJLUlhYZsg2of
 UbDU+V1lWnRbabC7QPgaznWhiDUefnuMn9faN/LAJA+2LwfOp93MqJZxCrwpn/pkr2
 Fk/6YquZciRArgoPFmn/U9zNink3KmcaMV86n4pBq9+i79BZykaag/HrqmPdBYAYDC
 rLvFN0BkBSh89FqZ2ZEsOIYnx3g9GWwvjC84M83ZZJz1DShn+KUcgM2uc7JwTrCa37
 jtf4W5M6ZFU3PBJsJOSTOzF7Z4gfWAzV2aH87LDyoULvjEs9Cvgi5ZHWUIg/b46wOW
 JGy7IA6ypABQQ==
Received: from aws-us-west-2-korg-oddjob-1.ci.codeaurora.org
 (localhost.localdomain [127.0.0.1])
 by aws-us-west-2-korg-oddjob-1.ci.codeaurora.org (Postfix) with ESMTP id
 B07C4C3274D; Thu,  3 Aug 2023 14:51:37 +0000 (UTC)
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
From: "Kernel.org Bugbot" <bugbot@kernel.org>
To: grub-devel@gnu.org, development@efficientek.com, helpdesk@kernel.org
Message-ID: <20230803-b217759-0785b111e2bd@bugzilla.kernel.org>
In-Reply-To: <20230802215929.5d911c10@crass-HP-ZBook-15-G2>
References: <20230802215929.5d911c10@crass-HP-ZBook-15-G2>
Subject: Re: Adding grub-devel@gnu.org to lore.kernel.org
X-Bugzilla-Product: kernel.org
X-Bugzilla-Component: Helpdesk
X-Mailer: peebz 0.1
Date: Thu,  3 Aug 2023 14:51:37 +0000 (UTC)
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=bugbot@kernel.org; helo=dfw.source.kernel.org
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 PDS_FROM_NAME_TO_DOMAIN=1.999, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Aug 2023 11:10:19 -0400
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
X-List-Received-Date: Thu, 03 Aug 2023 14:51:43 -0000

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=217759

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (peebz 0.1)



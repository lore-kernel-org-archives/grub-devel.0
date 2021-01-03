Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kw4jV-0005X9-0I
	for mharc-grub-devel@gnu.org; Sun, 03 Jan 2021 09:51:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50688)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gyc@apvc.uk>) id 1kw4jU-0005X3-Ab
 for grub-devel@gnu.org; Sun, 03 Jan 2021 09:51:48 -0500
Received: from relay12.mail.gandi.net ([217.70.178.232]:44619)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gyc@apvc.uk>) id 1kw4jP-0004AJ-8R
 for grub-devel@gnu.org; Sun, 03 Jan 2021 09:51:48 -0500
Received: from yc-eb820g3 (unknown [223.101.228.230])
 (Authenticated sender: gyc@apvc.uk)
 by relay12.mail.gandi.net (Postfix) with ESMTPSA id 9B164200004
 for <grub-devel@gnu.org>; Sun,  3 Jan 2021 14:51:35 +0000 (UTC)
Date: Sun, 3 Jan 2021 22:51:26 +0800
From: gyc@apvc.uk
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Fix missing root pool in 10_linux: successfully built
 GRUB with both patches on Arch Linux
Message-ID: <X/HZ7uP1W5scYnXX@yc-eb820g3>
References: <X/Fu38XSZgFSUYNj@yc-eb820g3>
 <X/HYdPcvoniexvfw@yc-eb820g3>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <X/HYdPcvoniexvfw@yc-eb820g3>
Received-SPF: pass client-ip=217.70.178.232; envelope-from=gyc@apvc.uk;
 helo=relay12.mail.gandi.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 03 Jan 2021 14:51:48 -0000

Forgot to say, I've successfully built GRUB with both patches
applied on Arch Linux on commit
635ef55ed1252f92fe3bf70caefd185dcc507c43.


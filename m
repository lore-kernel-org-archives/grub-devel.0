Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l88AJ-0007hZ-6z
	for mharc-grub-devel@gnu.org; Fri, 05 Feb 2021 15:57:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37674)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrea.monaco@autistici.org>)
 id 1l88AH-0007g9-HT
 for grub-devel@gnu.org; Fri, 05 Feb 2021 15:57:17 -0500
Received: from confino.investici.org ([212.103.72.250]:53497)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrea.monaco@autistici.org>)
 id 1l88AE-00069x-Kw
 for grub-devel@gnu.org; Fri, 05 Feb 2021 15:57:17 -0500
Received: from mx1.investici.org (unknown [127.0.0.1])
 by confino.investici.org (Postfix) with ESMTP id 4DXSQm2Crpz13Hl
 for <grub-devel@gnu.org>; Fri,  5 Feb 2021 20:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=autistici.org;
 s=stigmate; t=1612558624;
 bh=T/CVuKYahglF5MBQyyt6/7oKm7DU3vSqbihFQBHglrI=;
 h=From:To:Subject:Date:From;
 b=rH3WnXtVuh8fmjQLaGPIB6BShzGwFGkiV8x648NWdezLD9nO76tRR9Z3L21+G+pb7
 1utDat/EC3iSMZPqWc4NriN6PveugAPOeTzGGUR59MsLTQBjOsDWEmOGQNQShSQEeW
 5DZplS2zVvWzQlWgjUmu+j7BtYmCVmtnAJN7yODg=
Received: from [212.103.72.250] (mx1.investici.org [212.103.72.250])
 (Authenticated sender: andrea.monaco@autistici.org) by localhost (Postfix)
 with ESMTPSA id 4DXSQm1P4zz13Gj
 for <grub-devel@gnu.org>; Fri,  5 Feb 2021 20:57:04 +0000 (UTC)
From: "Andrea G. Monaco" <andrea.monaco@autistici.org>
To: grub-devel@gnu.org
Subject: Can't boot GNU Mach with efi
Date: Fri, 05 Feb 2021 21:57:03 +0100
Message-ID: <87eehuz10g.fsf@autistici.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=212.103.72.250;
 envelope-from=andrea.monaco@autistici.org; helo=confino.investici.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Fri, 05 Feb 2021 20:57:17 -0000


Hello,


I'm trying to boot GNU Mach with efi, but it just says "Warning: no
console will be available to os". What's the problem? Maybe that I'm
booting a 32 bit image from a 64 bit grub in efi? Or that Mach expects
to start in text mode and grub can't do that in efi?


Warmly,

-- 
Andrea G. Monaco
Hacker, mathematician, lgbt+ activist
"Hope will never be silent!", H. Milk


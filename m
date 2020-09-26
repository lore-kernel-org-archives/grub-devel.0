Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kM5Ja-0003F8-Tr
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2020 04:12:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34248)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@monkeyircd.org>)
 id 1kM5JY-0003En-FH
 for grub-devel@gnu.org; Sat, 26 Sep 2020 04:12:16 -0400
Received: from shcp25.hosting.zen.net.uk ([82.71.204.30]:48606)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@monkeyircd.org>)
 id 1kM5JV-00024S-AA
 for grub-devel@gnu.org; Sat, 26 Sep 2020 04:12:15 -0400
Received: from [82.69.123.44] (port=37588 helo=zoidberg.local.monkeyircd.org)
 by shcp25.hosting.zen.net.uk with esmtpsa (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.93)
 (envelope-from <chris@monkeyircd.org>) id 1kM5JB-001vzL-E4
 for grub-devel@gnu.org; Sat, 26 Sep 2020 08:11:53 +0000
Message-ID: <949fa652f3ae973a46c7c5b927deeeb295788bfc.camel@monkeyircd.org>
Subject: Submit patch/changes for Multiboot Documentation
From: Chris Plant <chris@monkeyircd.org>
Reply-To: chris@monkeyircd.org
To: grub-devel@gnu.org
Date: Sat, 26 Sep 2020 09:11:53 +0100
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.36.4-2 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-OutGoing-Spam-Status: No, score=-1.0
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - shcp25.hosting.zen.net.uk
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - monkeyircd.org
X-Get-Message-Sender-Via: shcp25.hosting.zen.net.uk: authenticated_id:
 chris@monkeyircd.org
X-Authenticated-Sender: shcp25.hosting.zen.net.uk: chris@monkeyircd.org
Received-SPF: pass client-ip=82.71.204.30; envelope-from=chris@monkeyircd.org;
 helo=shcp25.hosting.zen.net.uk
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/26 04:11:54
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 26 Sep 2020 08:12:16 -0000

Hello,

Might be a stupid question, but how do I submit/propose changes to the
multiboot specification itself? 

Should I just update the texinfo source from the website and attach
that to my patch?

Thanks,

Chris



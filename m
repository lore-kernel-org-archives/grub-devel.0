Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oQVP7-0005yO-N2
	for mharc-grub-devel@gnu.org; Tue, 23 Aug 2022 11:01:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48268)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1oQVP3-0005yD-AY
 for grub-devel@gnu.org; Tue, 23 Aug 2022 11:01:17 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:59407 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1oQVP1-0004uY-6V
 for grub-devel@gnu.org; Tue, 23 Aug 2022 11:01:17 -0400
Received: from [141.14.220.45] (g45.guest.molgen.mpg.de [141.14.220.45])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 1BB7D61EA192D
 for <grub-devel@gnu.org>; Tue, 23 Aug 2022 17:01:09 +0200 (CEST)
Message-ID: <d363d122-f176-cadf-12b2-95307fbfdeb2@molgen.mpg.de>
Date: Tue, 23 Aug 2022 17:01:08 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.1.2
Content-Language: en-US
To: grub-devel@gnu.org
From: Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Lagging cursor in GRUB menu with HiDPI display
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 23 Aug 2022 15:01:17 -0000

Dear GRUB folks,


Trying to navigate the GRUB menu on a HiDPI display (GOP driver), in 
this case a Dell XPS 13 9370, the cursor response is quite lagging. 
Especially in the edit mode (c) moving around a line is quite slow. Each 
step takes, I’d say, half a second.

Using a font with a bigger size, it’s still reproducible.

Is that a known problems, and do you know of workarounds?


Kind regards,

Paul


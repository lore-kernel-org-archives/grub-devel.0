Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pkxsB-0000QB-17
	for mharc-grub-devel@gnu.org; Fri, 07 Apr 2023 22:00:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <grub-devel@sanxion.net>)
 id 1pkxs9-0000Py-HS
 for grub-devel@gnu.org; Fri, 07 Apr 2023 22:00:09 -0400
Received: from aura.sanxion.net ([203.57.114.105])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <grub-devel@sanxion.net>)
 id 1pkxs6-0007g3-NO
 for grub-devel@gnu.org; Fri, 07 Apr 2023 22:00:09 -0400
Received: from webmail.sanxion.net (unknown [192.168.64.200])
 by aura.sanxion.net (Postfix) with ESMTP id 0CBCFE0DB2
 for <grub-devel@gnu.org>; Sat,  8 Apr 2023 11:59:57 +1000 (AEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sanxion.net;
 s=snxdkim; t=1680919198;
 bh=Ye8FaO5zn4VZU/HyDLJAuWQm8m2x3+J+7zTjIBifYrw=;
 h=Date:From:To:Subject;
 b=fmv5oT3hSXtZtvKkzQDbc+Y2bn98KNxQrWIqNQriZUwuOmsgOlhUsCYpGi+rJUGhJ
 OMur1YElxXdxVrWP1HevV5ohKqw+uivBUfS0UFESuM5FXusDerIpzK23aXDC4wdFTa
 0rT2G8jtRGjxEbSBYT3s+C4Kn8xOhetw+ImLFlDoMzvIjI5Qq5OI99FSMkE1d3j/QJ
 oOnlHWfPWsd9G4T3fPXegYvcXahQrIL8IXP6IThXttd5W2eE92oabhnkNo1Z0ez1Q/
 H76pPdU56nQbVtsnyCv8ba8kKQWHcDf/SoyOhvaFoE200CBqE6Nio6Q+z0Rla12o1U
 xslZBfS16sjTQ==
MIME-Version: 1.0
Date: Sat, 08 Apr 2023 11:59:57 +1000
From: Simon Perry <grub-devel@sanxion.net>
To: grub-devel@gnu.org
Subject: LUKS multiple passphrase retries
Message-ID: <d47d734124d15602817691bfbb5e01f4@sanxion.net>
X-Sender: grub-devel@sanxion.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=203.57.114.105;
 envelope-from=grub-devel@sanxion.net; helo=aura.sanxion.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 08 Apr 2023 02:00:09 -0000

Hi there,

I've recently moved to using a LUKS2 encrypted boot and it's working 
great, however one of the frustrating things is that you get dropped to 
grub rescue after a single failed passphrase attempt.

I see there was a patch proposed back in 2019, but it didn't seem to 
progress any further (and the guy's git repo has since disappeared).

https://lists.gnu.org/archive/html/grub-devel/2019-08/msg00015.html

Anyway, I was wondering if any future consideration would be given to 
adding a feature allowing multiple retries when entering a passphrase?

Appreciate your time.

Cheers.

-- 
Simon Perry (aka Pezz)


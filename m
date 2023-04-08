Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pl5AD-0001VP-Nj
	for mharc-grub-devel@gnu.org; Sat, 08 Apr 2023 05:47:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <grub-devel@sanxion.net>)
 id 1pl5A8-0001Uc-JM
 for grub-devel@gnu.org; Sat, 08 Apr 2023 05:47:15 -0400
Received: from aura.sanxion.net ([2404:9400:3:0:1:fad6:0:6581])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <grub-devel@sanxion.net>)
 id 1pl5A5-0002Gv-Cs
 for grub-devel@gnu.org; Sat, 08 Apr 2023 05:47:12 -0400
Received: from webmail.sanxion.net (unknown [192.168.64.200])
 by aura.sanxion.net (Postfix) with ESMTP id 908C5E0DB2
 for <grub-devel@gnu.org>; Sat,  8 Apr 2023 19:47:00 +1000 (AEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sanxion.net;
 s=snxdkim; t=1680947220;
 bh=b0lp8+OpT7zS1sauFE2cLGF+zMtR9nokYfgmUzGLvno=;
 h=Date:From:To:Subject:In-Reply-To:References;
 b=bcuoktWeTVxaBc94I2jz7gweDlJ+Noyt57tZFGs1nv1aiISQec7+XFnt/UEumc7Fl
 H6SVcZ+0QjBr/0BJjTNB8Ys8DH+CpG3e0o+Cyx63+f6TODxn7sFO7Nbxb4Q/wmpAfA
 f71BswGZqHZnh1yyHbHs2534xU9S0qXi8BAhoBj7aopIke+WhzLCJsBWXxvRgws3Gt
 oGFc8hNy3VgojNJmuU+Zk8w9XQkgYIDQAbosbBR7LNrLgiS2PFBM2xxm9LnQiHQuK9
 wR0G9a7u78XLsmEfkW6JPGplHIn2EI+66m6++xf50rUtnXazqJfMPrFbk4njNPzc6G
 sP4edGwe6l0Hg==
MIME-Version: 1.0
Date: Sat, 08 Apr 2023 19:47:00 +1000
From: Simon Perry <grub-devel@sanxion.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: LUKS multiple passphrase retries
In-Reply-To: <5c92f320-d4c9-13dd-b123-dd05e7a2509f@fu-berlin.de>
References: <d47d734124d15602817691bfbb5e01f4@sanxion.net>
 <5c92f320-d4c9-13dd-b123-dd05e7a2509f@fu-berlin.de>
Message-ID: <5f23ce4863d569687c4f83fca2933bbb@sanxion.net>
X-Sender: grub-devel@sanxion.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2404:9400:3:0:1:fad6:0:6581;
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
X-List-Received-Date: Sat, 08 Apr 2023 09:47:16 -0000

On 2023-04-08 07:21 PM, Maximilian Stendler wrote:

> Hi,
> 
> I've recently built a custom config as a workaround for this, and 
> embedded it into a custom grub image using grub-mkimage:
> https://github.com/stendler/grub-fde

Oh wow, this is great and will give me plenty to experiment with!

I reckon I might just adapt your try_mount function.

Thank you!

---
Simon Perry (aka Pezz)



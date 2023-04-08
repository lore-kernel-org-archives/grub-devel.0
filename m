Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pl4lG-00051h-54
	for mharc-grub-devel@gnu.org; Sat, 08 Apr 2023 05:21:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stendlershk@zedat.fu-berlin.de>)
 id 1pl4lD-00051W-ST
 for grub-devel@gnu.org; Sat, 08 Apr 2023 05:21:27 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stendlershk@zedat.fu-berlin.de>)
 id 1pl4lB-0004B8-G7
 for grub-devel@gnu.org; Sat, 08 Apr 2023 05:21:27 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <stendlershk@zedat.fu-berlin.de>)
 id 1pl4ko-000Du6-Nh; Sat, 08 Apr 2023 11:21:02 +0200
Received: from p5785d732.dip0.t-ipconnect.de ([87.133.215.50]
 helo=[192.168.2.186]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (envelope-from <m.stendler@fu-berlin.de>)
 id 1pl4ko-003X2Y-Gl; Sat, 08 Apr 2023 11:21:02 +0200
Message-ID: <5c92f320-d4c9-13dd-b123-dd05e7a2509f@fu-berlin.de>
Date: Sat, 8 Apr 2023 11:21:01 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.9.1
Subject: Re: LUKS multiple passphrase retries
Content-Language: en-GB
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Simon Perry <grub-devel@sanxion.net>
References: <d47d734124d15602817691bfbb5e01f4@sanxion.net>
From: Maximilian Stendler <m.stendler@fu-berlin.de>
In-Reply-To: <d47d734124d15602817691bfbb5e01f4@sanxion.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Original-Sender: m.stendler@fu-berlin.de
X-Originating-IP: 87.133.215.50
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=stendlershk@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -61
X-Spam_score: -6.2
X-Spam_bar: ------
X-Spam_report: (-6.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-2.03,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 08 Apr 2023 09:21:28 -0000

Hi,

I've recently built a custom config as a workaround for this, and 
embedded it into a custom grub image using grub-mkimage:
https://github.com/stendler/grub-fde

This repo should already be as generic as possible, but you might want 
to double-check that all your needed modules are loaded (e.g. 
filesystems, luks2, hash functions) and try out the test with qemu 
before actually installing and rebooting the file.

Also: friendly reminder to backup any working efi files within the esp 
before experimenting, to spare you the hassle of recovery, if something 
goes wrong.

Kind regards

On 08.04.23 03:59, Simon Perry via Grub-devel wrote:
> Hi there,
> 
> I've recently moved to using a LUKS2 encrypted boot and it's working 
> great, however one of the frustrating things is that you get dropped to 
> grub rescue after a single failed passphrase attempt.
> 
> I see there was a patch proposed back in 2019, but it didn't seem to 
> progress any further (and the guy's git repo has since disappeared).
> 
> https://lists.gnu.org/archive/html/grub-devel/2019-08/msg00015.html
> 
> Anyway, I was wondering if any future consideration would be given to 
> adding a feature allowing multiple retries when entering a passphrase?
> 
> Appreciate your time.
> 
> Cheers.
>


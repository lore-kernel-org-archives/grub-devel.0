Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n8IDY-0000gU-8K
	for mharc-grub-devel@gnu.org; Fri, 14 Jan 2022 03:45:52 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41962)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1n8IDN-0000c5-Ow
 for grub-devel@gnu.org; Fri, 14 Jan 2022 03:45:48 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:47875)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1n8IDJ-0007Rc-UU
 for grub-devel@gnu.org; Fri, 14 Jan 2022 03:45:39 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1n8ICy-0026m3-JG; Fri, 14 Jan 2022 09:45:16 +0100
Received: from p57bd9aec.dip0.t-ipconnect.de ([87.189.154.236]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1n8ICy-000CeL-Ch; Fri, 14 Jan 2022 09:45:16 +0100
Message-ID: <4b8b0ee1-d953-ce0a-b60a-848f375b5298@physik.fu-berlin.de>
Date: Fri, 14 Jan 2022 09:45:15 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.4.1
Subject: Re: Powerpc grub_func_test never exits
Content-Language: en-US
To: development@efficientek.com, grub-devel@gnu.org,
 Daniel Axtens <dja@axtens.net>
Cc: Daniel Kiper <dkiper@net-space.pl>
References: <20220107183404.6f44d9ba@crass-HP-ZBook-15-G2>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
In-Reply-To: <20220107183404.6f44d9ba@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.154.236
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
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
X-List-Received-Date: Fri, 14 Jan 2022 08:45:48 -0000

Hi Glenn!

On 1/8/22 01:34, Glenn Washburn wrote:
> I've attached an iso that will reproduce this issue in Debian's QEMU
> 5.2 and 6.1. The QEMU command to run is (not all options may be needed):
> 
> $ qemu-system-ppc -M mac99,via=pmu -m 2048M -nographic -monitor
>     file:/dev/null -fw_cfg name=etc/sercon-port,string=0 -serial null
>     -serial file:/dev/stdout -hda grub.iso -boot c
> 
> This issue is not present in other QEMU tests, which could indicate a
> GRUB issue. But if so, it doesn't seem to present itself on any other
> target that I've been testing. I suspect there's a bug in GRUB that is
> PPC specific that corrupts firmware memory such that halt doesn't
> happen.
> 
> I'm curious how this would behave on real hardware, does it still hang?
> 
> Getting this resolved will allow my testing to properly see this as a
> test failure and not a non-test error.

I have burnt the ISO to a CD-R now and booted my iBook G4 with it.

It boots but gets stuck at "Welcome to GRUB!". I can hear CD-ROM access noises
from time to time but no changes on the screen so far. I'll let it running
for some time.

Let me know if you want me to try anything else.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913



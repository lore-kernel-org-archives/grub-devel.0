Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oQkdx-00025Y-Ny
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2022 03:17:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48054)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oQkdn-00024G-5B
 for grub-devel@gnu.org; Wed, 24 Aug 2022 03:17:40 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:33063)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oQkdg-00047G-2t
 for grub-devel@gnu.org; Wed, 24 Aug 2022 03:17:25 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oQkde-0027zf-7k; Wed, 24 Aug 2022 09:17:22 +0200
Received: from p57bd967e.dip0.t-ipconnect.de ([87.189.150.126]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1oQkde-004Ark-2H; Wed, 24 Aug 2022 09:17:22 +0200
Message-ID: <30dd8b86-ed91-7732-1d5a-30b3e2b72fd5@physik.fu-berlin.de>
Date: Wed, 24 Aug 2022 09:17:21 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.1.2
Subject: Re: [PATCH] Remove HFS support
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20220819135755.vpfkmfyvysmdbzov@tomti.i.net-space.pl>
 <0F68F479-0EC8-4BF8-B21D-81B5FC725226@physik.fu-berlin.de>
 <20220819180916.GG2668594@tack.einval.com>
 <a601f459-311a-28ba-95cb-3473ca4a6312@physik.fu-berlin.de>
 <CADWks+ZFLj5vvOAZun42eK9wV7Ab++daPnFwDVpbiLh6NdSumg@mail.gmail.com>
 <CAEaD8JOeerA3SB1B5tLEJyy4A4yngFQadAJoKUYxZP2XVgm4rA@mail.gmail.com>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
In-Reply-To: <CAEaD8JOeerA3SB1B5tLEJyy4A4yngFQadAJoKUYxZP2XVgm4rA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.150.126
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Wed, 24 Aug 2022 07:17:40 -0000

Hi Vladimir!

On 8/19/22 21:45, Vladimir 'phcoder' Serbinenko wrote:
> This kind of consideration was taken into account when designing security system and
> even when GRUB2 itself was designed. The solution is modules whitelist. There are many
> modules that can be dropped from signed build not just filesystems but also commands
> or loaders. There is no need to cut old systems from new grub if existing infrastructure
> can handle it.

Thank you! I don't understand why maintainers concerned with security can't just do that.

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913



Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oQkhz-0003Zt-MR
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2022 03:21:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60844)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oQkht-0003X5-LM
 for grub-devel@gnu.org; Wed, 24 Aug 2022 03:21:50 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:49503)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oQkhq-0004wY-37
 for grub-devel@gnu.org; Wed, 24 Aug 2022 03:21:44 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oQkhn-0029Eg-Rt; Wed, 24 Aug 2022 09:21:39 +0200
Received: from p57bd967e.dip0.t-ipconnect.de ([87.189.150.126]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1oQkhn-004BaV-Lm; Wed, 24 Aug 2022 09:21:39 +0200
Message-ID: <181a0e9e-cf1c-a11f-e30f-2b14093462ad@physik.fu-berlin.de>
Date: Wed, 24 Aug 2022 09:21:39 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.1.2
Subject: Re: [PATCH] Remove HFS support
Content-Language: en-US
To: Daniel Axtens <dja@axtens.net>
References: <20220819135755.vpfkmfyvysmdbzov@tomti.i.net-space.pl>
 <0F68F479-0EC8-4BF8-B21D-81B5FC725226@physik.fu-berlin.de>
 <871qtbowcj.fsf@dja-thinkpad.axtens.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
In-Reply-To: <871qtbowcj.fsf@dja-thinkpad.axtens.net>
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
X-List-Received-Date: Wed, 24 Aug 2022 07:21:50 -0000

On 8/20/22 15:53, Daniel Axtens wrote:
> Really, plain HFS, not HFS+? Wowsers!

Yes, we're currently using HFS.

> Just to be clear, by PowerMacs you mean Macs with PowerPC chips, so
> machines last produced around 2006?

Yes.

> Have you checked that you can't boot them with HFS+? Because HFS+
> came in 1998, which was (AFAICT) pretty early on in the G3 lifecycle. So
> I'd be really surprised if the firmware didn't support booting from
> HFS+. I'd be very keen to hear.

I have not tested that due to lack of time. The problem is that some early
firmware versions might have issues with HFS+ that we haven't verified
yet.

> Anyway, if I've understood correctly, the _most recent_ PowerMacs date
> from around 16 years ago, and potentially the machines broken by this
> would be even older. I still think that's in the domain of
> retrocomputing and I don't understand the use case for running modern
> software on something where the performance per watt is worse than a
> recent raspberry pi.

What's wrong with retrocomputing? Debian's popcon currently reports more
machines running the 32-bit big-endian Debian port than the 64-bit little
endian port, see [1].

I understand the need to sometimes get rid of old code, but since the HFS
module can be blacklisted as Vladimir explains, I don't really understand
the reasoning in this particular case.

FWIW, Gentoo also still uses HFS for booting PowerMacs [2].

Adrian

> [1] https://popcon.debian.org/
> [2] https://wiki.gentoo.org/wiki/GRUB_on_Open_Firmware_(PowerPC)

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913



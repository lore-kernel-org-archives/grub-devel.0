Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oT4vn-0007pL-Bs
	for mharc-grub-devel@gnu.org; Tue, 30 Aug 2022 13:21:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47962)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oT4vl-0007k0-Da
 for grub-devel@gnu.org; Tue, 30 Aug 2022 13:21:41 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:46539)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oT4vh-00068t-V6
 for grub-devel@gnu.org; Tue, 30 Aug 2022 13:21:39 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1oT4vK-0047ZG-Nc; Tue, 30 Aug 2022 19:21:14 +0200
Received: from p57bd967e.dip0.t-ipconnect.de ([87.189.150.126]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1oT4vK-003rM3-HM; Tue, 30 Aug 2022 19:21:14 +0200
Message-ID: <6ff3b636-a06b-58ec-511f-d8c5c1ae675d@physik.fu-berlin.de>
Date: Tue, 30 Aug 2022 19:21:14 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: [PATCH] Remove HFS support
Content-Language: en-US
To: Robbie Harwood <rharwood@redhat.com>, Daniel Axtens <dja@axtens.net>
References: <20220819135755.vpfkmfyvysmdbzov@tomti.i.net-space.pl>
 <0F68F479-0EC8-4BF8-B21D-81B5FC725226@physik.fu-berlin.de>
 <871qtbowcj.fsf@dja-thinkpad.axtens.net>
 <181a0e9e-cf1c-a11f-e30f-2b14093462ad@physik.fu-berlin.de>
 <871qt3uo53.fsf@dja-thinkpad.axtens.net> <jlg4jxtd6wc.fsf@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
In-Reply-To: <jlg4jxtd6wc.fsf@redhat.com>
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
X-List-Received-Date: Tue, 30 Aug 2022 17:21:41 -0000

On 8/30/22 18:37, Robbie Harwood wrote:
> As the person currently responsible for the Red Hat tree: I am also not
> happy about this state of affairs.

I don't want to sound rude, but GRUB isn't a RedHat-only project, it's a
community project. So, while I understand RH's point of view, I would also
like to ask you to see other people's perspectives.

> If a use case is to be supported, someone needs to actually do the leg
> work to support it.  Bug reports are all well and good, but if no one's
> actually able to fix them, they're just making a pile that's in the way.

Vladimir has asked multiple times for bug reports on the issues and he said,
he would fix them. I also offered that we do a crowd-funding campaign to
fund the development. I would be happy to throw in some money as well.

So, if we could get some report on what needs to be addressed, that would
be great.

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913



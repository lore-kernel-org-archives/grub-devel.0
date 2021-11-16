Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mn1e8-0007BE-1y
	for mharc-grub-devel@gnu.org; Tue, 16 Nov 2021 11:49:24 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58722)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mn1e7-0007B5-2j
 for grub-devel@gnu.org; Tue, 16 Nov 2021 11:49:23 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:57877)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mn1e3-0007uo-JQ
 for grub-devel@gnu.org; Tue, 16 Nov 2021 11:49:22 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mn1di-0040to-OE; Tue, 16 Nov 2021 17:48:58 +0100
Received: from x4dbf85c1.dyn.telefonica.de ([77.191.133.193]
 helo=[192.168.1.7]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1mn1di-0003HS-Hc; Tue, 16 Nov 2021 17:48:58 +0100
Message-ID: <9bb4780b-4d69-8db5-4b8d-70cfe886c9ca@physik.fu-berlin.de>
Date: Tue, 16 Nov 2021 17:48:58 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.3.0
Subject: Re: [PATCH 1/2] powerpc-ieee1275: load grub at 8MB, not 2MB
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Robbie Harwood <rharwood@redhat.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20211116034205.463101-1-dja@axtens.net>
 <20211116034205.463101-2-dja@axtens.net>
 <CAEaD8JPpwPZXU=S+b43_FVpFcWv5Rk-4bg0OZXe8Jc5EgY1nDg@mail.gmail.com>
 <jlg4k8chx9u.fsf@redhat.com>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
In-Reply-To: <jlg4k8chx9u.fsf@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 77.191.133.193
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -55
X-Spam_score: -5.6
X-Spam_bar: -----
X-Spam_report: (-5.6 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-1.446,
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
X-List-Received-Date: Tue, 16 Nov 2021 16:49:23 -0000

Hello!

On 11/16/21 17:37, Robbie Harwood wrote:
> Per Daniel's message:
> 
>     The tests with powerpc32 using the OpenBIOS OF implementation seem
>     to still work. I have no 32-bit Apple hardware to test on.
> 
> But generally, I don't think this is a reasonable requirement.

I do.

> Not only are powerpc macs very old at this point (discontinued 2006 - 15
> years ago), but there also aren't really distros that supports them
> (Debian dropped them in 8, Fedora around 12, Suse in it looks like 7).
> Sure, Gentoo might work - but these are by no means fast machines.

Debian supports 32-bit PowerPC in Debian Ports. I'm regularly creating updated
images:

> https://cdimage.debian.org/cdimage/ports/snapshots/

We even support Debian on m68k :-).

> To be constructive: I submit that if users/developers want to test on
> these machines that they have and use, we should incorporate their
> feedback where reasonable.  But let's not hold back patches over
> hypothetical concerns for a dead architecture. [1]

I can test them later this week.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913



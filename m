Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mp5fk-0005zb-Rk
	for mharc-grub-devel@gnu.org; Mon, 22 Nov 2021 04:31:36 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35912)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mp5fi-0005xm-HL
 for grub-devel@gnu.org; Mon, 22 Nov 2021 04:31:34 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:59577)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mp5fd-0006Ae-Gs
 for grub-devel@gnu.org; Mon, 22 Nov 2021 04:31:34 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1mp5fI-001Ff2-S6; Mon, 22 Nov 2021 10:31:08 +0100
Received: from p57bd9b76.dip0.t-ipconnect.de ([87.189.155.118]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1mp5fI-0049eu-Lo; Mon, 22 Nov 2021 10:31:08 +0100
Message-ID: <3733bff5-ff4c-cf0c-3f29-47ff6f818c4a@physik.fu-berlin.de>
Date: Mon, 22 Nov 2021 10:31:08 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.3.0
Subject: Re: [PATCH 1/2] powerpc-ieee1275: load grub at 8MB, not 2MB
Content-Language: en-US
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20211116034205.463101-1-dja@axtens.net>
 <20211116034205.463101-2-dja@axtens.net>
 <CAEaD8JPpwPZXU=S+b43_FVpFcWv5Rk-4bg0OZXe8Jc5EgY1nDg@mail.gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
In-Reply-To: <CAEaD8JPpwPZXU=S+b43_FVpFcWv5Rk-4bg0OZXe8Jc5EgY1nDg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.155.118
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.097,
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
X-List-Received-Date: Mon, 22 Nov 2021 09:31:34 -0000

Hi!

On 11/16/21 16:31, Vladimir 'phcoder' Serbinenko wrote:
> Was it tested on powerpc-based Macs? They're still useful for
> debugging and developpement despite their age

Fired up my iBook G4 now and updating everything the latest package versions
in Debian unstable. Will test the patch after that.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913



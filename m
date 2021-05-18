Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lj0rq-0000a1-4P
	for mharc-grub-devel@gnu.org; Tue, 18 May 2021 10:38:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51936)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lj0rj-0000Vm-KJ
 for grub-devel@gnu.org; Tue, 18 May 2021 10:38:36 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:54171)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lj0rg-0007bs-B2; Tue, 18 May 2021 10:38:34 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lj0rd-001U4A-Am; Tue, 18 May 2021 16:38:29 +0200
Received: from p5b13a0fe.dip0.t-ipconnect.de ([91.19.160.254]
 helo=[192.168.178.139]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1lj0rd-001uKR-4G; Tue, 18 May 2021 16:38:29 +0200
Subject: Re: [PATCH v2] grub-core: Build fixes for i386
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: "Jan (janneke) Nieuwenhuizen" <janneke@gnu.org>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20210518104733.23391-1-janneke@gnu.org>
 <0192eab1-1035-694b-0656-8d59b4352dd5@physik.fu-berlin.de>
 <20210518142637.oddkxfvmjkmlqrmq@tomti.i.net-space.pl>
 <8546fc24-960b-4f66-370e-004c49692093@physik.fu-berlin.de>
Message-ID: <b1cceaf8-295c-c4a0-d9c9-52cc0a9f99fb@physik.fu-berlin.de>
Date: Tue, 18 May 2021 16:38:28 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.10.1
MIME-Version: 1.0
In-Reply-To: <8546fc24-960b-4f66-370e-004c49692093@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.160.254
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
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 18 May 2021 14:38:36 -0000

On 5/18/21 4:35 PM, John Paul Adrian Glaubitz wrote:
> So I'm not sure what kind of host system we are talking about here? This looks
> more like a configuration issue of the distribution in question which deliberately
> builds its 32-bit toolchain without 64-bit support.

Hmm, I just noticed that the existing code already does use these crude hacks to be
able to build 64-bit code with a 32-bit assembler:

> http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/lib/i386/relocator64.S#n57

But still, I find that very odd that the host system's toolchain isn't just built with
64-bit support enabled but maybe I'm missing something obvious.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pzYHs-0008Pu-4Y
	for mharc-grub-devel@gnu.org; Thu, 18 May 2023 03:43:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pzYHp-0008Pe-Kt
 for grub-devel@gnu.org; Thu, 18 May 2023 03:42:57 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pzYHn-0002zz-PA
 for grub-devel@gnu.org; Thu, 18 May 2023 03:42:57 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pzYHR-003vX0-FY; Thu, 18 May 2023 09:42:33 +0200
Received: from p57bd9704.dip0.t-ipconnect.de ([87.189.151.4]
 helo=suse-laptop.fritz.box) by inpost2.zedat.fu-berlin.de (Exim 4.95)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1pzYHR-002mfE-8Q; Thu, 18 May 2023 09:42:33 +0200
Message-ID: <087b9e068ae92d95d37953777de8aa043a53aaf4.camel@physik.fu-berlin.de>
Subject: GRUB support for Loongson MIPS64 boards
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Xiaotian Wu <wuxiaotian@loongson.cn>, WANG Xuerui <git@xen0n.name>,
 Heiher <r@hev.cc>
Date: Thu, 18 May 2023 09:42:32 +0200
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.48.1 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.151.4
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 18 May 2023 07:42:57 -0000

Hello!

Now that Loongson support has been merged upstream in GRUB, I was wondering
whether there is a chance that the patches to support the Loongson MIPS64
hardware could be upstreamed as well?

Loongson has a repository with the patches on Github [1], a rebased version
from 2021 can be found here [2].

Currently, all users of Loongson MIPS64 hardware will have to use a patched
version of GRUB to be able to boot their boards.

Thanks,
Adrian

> [1] https://github.com/loongson-community/grub
> [2] https://github.com/AOSC-Dev/grub-loongson3

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


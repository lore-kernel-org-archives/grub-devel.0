Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lNdAi-0001d5-Uh
	for mharc-grub-devel@gnu.org; Sat, 20 Mar 2021 11:05:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43722)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lNdAd-0001bY-Ho
 for grub-devel@gnu.org; Sat, 20 Mar 2021 11:05:45 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:58145)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lNdAb-0004Pv-3z
 for grub-devel@gnu.org; Sat, 20 Mar 2021 11:05:43 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lNdA6-000na0-4g; Sat, 20 Mar 2021 16:05:10 +0100
Received: from p5b13afd4.dip0.t-ipconnect.de ([91.19.175.212]
 helo=[192.168.178.139]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1lNdA5-003o8R-QX; Sat, 20 Mar 2021 16:05:10 +0100
Subject: Re: [SECURITY PATCH 108/117] util/mkimage: Refactor section setup to
 use a helper
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Peter Jones <pjones@redhat.com>, debian-ia64 <debian-ia64@lists.debian.org>,
 Sergei Trofimovich <slyfox@gentoo.org>, Jessica Clarke <jrtc27@debian.org>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <20210302180204.23887-108-daniel.kiper@oracle.com>
 <ebc578e5-a679-db58-9e83-8a2da28918f8@physik.fu-berlin.de>
Message-ID: <c6281ee5-87c1-084d-aff7-6524aa1a33e7@physik.fu-berlin.de>
Date: Sat, 20 Mar 2021 16:05:08 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.1
MIME-Version: 1.0
In-Reply-To: <ebc578e5-a679-db58-9e83-8a2da28918f8@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.175.212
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
X-List-Received-Date: Sat, 20 Mar 2021 15:05:45 -0000

Hello!

On 3/18/21 9:38 AM, John Paul Adrian Glaubitz wrote:
> This change broke GRUB on ia64 for me. It now fails to perform any basic commands:
> 
> Loading.: grub                                                              
> Starting: grub                                                              
> Welcome to GRUB!                                                                                                                                                                                                                                         
> error: unknown filesystem.
> Entering rescue mode...
> grub rescue> insmod ext2
> error: unknown filesystem.
> grub rescue> help
> Unknown command `help'.
> grub rescue> ?
> Unknown command `?'.
> grub rescue> linux
> Unknown command `linux'.
> grub rescue>

The problem seems that the module loader tries to load the modules from the address
mentioned in the PE header which has changed before this patch was introduced.

However, the modules are still located at the same address in memory which is why
the module loader can no longer find them.

For reference, here is a hex diff of core.efi for the working and non-working builds
(without and with the patch):

--- grub-working.txt	2021-03-20 15:45:43.788950935 +0100
+++ grub-broken.txt	2021-03-20 15:46:05.588885451 +0100
@@ -25,10 +25,10 @@
 00000180: 0000 0000 0000 0000 2e74 6578 7400 0000  .........text...
 00000190: 00e0 0100 0010 0000 00e0 0100 0010 0000  ................
 000001a0: 0000 0000 0000 0000 0000 0000 2000 0060  ............ ..`
-000001b0: 2e64 6174 6100 0000 e094 0100 00f0 0100  .data...........
-000001c0: e094 0100 00f0 0100 0000 0000 0000 0000  ................
+000001b0: 2e64 6174 6100 0000 00a0 0100 00f0 0100  .data...........
+000001c0: 00a0 0100 00f0 0100 0000 0000 0000 0000  ................
 000001d0: 0000 0000 4000 00c0 6d6f 6473 0000 0000  ....@...mods....
-000001e0: 206b 0000 e084 0300 206b 0000 e084 0300   k...... k......
+000001e0: 0060 0000 0090 0300 0060 0000 0090 0300  .`.......`......
 000001f0: 0000 0000 0000 0000 0000 0000 4000 00c0  ............@...
 00000200: 2e72 656c 6f63 0000 0010 0000 00f0 0300  .reloc..........
 00000210: 0010 0000 00f0 0300 0000 0000 0000 0000  ................

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913



Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7eVG-0003Ro-UH
	for mharc-grub-devel@gnu.org; Thu, 04 Feb 2021 08:17:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39594)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l7eVB-0003RT-8C
 for grub-devel@gnu.org; Thu, 04 Feb 2021 08:16:53 -0500
Received: from mout.gmx.net ([212.227.15.19]:34869)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l7eV8-0005dr-NN
 for grub-devel@gnu.org; Thu, 04 Feb 2021 08:16:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1612444602;
 bh=07hdfrRulF1Vm0/9iS1HE9IQs9rS2LUuyUanYwj8LXs=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date;
 b=XdixdE8zgs3hyUUZ74uUBIR+yYrg0DG/swnpnx6G3nUpHQ6nfNMzkZG3OLtQfKASN
 BbFZO6+7caegxmNO4+a8ev7tE1g3f+xhncrKbfQbSX19DsjvgDkSUc8tYwQdBuFcq0
 SfdrnaPjJd3rUYHJhLttv8SXUDQAW6fOudotkvqg=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from localhost.localdomain ([62.143.246.89]) by mail.gmx.net
 (mrgmx004 [212.227.17.184]) with ESMTPSA (Nemesis) id
 1MFbRs-1lAMRY0kV4-00H3HJ; Thu, 04 Feb 2021 14:16:42 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif@nuviainc.com>, Grant Likely <grant.likely@arm.com>,
 grub-devel@gnu.org, Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [PATCH 0/2] efi: device tree fix-up
Date: Thu,  4 Feb 2021 14:15:56 +0100
Message-Id: <20210204131558.1048-1-xypron.glpk@gmx.de>
X-Mailer: git-send-email 2.30.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:DEkWc5MQDYbMwIF8mEZMdl3B3A1tehbhGM/4hFFRXI/7S7txDrj
 4Pf/Jc1qSaqTxpHmmp7bQqWL/BDiaVdZGIRMbp+Ox9dojeBbAF2DNQ1rnpPPSUY1wPUQ9HQ
 05TcxGS6IsWfwc6O7N3N/j8hhlhF+lV1xhHjVBHbMEfYBcz2lGyOAu2h//DX/8SR9JdHHp7
 4DmJlH2yt2pqzNNUCCtjw==
X-UI-Out-Filterresults: notjunk:1;V03:K0:Oi6Cmfywg2M=:W0wgd4S6wL3oZ3Idd8/Cch
 R6nfALbuHUkgDmX+pE90s2bhl4nWGXu9i46kIGlz04ClkrGL3FIcZpEtrr33Tyvfk4IiNeQiF
 v6HenUqtJyroeGI6u3MUjyKEZTLRncjgFK1x22Y4NlTPIKPbRPUgsdRqfEYsarw0uTescR/ds
 jhALxN2a1JT3nzXS1l7VM+JeCo5BSXnxNtkhR589VNnGrcAi7eNy0Bqrg7FHRI30EkbK4UKmh
 sxdgb3JCk6O1e+0WcmH91lZ8KAy28Hhy+sR3u3lHs74vE57tlkPHk8VUfffFeyxSDKxYy85/K
 O8Eih22HAPRNn+YhktR+vAWE994d3cisA2mq3kfxjIucwJlGPMjQcNwv3J+fp1G6az8qXnIXH
 rh6jfR3ZdPDWz11Op/VD3KnAIWJ1mQ+hoz07K/DHkBiSejt+N4OHIrtLsT+cTCA8e79S49Aaq
 LrSxcuYP9yTFPLFaH/u0RHyawkV8LFpj2qx43RRM5CJprRFoptmDMMkZsAPP8mTsrRKZ9+jQr
 p4Plbtm8DLVTiWIuVPmY9DWmJByO0AzTKCAJJaIW0bnW08CT3+kRgLxzi4h+DCJo3k1YM1AaY
 jZKHBfFiNo++pgBcDqjppCGaPMN74vuCgZzi4aZ7cH4Z3Ejn2qZ+ptfEN1PgabRsaCPuMlr50
 ho9+W+Ei+AEcZiYPaUBcKawh0hZsQXgIiAlkw2nAWVxxkM3G11L0z8XWobqtwsButfaVVIx+L
 +O+xmK6AbEEjunGYWSTjFGKHYSCCc8+r0r15uXAkpqzHHD8sPDvt91/1rqV8feOgEU21mK+mw
 6lwy0ibxhglSwrn995zpQNy/7xnOijtF2k75xNqWgDgcRDyo3eo3F8JvCMVnUk0h+gsH0iFVv
 MrrErhMlGcZFaIy49aBw==
Received-SPF: pass client-ip=212.227.15.19; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 04 Feb 2021 13:16:53 -0000

Operating systems need a description of the hardware. This description can
either be supplied via ACPI tables or via device-trees. On the ARM
architecture ACPI tables are not avaialable for most devices.

In an ideal world device-trees would be defined once by the hardware
manufacturer and would not be subject to change.

In reality device-trees or subject to frequent changes. Linux has a long
record of breaking forward and backwards compatibility between device-
trees and the kernel. So for booting it is wise to use the specific device=
-
tree that comes with the operation system. This requires reading the
device-tree from file.

One approach is to leave loading the device-tree file to the firmware. Thi=
s
works fine if the firmware is loading the triple of kernel, initrd, and
device-tree. This is what Debian does with the flash-kernel package. It
provides a boot script for U-Boot that loads the most recent kernel,
initrd, and device-tree.

Before passing the device-tree to the operating as an EFI configuration
table the firmware goes through the following steps:

* Fix-ups are applied to the device-tree. Examples of the changes include
  the memory size and the RISC-V boot hart. Without the changes the
  operating system may not boot at all or crash later.

* Memory reservations are added to the memory map according to the
  /reserved-memory node and the memory reservation block of the
  device-tree. Without these reservations the operating system may crash.

When using GRUB it is not known beforehand which operating system the user
will choose. To guarantee compatibility with the operating system GRUB has
to take control of the device-tree loading.

GRUB has a devicetree command to load a device-tree which is then passed a=
s
EFI configuration table to the operating systems. But GRUB lacks the
information needed to apply fix-ups to the device-tree. Further memory
reservations are not executed.

What is needed is to pass the device-tree loaded by GRUB via the
devicetree command to the firmware to execute fix-ups and memory
reservations.

U-Boot v2020.04-rc1 provides an EFI protocol for this purpose which has
been defined in the EFI_DT_FIXUP_PROTOCOL specification [1].

With the first patch in the series the devicetree command is enhanced. It
checks if an instance of the EFI_DT_FIXUP_PROTOCOL is available. If yes,
the Fixup() method of the protocol is called when the boot command is
invoked. The fixed-up device-tree is passed to the operating system as
EFI configuration table.

The second patch adjusts the 10_linux template for grub-mkconfig. If
GRUB_LOAD_DEVICETREE=3Dtrue in /etc/default/grub, it looks for file
dtb-${version} matching the Linux version. If the file (or file dtb as
fallback) is found, a devicetree command is added to grub.cfg.

[1] EFI_DT_FIXUP_PROTOCOL specification
    https://github.com/U-Boot-EFI/EFI_DT_FIXUP_PROTOCOL

Heinrich Schuchardt (2):
  efi: EFI Device Tree Fixup Protocol
  10_linux: support loading device trees

 docs/grub.texi             |  6 ++++++
 grub-core/loader/efi/fdt.c | 35 ++++++++++++++++++++++++++++++++++-
 include/grub/efi/api.h     | 22 ++++++++++++++++++++++
 util/grub-mkconfig.in      |  1 +
 util/grub.d/10_linux.in    | 23 +++++++++++++++++++++++
 5 files changed, 86 insertions(+), 1 deletion(-)

=2D-
2.30.0



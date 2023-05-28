Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q3Gmo-0006N7-1i
	for mharc-grub-devel@gnu.org; Sun, 28 May 2023 09:50:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1q3Gml-0006LS-LI
 for grub-devel@gnu.org; Sun, 28 May 2023 09:50:15 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1q3Gmj-00054B-Io
 for grub-devel@gnu.org; Sun, 28 May 2023 09:50:15 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95)
 for grub-devel@gnu.org with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1q3GmN-001bvy-Ld; Sun, 28 May 2023 15:49:51 +0200
Received: from dynamic-089-014-160-181.89.14.pool.telefonica.de
 ([89.14.160.181] helo=[192.168.1.11])
 by inpost2.zedat.fu-berlin.de (Exim 4.95)
 for grub-devel@gnu.org with esmtpsa (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1q3GmN-001yfQ-En; Sun, 28 May 2023 15:49:51 +0200
Message-ID: <58a70cc595fedf4fdc98632594981fcdbc6e8b21.camel@physik.fu-berlin.de>
Subject: grub-macbless does not create a bootable system
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Sun, 28 May 2023 15:49:50 +0200
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.48.1 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 89.14.160.181
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sun, 28 May 2023 13:50:15 -0000

Hello!

I have been toying around with grub-macbless in order to switch the GRUB
partition for PowerMacs running Debian from HFS to HFS+.

Currently, I we're stuck to HFS because the available =C2=BBhattrib=C2=AB t=
ool for
blessing a bootloader for NewWorld Macs supports HFS only. =C2=BBhatttrib=
=C2=AB is
part of the hfsutils package [1].

In order to boot GRUB on an Apple PowerMac, it's first necessary to create
an HFS filesystem, then run =C2=BBgrub-install=C2=AB and then bless the boo=
tloader
directory [2]:

# mkfs.hfs /dev/sda2
# mkdir /boot/grub
# mount -thfs /dev/sda2 /boot/grub
# grub-install --macppc-directory=3D/boot/grub
# umount /dev/sda2
# hmount /dev/sda2
# hattrib -c UNIX -t tbxi :System:Library:CoreServices:BootX
# hattrib -b :System:Library:CoreServices
# humount

Supposedly, =C2=BBgrub-macbless=C2=AB should be able to bless a boot direct=
ory as
well, but the following command will not create a bootable system:

# grub-macbless --ppc /boot/grub/System/Library/CoreServices

However, an HFS boot partition treated like this with =C2=BBgrub-macbless=
=C2=AB does
not create a bootable system, even when running the =C2=BBhattrib=C2=AB com=
mand to
set the =C2=BBtbxi=C2=AB attribute on the =C2=BBBootX=C2=AB flag. So, it's =
currently not possible
to create a bootable GRUB partition on Apple PowerMac using just =C2=BBgrub=
-macbless=C2=AB.

Also, in order to be able to replace =C2=BBhattrib=C2=AB from =C2=BBhfsutil=
s=C2=AB, =C2=BBgrub-macbless=C2=AB
should support both blessing a system directory as well as setting the =C2=
=BBtbxi=C2=AB
attribute on the stage1 bootloader =C2=BBBootX=C2=AB.

Adrian

> [1] https://www.mars.org/home/rob/proj/hfs/
> [2] https://salsa.debian.org/installer-team/grub-installer/-/blob/a8b8521=
0dfa37b894714e269ae323c2af2f23858/grub-installer#L1030

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


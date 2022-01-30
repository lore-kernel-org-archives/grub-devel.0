Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEG5i-0003C2-HP
	for mharc-grub-devel@gnu.org; Sun, 30 Jan 2022 14:42:26 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42924)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nEG5Z-00035v-51
 for grub-devel@gnu.org; Sun, 30 Jan 2022 14:42:20 -0500
Received: from mail-4323.proton.ch ([185.70.43.23]:59311)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nEG5U-0002Oc-FN
 for grub-devel@gnu.org; Sun, 30 Jan 2022 14:42:16 -0500
Date: Sun, 30 Jan 2022 19:40:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1643571638;
 bh=J/oZ/dB9sQzPiaDE0Q7fjWYvpr7AtzlVSjguuQn0rJc=;
 h=Date:To:From:Reply-To:Subject:Message-ID:From:To:Cc;
 b=tycdU3p4PKGZrOP+voXdj77tVfy6oNRSTf2gbYd+PtIBFVvhAKYzC4cqQrlMN+EUG
 xCBZk79ruGCaddD+YsQqT9EaZtfS9043TGXkfKZ8qCTtkQKkPRiMiw1GfQQ4hDe/Dl
 dL7KztLa4+GWoBs4c+Uu3llKwc+XDNAJ0lBjvS2AU/jasWAwmvBeuexiW5ex3va4r2
 6ZfaLcoueh8JQDvcdV/OL3uche29zKDPWmBHJ21xzirMyKTaU+QYZ11hQmQqTYwVcl
 L0WaWzjGiNPjvZyqSCexUuAuC0Iuc2JKuuDp9m4ZMkvnovl7cznPYsMig2b1FTqGfS
 yFr0O8gYVuEtA==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: [PATCH 0/2] Support plain encryption mode.
Message-ID: <-gYg2fhNOHhD_BSgH0s5jno5SmqrQC7rpo6mu3cT1I0XzEv5SUsXeyONbFy4g_LouLwZSzn2s0dFhHvvVw9_HNpJPIRp1d3eZCBGXCJPD4g=@fomin.one>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.23; envelope-from=maxim@fomin.one;
 helo=mail-4323.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sun, 30 Jan 2022 19:42:21 -0000

This patch adds support for plain encryption mode (plain dm-crypt) via new
module/command named 'plainmount'. This is an extension of previous patch
(member of crypto enhancement patch series) sent to grub-devel by John Lane=
.
The plain mode patch was fully reworked, the most important changes are:

1. The code is rewritten as a separate 'plainmount' module and command. Thi=
s
change addresses several issues raised in previous patch discussion: comple=
x
implementation and expanding too much cryptomount parameter list. Plainmoun=
t
module still depends on several functions in cryptodisk module just like LU=
KS,
LUKS2 and geli modules. I tried to minimize link to cryptodisk, but some li=
nk
is unavoidable.

2. Plainmount now uses GPT partition unique UUID to point to exact partitio=
n.
Plain mode does not have special header (as LUKS/LUKS2 does), so it does no=
t
have any UUID. Absence of UUID was key issue in discussions of original pla=
in
mode patch - without UUID any link like 'hdX,gptY' in grub.cfg can be broke=
n
in multiboot setup because hdX can map to different disks each boot.

3. The patch brings support for keyfiles and using disk blocks as a keyfile=
.
This functionality was added in cryptodisk module (and thus was available f=
or
plain mode) via other patch from 'crypto enhancement' patch series. Thus al=
l
features from original patch series are available in plainmount module (exc=
ept
detached header which is LUKS only feature and multiple password attempts w=
hich
are undefined in plain mode). The patch also brings support for large block=
s
(1024/2048/4096 byte).

Some issues are still not resolved. Although the problem with UUID is solve=
d,
no changes were made in grub-install or grub-mkconfig. Currently user must
manually edit grub.cfg to add plainmount command. Also, inserting plainmoun=
t
in standalone grub does not work because plainmount needs crypto arguments.
Theoretically they can be stored somewhere in efi core image - in this case
plain mode can be fully supported like LUKS. Currently user must manually e=
dit
grub.cfg to use plainmount (or manually type in console). Still, this helps=
 in
some use cases (including some complex setup scenarios). Also, except openi=
ng
plain mode encrypted disks plainmount command can decrypt LUKS volumes if
master key is known.

Maxim Fomin (2):
  plainmount: Support decryption of devices encrypted in plain mode.
  plainmount: Document new command syntax and options.

 docs/grub.texi              |  52 +++
 grub-core/Makefile.core.def |   5 +
 grub-core/disk/plainmount.c | 678 ++++++++++++++++++++++++++++++++++++
 3 files changed, 735 insertions(+)
 create mode 100644 grub-core/disk/plainmount.c

--
2.35.1




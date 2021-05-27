Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lmIDS-0006U5-Tl
	for mharc-grub-devel@gnu.org; Thu, 27 May 2021 11:46:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55590)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lmIDP-0006Rm-2a
 for grub-devel@gnu.org; Thu, 27 May 2021 11:46:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56472)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lmIDN-0000dy-AR
 for grub-devel@gnu.org; Thu, 27 May 2021 11:46:30 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38360 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2101483AbhE0PqP (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 27 May 2021 17:46:15 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 27 May 2021 17:46:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nikita Ermakov <arei@altlinux.org>
Cc: Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 GRUB development mailing list <grub-devel@gnu.org>
Subject: Re: GRUB loader support for RISC-V Linux
Message-ID: <20210527154611.2dua52mb2n5at2zv@tomti.i.net-space.pl>
References: <38C8B1A2-FCC0-4472-BE47-2A4AABD355F7@wdc.com>
 <CANA1cB+8yO-T-GMU7naFf2PozZjoyM-0zzAQL+Bz1tZL8VjyWg@mail.gmail.com>
 <20210408152621.vnmteb3v7wzzl5i7@tomti.i.net-space.pl>
 <CANA1cBLs5rSpCYL971=3eBxb5h-wEMwZdPWkt_WA_+EDmc01Lg@mail.gmail.com>
 <CANA1cBL7cL2KbyJyfh_D9y+0DX+Y16y7_7totZcJ6kKTcaCZ3A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANA1cBL7cL2KbyJyfh_D9y+0DX+Y16y7_7totZcJ6kKTcaCZ3A@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 27 May 2021 15:46:31 -0000

Hi Nikita,

On Wed, May 19, 2021 at 06:26:42PM +0300, Nikita Ermakov wrote:
> Hi!
>
> I'm sorry for such a long delay.

No worries. We are still busy with the release...

> I rebased Ard's patches to the current master branch and then rebased
> Atish's patches on top of the Ard's patches. It almost worked, except
> that load_file2 and device_path GUIDs were allocated on a stack and
> therefore were overridden outside of the function scope. This [1]
> commit fixes that.
> The branch with the work could be found here [2].

Nice to hear that. May I ask you to post the patches to the grub-devel
and CC Ard, Atish, Heinrich, Leif and me?

Daniel


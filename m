Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kXV2g-0000jl-Pe
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2020 15:54:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53856)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXV2f-0000jZ-Nn
 for grub-devel@gnu.org; Tue, 27 Oct 2020 15:54:01 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58009)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXV2d-0008HF-Qw
 for grub-devel@gnu.org; Tue, 27 Oct 2020 15:54:01 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57778 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2051318AbgJ0Tx4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 27 Oct 2020 20:53:56 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 27 Oct 2020 20:53:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 3/4] travis: Remove mips builds
Message-ID: <20201027195353.cfmqxdwxsfsq3tkf@tomti.i.net-space.pl>
References: <20200909200221.410705-1-pvorel@suse.cz>
 <20200909200221.410705-4-pvorel@suse.cz>
 <20200917135032.nwkgzcnkechb5eja@tomti.i.net-space.pl>
 <20200922091448.GA45420@x230>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200922091448.GA45420@x230>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/27 14:03:44
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Tue, 27 Oct 2020 19:54:01 -0000

Hi Petr,

First of all, sorry for late reply...

On Tue, Sep 22, 2020 at 11:14:48AM +0200, Petr Vorel wrote:
> > On Wed, Sep 09, 2020 at 10:02:20PM +0200, Petr Vorel wrote:
> > > Remove mips builds fix configure error:
> > > configure: error: could not force big-endian)
>
> > Could you try to fix mips and risc5 builds instead of removing them?
> mips fails due using compiler [1] which lacks lacks big-endian support:
> "configure: error: could not force big-endian"

Well, it seems to me that it tries to use RISC-V compiler to compile
MIPS target... The MIPS version downloaded from the same site builds
big-endian without any issue.

> Maybe later versions (9.3.0, 10.1.0) will have the support.

By the way, could you bump all compilers to the latest version available
at https://mirrors.kernel.org/pub/tools/crosstool/ ?

> The other way (probably slower) would be to add foreign architecture and install
> the compiler with apt.
>
> And also IMHO job should stop on configure fail, not continue after that.
> I'll probably send a patch fixing this.
>
> > Daniel
>
> [1] https://mirrors.kernel.org/pub/tools/crosstool/files/bin/x86_64/8.1.0/x86_64-gcc-8.1.0-nolibc-riscv32-linux.tar.gz

Daniel


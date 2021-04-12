Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lVwI5-0004Xg-Tg
	for mharc-grub-devel@gnu.org; Mon, 12 Apr 2021 09:07:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47934)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lVwI4-0004Wc-E0
 for grub-devel@gnu.org; Mon, 12 Apr 2021 09:07:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37092)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lVwI2-0007dJ-5Q
 for grub-devel@gnu.org; Mon, 12 Apr 2021 09:07:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55810 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2099367AbhDLNH1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 12 Apr 2021 15:07:27 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 12 Apr 2021 15:07:19 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Khem Raj <raj.khem@gmail.com>
Cc: grub-devel@gnu.org, Andreas Schwab <schwab@suse.de>,
 Chester Lin <clin@suse.com>, Nikita Ermakov <arei@altlinux.org>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: Re: [PATCH] RISC-V: Restore the typcast to 64bit type
Message-ID: <20210412130719.qpfcetlvywvztcyq@tomti.i.net-space.pl>
References: <20210328224913.799167-1-raj.khem@gmail.com>
 <mvm5z1a5kbs.fsf@suse.de>
 <CAMKF1sqPqiehMOHNi26SN7qOFX86A1dfJyQGTDbgONhXEdLhEQ@mail.gmail.com>
 <20210329222956.ewfwfajz7w5el342@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20210329222956.ewfwfajz7w5el342@tomti.i.net-space.pl>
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
X-List-Received-Date: Mon, 12 Apr 2021 13:07:44 -0000

On Tue, Mar 30, 2021 at 12:29:56AM +0200, Daniel Kiper wrote:
> On Mon, Mar 29, 2021 at 11:33:11AM -0700, Khem Raj wrote:
> > On Mon, Mar 29, 2021 at 3:24 AM Andreas Schwab <schwab@suse.de> wrote:
> > > On Mär 28 2021, Khem Raj wrote:
> > > > this makes the type promotions clear and explicit
> > > > It was already typecasted to long but was accidentally dropped in [1]
> > >
> > > Note that long is 32-bit on riscv32, so the title is misleading (there
> > > was no cast to 64-bit type before).  The cast really was a no-op, as it
> > > didn't change the resulting type.  The issue is that the types of
> > > sym_addr, target_section_addr and offset are Elf_Addr (aka Elf32_Addr),
> > > which is an unsigned type (image_target->vaddr_offset is signed, but not
> > > wider than Elf32_Addr, so it doesn't change the overall type).  Thus
> > > when the result of the expression is extended to grub_int64_t it is
> > > always a positive value instead of the desired sign-extended one.
> > >
> >
> > This is right I think, I initially typecasted it to long and then
> > changed to using grub_int64_t
> > and could have done better on commit message. Do you prefer a new revision with
> > better commit msg.
>
> If long is 32-bit on riscv32 should not we cast to grub_int32_t then?
>
> And then next question: Why off is defined as grub_int64_t?

Ping? I want get that fixed in 2.06 release...

Daniel


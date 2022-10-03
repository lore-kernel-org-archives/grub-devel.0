Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ofMoD-0002Ql-DL
	for mharc-grub-devel@gnu.org; Mon, 03 Oct 2022 10:52:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41476)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ofMoC-0002Pt-C9
 for grub-devel@gnu.org; Mon, 03 Oct 2022 10:52:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56920)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ofMoA-00046M-Vu
 for grub-devel@gnu.org; Mon, 03 Oct 2022 10:52:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47740 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2160132AbiJCOwX (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 3 Oct 2022 16:52:23 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 3 Oct 2022 16:52:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] menu: Add ctrl-L to refresh the menu
Message-ID: <20221003145221.ddkpf3ddvh6omwvo@tomti.i.net-space.pl>
References: <226fd837f78c0cbafeb29bc2ce8147d5bf6a1d3f.camel@kernel.crashing.org>
 <20220922173614.ayneyvncbrjvo2o5@tomti.i.net-space.pl>
 <23c8cc917a2c0fd199481a4492cac1f861e5222e.camel@kernel.crashing.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <23c8cc917a2c0fd199481a4492cac1f861e5222e.camel@kernel.crashing.org>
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
X-List-Received-Date: Mon, 03 Oct 2022 14:52:40 -0000

On Fri, Sep 23, 2022 at 10:28:08AM +1000, Benjamin Herrenschmidt wrote:
> On Thu, 2022-09-22 at 19:36 +0200, Daniel Kiper wrote:
> > On Wed, Aug 31, 2022 at 06:24:28PM +1000, Benjamin Herrenschmidt
> > wrote:
> > > This is useful on cloud instances with remote serial ports as it
> > > can be
> > > difficult to connect "fast enough" to get the initial menu display
> > >
> > > Signed-off-by: Benjamin Herrenschmidt <benh@kernel.crashing.org>
> >
> > I am OK with this patch but it does not seem to apply on master.
> > Please
> > rebase and repost.
>
> Hrm... what am I missing ?
>
> My clone of master is at d9b4638c50b16d4722e66d334e2c1a674b4a45cc (no
> commit since Aug 20)
>
> I've just run git am on the email I sent on Aug 31 (retreived from my
> local grub-devel archive) and it applied fine on top of the above.

Surprisingly patch applies but line numbers in the patch are incorrect
if you look at the current master. I think you generated the patch from
different branch. If you could regenerate the patch from current master
that would be perfect. Feel free to add
"Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>".

Daniel


Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIsx1-00082T-F2
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2021 09:28:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55448)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mIswz-0007w1-CM
 for grub-devel@gnu.org; Wed, 25 Aug 2021 09:28:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35714)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mIswx-0003TF-LU
 for grub-devel@gnu.org; Wed, 25 Aug 2021 09:28:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36564 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2105782AbhHYN2K (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 25 Aug 2021 15:28:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 25 Aug 2021 15:28:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Wouter van Kesteren <woutershep@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] commands/setpci: honor write mask argument
Message-ID: <20210825132806.op52vsiydgfgesbg@tomti.i.net-space.pl>
References: <20210812145613.2474649-1-woutershep@gmail.com>
 <20210813204127.6yc72humcmb7bsvg@tomti.i.net-space.pl>
 <CAC0jrpM4t=awuMstn9fiuCHpsipquhQKyBJhPaLpCf7eZUVWZQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAC0jrpM4t=awuMstn9fiuCHpsipquhQKyBJhPaLpCf7eZUVWZQ@mail.gmail.com>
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
X-List-Received-Date: Wed, 25 Aug 2021 13:28:17 -0000

On Sat, Aug 14, 2021 at 08:23:09PM +0200, Wouter van Kesteren wrote:
> On Fri, Aug 13, 2021 at 10:41 PM Daniel Kiper <dkiper@net-space.pl> wrote:
> > May I add "Signed-off-by: Wouter van Kesteren <woutershep@gmail.com>" to
> > this patch?
> >
> > Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >
> > Daniel
>
> Hey Daniel,
>
> Thanks for the reply. You're more than welcome to add those two lines.
> That is assuming it means the same here as it does for the kernel.

Yep!

> I couldn't find any CONTRIBUTING document so i wasn't sure what the
> proper procedures would be.
> If you want to be more formal just let me know and i can resubmit it
> in its entirety too.

No, this is sufficient for now.

Thanks,

Daniel


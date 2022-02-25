Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNiDJ-00036f-LG
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 16:33:21 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38522)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nNiDI-000325-5F
 for grub-devel@gnu.org; Fri, 25 Feb 2022 16:33:20 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:38130)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nNiDG-0007Ll-5n
 for grub-devel@gnu.org; Fri, 25 Feb 2022 16:33:19 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33750 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2130331AbiBYVc7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 25 Feb 2022 22:32:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 25 Feb 2022 22:32:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] misc: Fix whitespace formatting
Message-ID: <20220225213256.xfubnviwdekfvd33@tomti.i.net-space.pl>
References: <20220215184444.2439849-1-development@efficientek.com>
 <20220222134939.4cwcl76rryiqaepe@tomti.i.net-space.pl>
 <20220225145611.7cf28e43@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220225145611.7cf28e43@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 25 Feb 2022 21:33:20 -0000

On Fri, Feb 25, 2022 at 02:56:11PM -0600, Glenn Washburn wrote:
> On Tue, 22 Feb 2022 14:49:39 +0100
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Tue, Feb 15, 2022 at 12:44:44PM -0600, Glenn Washburn wrote:
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > ---
> > > Daniel,
> > >
> > > I think I recall you saying you accumulate whitespace fixes. So here's a
> >
> > Yeah... Sadly it looks it will not apply to the latest upstream... :-(
>
> Hmm, I just did a fetch of master and at commit a9c22577. That's not

Yeah, it is the latest...

> the latest? The patch does apply albeit with the hunks being offset.

If you could fix it that would be perfect.

> > > patch to add to those, if so. Otherwise, the commit message could probably
> > > be a little better,so feel free to modify as desired.
> >
> > For patches like that one I think it is enough to have proper subject.
>
> If you want to fix the title, please do. I can fix the title if this
> needs another version to fix it for current master, but it seems fine
> to me.

Oh, I wanted to say that current subject is OK and I do not expect
something more fancy for the patches like that one. If I was not clear
enough sorry about that.

Daniel


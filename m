Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mQXa6-0002QF-P0
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2021 12:16:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56166)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mQXa4-0002Op-OW
 for grub-devel@gnu.org; Wed, 15 Sep 2021 12:16:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:41646)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mQXZv-0000EJ-Va
 for grub-devel@gnu.org; Wed, 15 Sep 2021 12:16:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58762 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2115170AbhIOQPy (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 15 Sep 2021 18:15:54 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 15 Sep 2021 18:15:51 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, GNUtoo@cyberdimension.org, ps@pks.im
Subject: Re: IS: Glenn's patches status WAS: Re: [PATCH 00/12] Grub-shell
 improvements
Message-ID: <20210915161551.56dedbsheqsomkmv@tomti.i.net-space.pl>
References: <cover.1617240986.git.development@efficientek.com>
 <20210825180630.5378bb5c@crass-HP-ZBook-15-G2>
 <20210826180032.qf7z5ybrizro3wdt@tomti.i.net-space.pl>
 <20210826170821.040d202b@crass-HP-ZBook-15-G2>
 <20210830152344.v6rgven6wnpnygcg@tomti.i.net-space.pl>
 <20210914110431.hhsjqcrl7xghm3ad@tomti.i.net-space.pl>
 <20210914172755.6f1e5cc9@ubuntu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210914172755.6f1e5cc9@ubuntu>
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
X-List-Received-Date: Wed, 15 Sep 2021 16:16:17 -0000

On Tue, Sep 14, 2021 at 05:27:55PM +0000, Glenn Washburn wrote:
> On Tue, 14 Sep 2021 13:04:31 +0200
> Daniel Kiper <daniel.kiper@oracle.com> wrote:

[...]

> > > > This is a high priority because I think it should be merged
> > > > before the keyfile and detached header support patch series. If
> > > > this is merged, I'll submit and updated keyfile and detached
> > > > header patch series that works with this patch series.
> > > >   - [PATCH 0/3] Refactor/improve cryptomount data passing to
> > > > crypto modules
> > > >     https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00129.html
> > >
> > > Denis, Patrick, are you both OK with this?
> >
> > I can see a discussion about this patch set. Should I wait for a new
> > version for review?
>
> Yes, there will be a new version of the patch series coming. I'm
> waiting to tie up the last concern of Patrick's.

May I ask you to add James Bottomley to the list of recipients of this
patch series?

Daniel


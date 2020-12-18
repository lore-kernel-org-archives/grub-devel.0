Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kqAbj-0000Z5-1B
	for mharc-grub-devel@gnu.org; Fri, 18 Dec 2020 02:55:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41588)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1kqAbh-0000Wx-OJ
 for grub-devel@gnu.org; Fri, 18 Dec 2020 02:55:21 -0500
Received: from mx2.suse.de ([195.135.220.15]:43500)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1kqAbc-0005RZ-HR
 for grub-devel@gnu.org; Fri, 18 Dec 2020 02:55:21 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.221.27])
 by mx2.suse.de (Postfix) with ESMTP id 51C13ACC4;
 Fri, 18 Dec 2020 07:55:12 +0000 (UTC)
Date: Fri, 18 Dec 2020 08:55:10 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Glenn Washburn <development@efficientek.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>, agraf@csgraf.de
Subject: Re: [PATCH 4/4] travis: Remove riscv32 build
Message-ID: <X9xgXnqODvGdz/4c@pevik>
Reply-To: Petr Vorel <pvorel@suse.cz>
References: <20200909200221.410705-1-pvorel@suse.cz>
 <20200909200221.410705-5-pvorel@suse.cz>
 <20200922092012.GA47995@x230>
 <20201027200645.n2trkxnk4gqnkwd6@tomti.i.net-space.pl>
 <20201217223951.4774212b@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201217223951.4774212b@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=195.135.220.15; envelope-from=pvorel@suse.cz;
 helo=mx2.suse.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_PASS=-0.001,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 18 Dec 2020 07:55:21 -0000

Hi Glenn,

> On Tue, 27 Oct 2020 21:06:45 +0100
> Daniel Kiper <dkiper@net-space.pl> wrote:

> > Adding Alex...

> > On Tue, Sep 22, 2020 at 11:20:12AM +0200, Petr Vorel wrote:
> > > Hi Daniel,

> > > > To fix travis error:
> > > > grub-mkimage: error: target 1036 not reachable from pc=ba.

> > > https://travis-ci.org/github/pevik/grub/jobs/729143844
> > > $ for target in $GRUB_TARGETS; do grub-mkimage -c grub.cfg -p / -O
> > > $target -o grub-$target echo reboot normal; done grub-mkimage:
> > > error: target 1036 not reachable from pc=ba.

> > > I found error messages in util/grub-mkimagexx.c, but I have no idea
> > > what is missing in the test which causes grub-mkimage to fail. Any
> > > idea? I doubt it's a real bug.

> > > Kind regards,
> > > Petr

> Did anyone have a chance to look at this? I'm also seeing this with
> this target when trying to run the tests, which are failing.

I haven't had a chance yet. Also Travis CI got pretty slow last few weeks, which
does not help.

Kind regards,
Petr

> Glenn


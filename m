Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lc7ix-0007fX-ML
	for mharc-grub-devel@gnu.org; Thu, 29 Apr 2021 10:33:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48200)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lc7iu-0007ep-RM
 for grub-devel@gnu.org; Thu, 29 Apr 2021 10:33:00 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34801)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lc7iq-0007YW-Hy
 for grub-devel@gnu.org; Thu, 29 Apr 2021 10:33:00 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43834 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2088894AbhD2Ocs (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 29 Apr 2021 16:32:48 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 29 Apr 2021 16:32:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Carlos Maiolino <cmaiolino@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, javierm@redhat.com
Subject: Re: [PATCH] xfs: Print a warning if the filesystem needs to be
 repaired
Message-ID: <20210429143245.6jdapteb4ilklsqm@tomti.i.net-space.pl>
References: <20210419151650.207380-1-javierm@redhat.com>
 <CAEaD8JOmo2ncD9uguLexpxZaG83kOuj5WqVXADR3Y_8xxfbq=Q@mail.gmail.com>
 <a2f7bc9e-be97-edf0-3301-b175a17143a9@redhat.com>
 <20210429090520.zryruetjqn6yw4pz@omega.lan>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210429090520.zryruetjqn6yw4pz@omega.lan>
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
X-List-Received-Date: Thu, 29 Apr 2021 14:33:01 -0000

On Thu, Apr 29, 2021 at 11:05:20AM +0200, Carlos Maiolino wrote:
> On Thu, Apr 22, 2021 at 05:15:31PM +0200, Javier Martinez Canillas wrote:
> > Hello Vladimir,
> >
> > On 4/22/21 4:56 PM, Vladimir 'phcoder' Serbinenko wrote:
> > > Filesystems are not mounted in GRUB. This patch will result in GRUB
> > > outputting a warning on every access to any XFS that has this flag set,
> > > even if it is not related to further booting. It will create an excessive
> > > noise. FS drivers shouldn't print anything except dprintf's
>
> I see. Good to know, thanks for the information.
>
> > Do you think we should just ignore the flag then and drop this patch or it is
> > worth to have some debugging printouts with grub_dprintf("xfs", ... ) ?
>
> If I understand this correctly, grub can simply ignore the flag, which will make
> it attempt to read the filesystem anyway.
>
> Although, if it fails to read the FS for 'some reason', maybe it can print out
> a debug message then saying such flag was set in the filesystem? This may give
> some extra information to the user?!

I think it is good idea. Could you prepare a patch?

Daniel


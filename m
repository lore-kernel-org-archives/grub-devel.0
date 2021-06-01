Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lo7NS-0005nI-P6
	for mharc-grub-devel@gnu.org; Tue, 01 Jun 2021 12:36:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42398)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lo7NQ-0005mx-TZ
 for grub-devel@gnu.org; Tue, 01 Jun 2021 12:36:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:32891)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lo7NO-0008W4-Sg
 for grub-devel@gnu.org; Tue, 01 Jun 2021 12:36:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44410 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1805001AbhFAQgT (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 1 Jun 2021 18:36:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 1 Jun 2021 18:36:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org
Cc: javierm@redhat.com, xnox@ubuntu.com
Subject: Re: GRUB 2.06 release is nearing
Message-ID: <20210601163616.tvqqnmhfmhnhsdve@tomti.i.net-space.pl>
References: <20210510150242.zxw7kdndgmuc43om@tomti.i.net-space.pl>
 <20210525160946.nhczgj3t263yla6g@tomti.i.net-space.pl>
 <20210528150300.nu7mkmjkpfw4egsd@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210528150300.nu7mkmjkpfw4egsd@tomti.i.net-space.pl>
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
X-List-Received-Date: Tue, 01 Jun 2021 16:36:25 -0000

On Fri, May 28, 2021 at 05:03:00PM +0200, Daniel Kiper wrote:
> On Tue, May 25, 2021 at 06:09:46PM +0200, Daniel Kiper wrote:
> > Hey,
> >
> > On Mon, May 10, 2021 at 05:02:42PM +0200, Daniel Kiper wrote:
> > > Hi all,
> > >
> > > The GRUB 2.06 release is nearing. I have just pushed all the fixes
> > > targeted to the release. I am waiting for final versions of XFS and
> > > grub-install fixes. If you think we are still missing important fixes,
> >
> > Both fixes got my RB and are ready for merging...
>
> I have discovered two issues during merging the patches. Waiting for fixes...
>
> > > beside mentioned above, please drop me a line immediately...
> >
> > This is final call! I am waiting for the patches until Thursday,
> > 27th of May 23:59:59 UTC. Everything sent after that date will not be
> > considered as release material...
>
> No more patches will be accepted at this point except XFS, grub-install
> and other critical fixes.

All fixes and cleanups queued for 2.06 release have been pushed. Please test...

I have posted patches adding MAINTAINERS and SECURITY files to the 2.06
release [1]. We are looking for your comments...

At this point only critical fixes are accepted. If we do not receive any
reports about grave bugs by the end of this week we are going to cut the
GRUB 2.06 release after the weekend...

> > All the patches which got my RB will be merged on Friday or Monday.
> > Then week later or so the GRUB 2.06 will be released.
>
> I still hope we will be able to release GRUB 2.06 in second week of June...

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2021-06/msg00003.html


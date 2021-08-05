Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mBdDf-0001qR-Hq
	for mharc-grub-devel@gnu.org; Thu, 05 Aug 2021 09:15:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36482)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mBdDe-0001qH-RJ
 for grub-devel@gnu.org; Thu, 05 Aug 2021 09:15:30 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:41987)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mBdDd-00053F-Fm
 for grub-devel@gnu.org; Thu, 05 Aug 2021 09:15:30 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52826 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2111296AbhHENPX (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Aug 2021 15:15:23 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Aug 2021 15:15:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Stefan Berger <stefanb@linux.vnet.ibm.com>,
 Daniel Axtens <dja@axtens.net>, ps@pks.im
Subject: Re: [PATCH v3 2/4] ieee1275: claim more memory
Message-ID: <20210805131521.l6ee3igvtcwocy7m@tomti.i.net-space.pl>
References: <20210730154540.3085221-1-stefanb@linux.vnet.ibm.com>
 <20210730154540.3085221-3-stefanb@linux.vnet.ibm.com>
 <20210804111911.2zfwccl5zaqngr4v@tomti.i.net-space.pl>
 <bc87f13a-9781-061b-db9e-154586de1cdb@linux.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bc87f13a-9781-061b-db9e-154586de1cdb@linux.ibm.com>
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
X-List-Received-Date: Thu, 05 Aug 2021 13:15:31 -0000

On Wed, Aug 04, 2021 at 08:40:01AM -0400, Stefan Berger wrote:
>
> On 8/4/21 7:19 AM, Daniel Kiper wrote:
> > CC-ing Patrick.
> >
> > On Fri, Jul 30, 2021 at 11:45:38AM -0400, Stefan Berger wrote:
> > > From: Daniel Axtens <dja@axtens.net>
> > >
> > > On powerpc-ieee1275, we are running out of memory trying to verify
> > > anything. This is because:
> > >
> > >   - we have to load an entire file into memory to verify it. This is
> > >     extremely difficult to change with appended signatures.
> > >   - We only have 32MB of heap.
> > >   - Distro kernels are now often around 30MB.
> > >
> > > So we want to claim more memory from OpenFirmware for our heap.
> > Stefan, Patrick, Daniel, may I ask one of you to work on the [1]
> > proposal. I want to have this solution implemented.
>
> Is the design in [1] correct just that the patches need forward-porting?

As I said in the other thread I am OK with general idea. So, I think you
can rabase this patchset, align it with your needs and then we can
continue discussion. Please do not forget to CC at least Patrick.

Daniel


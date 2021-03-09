Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lJfzS-0000As-Ta
	for mharc-grub-devel@gnu.org; Tue, 09 Mar 2021 12:17:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:33910)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lJfzN-00006g-O2
 for grub-devel@gnu.org; Tue, 09 Mar 2021 12:17:45 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36499)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lJfzL-0003HQ-Fr
 for grub-devel@gnu.org; Tue, 09 Mar 2021 12:17:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60544 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2096288AbhCIQ62 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 9 Mar 2021 17:58:28 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 9 Mar 2021 17:58:26 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Neal Gompa <ngompa13@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 93sam@debian.org, alexander.burmashev@oracle.com,
 chrco@microsoft.com, chris.coulson@canonical.com,
 cjwatson@debian.org, corsac@debian.org, cperry@redhat.com,
 darren.kenny@oracle.com, dja@axtens.net, eric.snowberg@oracle.com,
 ilya.okomin@oracle.com, ivansprundel@ioactive.com,
 jan.setjeeilers@oracle.com, jaredz@redhat.com,
 Javier Martinez Canillas <javierm@redhat.com>,
 jerecox@microsoft.com, john.haxby@oracle.com, joseph.tartaro@ioactive.com,
 Julian Andres Klode <julian.klode@canonical.com>,
 kanth.ghatraju@oracle.com, km@mkukri.xyz, konrad.wilk@oracle.com,
 mario.limonciello@dell.com, mbenatto@redhat.com, mjg59@google.com,
 noamr@ssd-disclosure.com, nyanko@10x.moe, pfsmorigo@canonical.com,
 phcoder@gmail.com, Peter Jones <pjones@redhat.com>,
 Richard Hughes <rhughes@redhat.com>, sajacobu@microsoft.com,
 teddy.reed@gmail.com, tf@miray.de, u.bauer@miray.de, xnox@ubuntu.com
Subject: Re: [SECURITY PATCH 000/117] Multiple GRUB2 vulnerabilities -
 2021/03/02 round
Message-ID: <20210309165826.uq4govq3nrs46lsp@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <438b7657-f167-63fe-1989-90b5eac8ec31@physik.fu-berlin.de>
 <20210302204950.fbppqrmkm5bmhnvz@tomti.i.net-space.pl>
 <CAEg-Je8DUUYQh1G2jxv8kbYrUr1AUhp2zwdqGxhJ3RHqVE-5xA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEg-Je8DUUYQh1G2jxv8kbYrUr1AUhp2zwdqGxhJ3RHqVE-5xA@mail.gmail.com>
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
X-List-Received-Date: Tue, 09 Mar 2021 17:17:46 -0000

On Tue, Mar 09, 2021 at 10:57:36AM -0500, Neal Gompa wrote:
> On Tue, Mar 2, 2021 at 4:08 PM Daniel Kiper <daniel.kiper@oracle.com> wrote:
> >
> > Hi Adrian,
> >
> > On Tue, Mar 02, 2021 at 08:37:14PM +0100, John Paul Adrian Glaubitz wrote:
> > > Hi Daniel!
> > >
> > > On 3/2/21 7:00 PM, Daniel Kiper wrote:
> > > > The BootHole vulnerability [1][2] announced last year encouraged many people to
> > > > take a closer look at the security of boot process in general and the GRUB
> > > > bootloader in particular. Due to that, during past few months we were getting
> > > > reports of, and also discovering various security flaws in the GRUB ourselves.
> > > > You can find the list of most severe ones which got CVEs assigned at the end of
> > > > this message. The patch bundle fixing all these issues in the upstream GRUB
> > > > contains 117 patches.
> > >
> > > Huge thanks and kudos to everyone involved fixing all these vulnerabilities!
> > >
> > > Given the amount of patches, wouldn't it make sense to push an RC candidate
> > > for 2.06 in the near future so that distributions can start shipping the pre-
> > > release and avoiding to carry this large amount of patches?
> >
> > I am planning to cut 2.06-rc1 in matter of days...
> >
>
> Any status update on this? The delta between 2.04 and HEAD is huge,
> and I'd rather have a release to work from now...

WIP, expect rc1 by the end of this week...

> 真実はいつも一つ！/ Always, there's only one truth!

Hmmm... Interesting... :-)

Daniel


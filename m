Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8iSu-0006N6-IT
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2023 10:24:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q8iSs-0006Mo-Gs
 for grub-devel@gnu.org; Mon, 12 Jun 2023 10:24:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q8iSq-00059d-9M
 for grub-devel@gnu.org; Mon, 12 Jun 2023 10:24:14 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56126 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2191923AbjFLOYF (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 12 Jun 2023 16:24:05 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 12 Jun 2023 16:24:04 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Kees Cook <keescook@chromium.org>
Cc: Julian Andres Klode <julian.klode@canonical.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] osdep/linux: Fix md array device enumeration
Message-ID: <20230612142404.wvns6fuc2akre6pj@tomti.i.net-space.pl>
References: <20230606161020.2337550-1-julian.klode@canonical.com>
 <20230606161527.wlq4bhz7kg3qabpy@jak-t14-g3>
 <20230606170926.7lawabajepyppt7v@tomti.i.net-space.pl>
 <20230606172657.574yzsfgsq624k4i@jak-t14-g3>
 <CAGXu5jJDVM-68ApeaKuGt3Phxxi=OwrqgAaz=_DKjP-JUci4Lw@mail.gmail.com>
 <20230607133924.4w6a3qietjlmnzdt@tomti.i.net-space.pl>
 <202306071432.A5D6F42@keescook>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <202306071432.A5D6F42@keescook>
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
X-List-Received-Date: Mon, 12 Jun 2023 14:24:14 -0000

On Wed, Jun 07, 2023 at 02:33:35PM -0700, Kees Cook wrote:
> On Wed, Jun 07, 2023 at 03:39:24PM +0200, Daniel Kiper wrote:
> > On Tue, Jun 06, 2023 at 11:02:31AM -0700, Kees Cook wrote:
> > > On Tue, Jun 6, 2023 at 10:27 AM Julian Andres Klode
> > > <julian.klode@canonical.com> wrote:
> > > >
> > > > On Tue, Jun 06, 2023 at 07:09:26PM +0200, Daniel Kiper wrote:
> > > > > On Tue, Jun 06, 2023 at 06:15:27PM +0200, Julian Andres Klode wrote:
> > > > > > On Tue, Jun 06, 2023 at 06:10:21PM +0200, Julian Andres Klode wrote:
> > > > > [...]
> > > > > This patch is in upstream as commit c39f27cd6 (osdep/linux: Fix md array
> > > > > device enumeration).
> > >
> > > Oh good. I really thought it had landed already, so thanks for
> > > checking. I got worried this morning when I saw the email to
> > > grub-devel. :P "Wasn't that fixed already?" :) But thank you for
> > > making sure it hadn't gotten lost! Is there a way to close the tracker
> > > item for it?
> >
> > I think you should be able to do that.
>
> Ah-ha, yes, I've closed it now. :)
> https://salsa.debian.org/grub-team/grub/-/merge_requests/23

Cool! Thanks a lot!

> > > > [...]
> > > > > I realized right now that MD_MAX_DISKS defined in commit c39f27cd6
> > > > > (osdep/linux: Fix md array device enumeration) is not in sync with
> > > > > commit 2a5e3c1f2 (disk/diskfilter: Don't make a RAID array with more
> > > > > than 1024 disks). I think we should sync both numbers down to 1024...
> > > >
> > > > +1
> > >
> > > Yeah, seems reasonable, though as I hinted in the original patch, this
> > > number appeared to have been arbitrarily chosen by mdadm at the time.
> >
> > OK, we will bump it to 4096 as well.
>
> Yeah, I think _technically_ it can be higher than 1024, though ... I
> struggle to imagine this for a boot device. ;)

Yeah, same here... :-)

Daniel


Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pXS7t-0004JB-Rt
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2023 14:28:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pXS7r-0004HU-Gn
 for grub-devel@gnu.org; Wed, 01 Mar 2023 14:28:31 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pXS7p-0001pn-Ks
 for grub-devel@gnu.org; Wed, 01 Mar 2023 14:28:31 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46542 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2178907AbjCAT2E (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 1 Mar 2023 20:28:04 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 1 Mar 2023 20:27:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, 'Hernan Gatta ' <hegatta@linux.microsoft.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 Daniel Axtens <dja@axtens.net>, rashmica.g@gmail.com,
 alastair@d-silva.org, nayna@linux.ibm.com, sudhakar@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH 00/14] Automatic Disk Unlock with TPM2
Message-ID: <20230301192758.gpwyauwgrmicp3un@tomti.i.net-space.pl>
References: <20230222070054.5122-1-glin@suse.com>
 <20230228173922.2wmyvq4pf67gxvly@tomti.i.net-space.pl>
 <20230301071614.kgahbwkd2mfw3jyh@GaryLaptop>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230301071614.kgahbwkd2mfw3jyh@GaryLaptop>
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
X-List-Received-Date: Wed, 01 Mar 2023 19:28:31 -0000

Adding folks involved in appended signature secure boot support development...

On Wed, Mar 01, 2023 at 03:16:14PM +0800, Gary Lin via Grub-devel wrote:
> On Tue, Feb 28, 2023 at 06:39:22PM +0100, Daniel Kiper wrote:
> > On Wed, Feb 22, 2023 at 03:00:40PM +0800, Gary Lin via Grub-devel wrote:
> > > The patch series "Automatic TPM Disk Unlock" posted by Hernan Gatta
> > > introduces the key protector framework and TPM2 stack to GRUB2, and it's
> > > a useful feature for the systems to implement full disk encryption.
> > > However, it seems the development was stalled for a while, and I'd like
> > > to push it forward.
> >
> > Thank you for updating this patch set. Certainly I want to have it in
> > the GRUB upstream. Sadly I cannot consider this as a 2.12 release
> > material. So, I will not review these patches immediately due to
> > their low priority. Though I have a few comments below...
> >
> I see.

Thank you!

> > > Patch 1~5 are Hernan Gatta's patch series(*) with a few modifications:
> > > - Converting 8 spaces into 1 tab
> > > - Merging the minor build fix from Michael Chang
> > >   - Replacing "lu" with "PRIuGRUB_SIZE" for grub_dprintf
> > >   - Adding "enable = efi" to the tpm2 module in grub-core/Makefile.core.def
> > > - Rebasing "cryptodisk: Support key protectors" to the git master
> >
> > Thank you for doing all of this!
> >
> > > To minimize the changes to Patch 1~5, the follow-up fixes (Patch 6~14)
> > > from my colleagues and me are committed separately. Those patches fix
> > > the problems we found while testing the original patchset.
> >
> > Please merge all patches after #5 into original patch series and add
> > your and your colleagues SOBs to relevant patches.
> >
> Will merge those patchs in V2.

Cool! Thank you!

> > And of course take into account James comments...
> >
> I'm evaluating the effort to adopt the TPM 2.0 key file format. However,
> the libtasn1 patches (*) are still not merged, and it's probably not
> practical to implement my own asn1 parser. It'd be nice if the libtasn1
> patches could be merged soon.

I cannot see any reason to not make libtasn1 patches part of this
series. And potentially this series could be merged earlier because it
is smaller one. Anyway, please coordinate this with folks working on
appended signature...

Daniel


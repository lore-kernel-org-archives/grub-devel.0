Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP339-0006FD-Mq
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 10:32:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58416)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oP32o-0006Bs-Sw
 for grub-devel@gnu.org; Fri, 19 Aug 2022 10:32:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:53229)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oP32k-0004WN-Bd
 for grub-devel@gnu.org; Fri, 19 Aug 2022 10:32:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36082 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2150996AbiHSO2g (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 19 Aug 2022 16:28:36 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 19 Aug 2022 16:28:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mauricio Faria de Oliveira <mfo@canonical.com>
Cc: grub-devel@gnu.org,
	Peter =?iso-8859-1?Q?Gro=DFe?= <pegro@friiks.de>
Subject: Re: [PATCH 0/2] templates/linux_xen: Properly handle multiple initrd
 files
Message-ID: <20220819142833.cgvuau2xjq6ax5yi@tomti.i.net-space.pl>
References: <20220811191014.139882-1-mfo@canonical.com>
 <67aeb4bf-36dd-a775-4b15-c6aaf14eee06@suse.com>
 <CAO9xwp2A=929D+NS2kixXfwh_zOyYnzB5fGbC+vFyqpW34ch9g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9xwp2A=929D+NS2kixXfwh_zOyYnzB5fGbC+vFyqpW34ch9g@mail.gmail.com>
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
X-List-Received-Date: Fri, 19 Aug 2022 14:32:30 -0000

On Wed, Aug 17, 2022 at 06:08:12PM -0300, Mauricio Faria de Oliveira wrote:
> [removing xen-devel and Juergen Gross]
>
> Hi Daniel,
>
> On Fri, Aug 12, 2022 at 3:05 AM Juergen Gross <jgross@suse.com> wrote:
> >
> > On 11.08.22 21:10, Mauricio Faria de Oliveira wrote:
> > > Adding the xen-devel list as requested in grub-devel [0]:
> > >
> > > On Thu, Aug 11, 2022 at 1:51 PM Daniel Kiper <dkiper@net-space.pl> wrote:
> > >> In general patches LGTM. However, I would prefer to hear an opinion from Xen
> > >> folks too. So, please repost the patch set and add xen-devel@lists.xenproject.org
> > >> to the list of recipients.
> > >
> > > [0] https://lists.gnu.org/archive/html/grub-devel/2022-08/msg00115.html
> [snip]
> >
> > For both patches:
> >
> > Acked-by: Juergen Gross <jgross@suse.com>
> >
> >
> > Juergen
>
> Just following up on this patchset, now that it's been Acked-by in
> xen-devel, as you requested.

Thank you for doing that!

For both patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel


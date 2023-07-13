Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qK0s3-0005t4-7l
	for mharc-grub-devel@gnu.org; Thu, 13 Jul 2023 14:16:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qK0rt-0005oD-VH
 for grub-devel@gnu.org; Thu, 13 Jul 2023 14:16:46 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qK0rs-00025P-LC
 for grub-devel@gnu.org; Thu, 13 Jul 2023 14:16:45 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34090 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2190895AbjGMSQl (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Jul 2023 20:16:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Jul 2023 20:16:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, osteffen@redhat.com
Subject: Re: [PATCH] util/grub.d/25_bli.in: fix shebang on unmerged-usr
Message-ID: <20230713181640.3zn2ygkgls74qz2s@tomti.i.net-space.pl>
References: <ZKzgz8PhpYaIArK0@dj3ntoo>
 <20230711114452.368ade5d@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230711114452.368ade5d@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Thu, 13 Jul 2023 18:16:48 -0000

On Tue, Jul 11, 2023 at 11:44:52AM -0500, Glenn Washburn wrote:
> On Mon, 10 Jul 2023 23:55:43 -0500
> Oskari Pirhonen <xxc3ncoredxx@gmail.com> wrote:
>
> > On an unmerged-usr system, grub-mkconfig errors out with the following
> > error due to /usr/bin/sh not existing:
> >
> > /usr/sbin/grub-mkconfig: /etc/grub.d/25_bli: /usr/bin/sh: bad interpreter: No such file or directory
> >
> > Use a /bin/sh shebang to fix the error as well as match the other
> > existing files.
> >
> > Signed-off-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
> > ---
> >  util/grub.d/25_bli.in | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/util/grub.d/25_bli.in b/util/grub.d/25_bli.in
> > index 6e4538716..26e27a019 100644
> > --- a/util/grub.d/25_bli.in
> > +++ b/util/grub.d/25_bli.in
> > @@ -1,4 +1,4 @@
> > -#!/usr/bin/sh
> > +#! /bin/sh
> >  set -e
> >
> >  # grub-mkconfig helper script.
>
> Reviewed-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel


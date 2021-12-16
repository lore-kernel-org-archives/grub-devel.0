Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mxr3q-0007y3-Fb
	for mharc-grub-devel@gnu.org; Thu, 16 Dec 2021 08:44:43 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43496)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mxr3m-0007wm-9h
 for grub-devel@gnu.org; Thu, 16 Dec 2021 08:44:39 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49206)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mxr3k-0008HS-Ue
 for grub-devel@gnu.org; Thu, 16 Dec 2021 08:44:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53006 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2124780AbhLPNoU (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Dec 2021 14:44:20 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Dec 2021 14:44:18 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: development@efficientek.com
Cc: grub-devel@gnu.org, Thomas Schmitt <scdbackup@gmx.net>
Subject: Re: [PATCH v2] tests: Refactor building xorriso command for iso9660
 tests
Message-ID: <20211216134418.3iftrv2i75saatje@tomti.i.net-space.pl>
References: <20211210084144.1129114-1-development@efficientek.com>
 <1912353823665839949@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1912353823665839949@scdbackup.webframe.org>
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
X-List-Received-Date: Thu, 16 Dec 2021 13:44:40 -0000

On Fri, Dec 10, 2021 at 10:03:09PM +0100, Thomas Schmitt wrote:
> Hi,
>
> On Fri, 10 Dec 2021 02:41:44 -0600, Glenn Washburn wrote:
> > The iso9660 tests test creating isos with different combinations of joliet,
> > rockridge, and iso9660 conformance level. Refactor xorriso argument
> > generation for more readability and extensibility.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> > Updates since v1:
> > * Reorder such that command line arguments are built in order, per Thomas'
> >   suggestion
> > ---
>
> Reviewed-by: Thomas Schmitt <scdbackup@gmx.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel


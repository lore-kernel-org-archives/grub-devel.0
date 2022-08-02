Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIuud-0001VF-88
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2022 12:38:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38674)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oIuub-0001U6-S7
 for grub-devel@gnu.org; Tue, 02 Aug 2022 12:38:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:51698)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oIuua-0008VS-4u
 for grub-devel@gnu.org; Tue, 02 Aug 2022 12:38:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49908 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152594AbiHBQf2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 2 Aug 2022 18:35:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 2 Aug 2022 18:35:26 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Paul Menzel <pmenzel@molgen.mpg.de>,
 Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH v3] efi: Add efitextmode command for getting/setting the
 text mode resolution
Message-ID: <20220802163526.jwaxvlelafiqbr2h@tomti.i.net-space.pl>
References: <20220722071633.1287796-1-development@efficientek.com>
 <20220802153913.t32t7dvkh4o7ssjc@tomti.i.net-space.pl>
 <20220802111805.05541e19@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220802111805.05541e19@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Tue, 02 Aug 2022 16:38:30 -0000

On Tue, Aug 02, 2022 at 11:18:05AM -0500, Glenn Washburn wrote:
> On Tue, 2 Aug 2022 17:39:13 +0200
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Fri, Jul 22, 2022 at 02:16:33AM -0500, Glenn Washburn wrote:
> > > This command is meant to behave similarly to the 'mode' command of the EFI
> > > Shell application. In addition to allowing mode selection by giving the
> > > number of columns and rows as arguments, the command allows specifying the
> > > mode number to select the mode. Also supported are the arguments "min" and
> > > "max", which set the mode to the minimum and maximum mode respectively as
> > > calculated by the columns * rows of that mode.
> > >
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >
> > I assume this patch evolved from earlier patch called "efi: Set text-mode console
> > resolution to maximum supported" [1]. If that is true I will ignore it...
>
> Yes, that patch can be ignored.

Cool! Thanks!

Daniel


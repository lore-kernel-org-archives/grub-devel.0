Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ntzyL-0005yj-Bw
	for mharc-grub-devel@gnu.org; Wed, 25 May 2022 18:59:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50796)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=Urbi=WB=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1ntzyK-0005wc-0o; Wed, 25 May 2022 18:59:20 -0400
Received: from domu-toccata.ens-lyon.fr ([140.77.166.138]:37414
 helo=sonata.ens-lyon.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=Urbi=WB=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1ntzyI-00014b-H9; Wed, 25 May 2022 18:59:19 -0400
Received: from localhost (localhost [127.0.0.1])
 by sonata.ens-lyon.org (Postfix) with ESMTP id 0A27520103;
 Thu, 26 May 2022 00:59:17 +0200 (CEST)
Received: from sonata.ens-lyon.org ([127.0.0.1])
 by localhost (sonata.ens-lyon.org [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id uvXUCOxkHXyK; Thu, 26 May 2022 00:59:17 +0200 (CEST)
Received: from begin (anantes-655-1-33-15.w83-195.abo.wanadoo.fr
 [83.195.225.15])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by sonata.ens-lyon.org (Postfix) with ESMTPSA id 07A75200FB;
 Thu, 26 May 2022 00:59:16 +0200 (CEST)
Received: from samy by begin with local (Exim 4.95)
 (envelope-from <samuel.thibault@ens-lyon.org>) id 1ntzyG-008s4L-LY;
 Thu, 26 May 2022 00:59:16 +0200
Date: Thu, 26 May 2022 00:59:16 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, bug-hurd@gnu.org
Subject: Re: [PATCH] hurd: Use part: qualifier
Message-ID: <20220525225916.gliji5jyxbuxgkdo@begin>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
 bug-hurd@gnu.org
References: <20220226115118.ndxy6wbjs35vfx32@begin>
 <20220517144345.svtim7s7ldnxane4@tomti.i.net-space.pl>
 <20220525125638.es6qupxojtpy2yv6@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220525125638.es6qupxojtpy2yv6@tomti.i.net-space.pl>
Organization: I am not organized
User-Agent: NeoMutt/20170609 (1.8.3)
Received-SPF: pass client-ip=140.77.166.138;
 envelope-from=SRS0=Urbi=WB=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org;
 helo=sonata.ens-lyon.org
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 25 May 2022 22:59:20 -0000

Daniel Kiper, le mer. 25 mai 2022 14:56:38 +0200, a ecrit:
> On Tue, May 17, 2022 at 04:43:45PM +0200, Daniel Kiper wrote:
> > On Sat, Feb 26, 2022 at 12:51:18PM +0100, Samuel Thibault wrote:
> > > When using userland drivers such as rumpdisk, we'd rather make ext2fs use
> > > parted-based libstore partitioning support. That can be used for kernelland
> > > drivers as well, so we can just make grub always use the part: qualifier to
> > > switch ext2fs to it.
> > >
> > > grub_util_find_hurd_root_device then has to understand this syntax and translate
> > > it into the /dev/ entry name.
> > >
> > > Signed-off-by: Samuel Thibault <samuel.thibault@ens-lyon.org>
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> Sadly this patch does not apply. I suppose it conflicts with "hurd:
> Support device entries with @/dev/disk: qualifier" patch which I pushed
> into master.

Indeed, the "part:" patch was based on an earlier version of that patch.
I have now sent an updated patch.

Samuel


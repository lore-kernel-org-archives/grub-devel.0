Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCJfL-0002NL-DK
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2023 08:43:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qCJfJ-0002Md-HO
 for grub-devel@gnu.org; Thu, 22 Jun 2023 08:43:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qCJfH-0001Gp-Ri
 for grub-devel@gnu.org; Thu, 22 Jun 2023 08:43:57 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48704 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2141381AbjFVMnw (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 Jun 2023 14:43:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 Jun 2023 14:43:51 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gerd Hoffmann <kraxel@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Julian Andres Klode <julian.klode@canonical.com>
Subject: Re: [PATCH v2 2/2] grub-emu: Add SDL2 support
Message-ID: <20230622124351.l2qd77eygoxy6rqq@tomti.i.net-space.pl>
References: <20230621131414.2952851-1-julian.klode@canonical.com>
 <20230621131414.2952851-3-julian.klode@canonical.com>
 <n3bf7u365acx5j7web7jvuhjuzq3iphnmw27erepttlpzy2fbl@mefgctjeyahq>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <n3bf7u365acx5j7web7jvuhjuzq3iphnmw27erepttlpzy2fbl@mefgctjeyahq>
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
X-List-Received-Date: Thu, 22 Jun 2023 12:43:57 -0000

On Wed, Jun 21, 2023 at 03:49:20PM +0200, Gerd Hoffmann wrote:
> On Wed, Jun 21, 2023 at 03:14:17PM +0200, Julian Andres Klode wrote:
> > So all we did with the surface in SDL1 was split into window,
> > surface, renderer, and texture. Instead of drawing into the
> > surface and then flipping, you build your pixels, then update
> > a texture, and then copy the texture to the renderer.
> >
> > Here we use an empty RGB surface to hold our Pixels, which enables
> > us to keep most of the code the same. The SDL1 code has been adjusted
> > to refer to `surface` instead of `window` when trying to access the
> > properties of the surface.
> >
> > This approaches the configuration by adding a new  --enable-grub-emu-sdl2
> > argument. If set to yes, or auto detected, it disables SDL1 support
> > automatically.
> >
> > This duplicates the `sdl` module block in Makefile.core.def which may
> > be something to be aware of, but we also don't want to build separate
> > module.
>
> I'm wondering if it makes sense to keep SDL1 support at all?
>
> SDL2 was released almost 10 years ago, I'd suggest to just do a hard
> switch from SDL1 to SDL2 instead of supporting both.

If it does not cost a lot I would support both. When it starts getting
a pain to do so we can drop SDL1 support.

Daniel


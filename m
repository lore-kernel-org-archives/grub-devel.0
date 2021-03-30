Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lRKYW-0001Qx-5p
	for mharc-grub-devel@gnu.org; Tue, 30 Mar 2021 16:01:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34870)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vincent.stehle@laposte.net>)
 id 1lRKYU-0001Ql-Fr
 for grub-devel@gnu.org; Tue, 30 Mar 2021 16:01:38 -0400
Received: from smtp-outgoing-1701.laposte.net ([160.92.124.99]:40767)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <vincent.stehle@laposte.net>)
 id 1lRKYR-0000la-LR
 for grub-devel@gnu.org; Tue, 30 Mar 2021 16:01:38 -0400
X-mail-filterd: {"version":"1.2.2", "queueID":"4F90h432GFzPjdP",
 "contextId":"a56b176e-093d-456b-b905-dee26bb937ae"}
Received: from outgoing-mail.laposte.net (localhost.localdomain [127.0.0.1])
 by mlpnf0117.laposte.net (SMTP Server) with ESMTP id 4F90h432GFzPjdP;
 Tue, 30 Mar 2021 22:01:24 +0200 (CEST)
X-mail-filterd: {"version":"1.2.2", "queueID":"4F90h364fZzPjdK",
 "contextId":"1926e901-3e7d-4027-a64e-8e5c2c2cc48c"}
X-lpn-mailing: LEGIT
X-lpn-spamrating: 36
X-lpn-spamlevel: not-spam
X-lpn-spamcause: OK,
 (-100)(0000)gggruggvucftvghtrhhoucdtuddrgeduledrudeitddgudeghecutefuodetggdotefrodftvfcurfhrohhfihhlvgemucfntefrqffuvffgpdfqfgfvpdggtfgfnhhsuhgsshgtrhhisggvnecuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenucfjughrpeffhffvuffkfhggtggujgesthdttddttddtvdenucfhrhhomhepgghinhgtvghnthcuufhtvghhlhoruceovhhinhgtvghnthdrshhtvghhlhgvsehlrghpohhsthgvrdhnvghtqeenucggtffrrghtthgvrhhnpeelvdegveegieejudelieehteffjeffieeffeeileehhfetffdvveeljeevveejieenucfkphepkeekrdduvddurddugeelrdegleenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhephhgvlhhopehrohhmuhgrlhgurdgsvghrghgvrhhivgdpihhnvghtpeekkedruddvuddrudegledrgeelpdhmrghilhhfrhhomhepvhhinhgtvghnthdrshhtvghhlhgvsehlrghpohhsthgvrdhnvghtpdhrtghpthhtohepghhrrghnthdrlhhikhgvlhihsegrrhhmrdgtohhmpdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdhrtghpthhtohepughkihhpvghrsehnvghtqdhsphgrtggvrdhplhdprhgtphhtthhopehlvghifhesnhhuvhhirghinhgtrdgtohhmpdhrtghpthhtohepphhjohhnvghssehrvgguhhgrthdrtghomh
Received: from romuald.bergerie (unknown [88.121.149.49])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by mlpnf0117.laposte.net (SMTP Server) with ESMTPSA id 4F90h364fZzPjdK;
 Tue, 30 Mar 2021 22:01:23 +0200 (CEST)
Received: by romuald.bergerie (Postfix, from userid 1000)
 id 561A5402607C; Tue, 30 Mar 2021 22:01:23 +0200 (CEST)
Date: Tue, 30 Mar 2021 22:01:23 +0200
From: Vincent =?iso-8859-1?Q?Stehl=E9?= <vincent.stehle@laposte.net>
To: Leif Lindholm <leif@nuviainc.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
 Grant Likely <grant.likely@arm.com>, Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH] arm/efi: fix ram base detection
Message-ID: <YGODk/UWCg5JJvBR@romuald.bergerie>
Mail-Followup-To: Leif Lindholm <leif@nuviainc.com>,
 Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
 Grant Likely <grant.likely@arm.com>,
 Peter Jones <pjones@redhat.com>
References: <20210312165455.22346-1-vincent.stehle@laposte.net>
 <20210322160015.sfpzc52twysubybe@tomti.i.net-space.pl>
 <20210322182851.GY1664@vanye>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210322182851.GY1664@vanye>
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=laposte.net; s=lpn-wlmd;
 t=1617134485; bh=0C5PPog9yKXgoT8PGXlesYpoCgVX1r8dhAhhJXRvA60=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
 b=SPZ9RoG7OVEIiEZsNNmqlLIYwY8Hy3CPwmTlK5Stm/p5Z87E+1zff4qIW3B14RGtX4elUo5uQk3QW2Be/KOQHxiIu1z+GXYabiHK5FYJTPN9TGcn0Ca66/3kKB0dBEoz+ienUd8ugSlWZ553Mm/tsiSs/mwiFCgo9xw6kk01xt4jo1qY6t3tl24PgOO7XXHt+dYuCOKIFMs9Btz8cNXZRAjLXWMZfJnEClxOfJuSMFrSDjsUcvsSlE4Nd4CL+MnjUTT9BCBoIk03m7VQEF+G5zpUud0XY1EpFUPVWbn9NzdgeW2agT40+zX53xrVtrgUoqqCDELxDgkii9g+aqUB8w==;
Received-SPF: pass client-ip=160.92.124.99;
 envelope-from=vincent.stehle@laposte.net; helo=smtp-outgoing-1701.laposte.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 30 Mar 2021 20:01:38 -0000

On Mon, Mar 22, 2021 at 06:28:51PM +0000, Leif Lindholm wrote:
..
> > > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > > index 0cdb063bb..abf8772bc 100644
> > > --- a/grub-core/kern/efi/mm.c
> > > +++ b/grub-core/kern/efi/mm.c
> > > @@ -677,7 +677,8 @@ grub_efi_get_ram_base(grub_addr_t *base_addr)
> > >    for (desc = memory_map, *base_addr = GRUB_EFI_MAX_USABLE_ADDRESS;
> > >         (grub_addr_t) desc < ((grub_addr_t) memory_map + memory_map_size);
> > >         desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
> > > -    if (desc->attribute & GRUB_EFI_MEMORY_WB)
> > > +    if (desc->type == GRUB_EFI_CONVENTIONAL_MEMORY &&
> > > +        desc->attribute & GRUB_EFI_MEMORY_WB)
> 
> Can we safely assume we don't also need to check against
> GRUB_EFI_PERSISTENT_MEMORY? If so, this is fine.

Hi Leif,

Thanks for the review.

This is a good question about persistent memory; I don't know if we should
check it or not.

I am "fighting" with qemu to add an nvdimm above or below the first normal
memory region to see how this behaves. I will let you know when I have
succeeded.

Best regards,
Vincent.


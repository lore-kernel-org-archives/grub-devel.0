Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qByDB-0001Az-KA
	for mharc-grub-devel@gnu.org; Wed, 21 Jun 2023 09:49:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1qByD9-00016l-TM
 for grub-devel@gnu.org; Wed, 21 Jun 2023 09:49:27 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1qByD8-0001Ee-1X
 for grub-devel@gnu.org; Wed, 21 Jun 2023 09:49:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1687355364;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QlUboH3uws0VvQJ6t71zyCKNGIUCCYdRPGi23cqi9MU=;
 b=I1rpqyTtzU1H7A0cAeCFt2cT5ydGF0Ef88+jXRi9ofDjjg0C5pBieLBNp4VuIZIDxVyJDY
 xyU3R6WZgZIISOrbtU2VXurSGrhamt09Gthy1HiRNmZ3ySXMEh9Gv7KO5V+ux2k25NBRm2
 AS9/7kooFEHPnl54L0kCEdfUABC9iS0=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-15-o4QPMpLyO5Oan1zh25VS-A-1; Wed, 21 Jun 2023 09:49:23 -0400
X-MC-Unique: o4QPMpLyO5Oan1zh25VS-A-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
 [10.11.54.3])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id A2FD3104458C;
 Wed, 21 Jun 2023 13:49:22 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.192.126])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 5B5FE112132C;
 Wed, 21 Jun 2023 13:49:22 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id E83AD1800381; Wed, 21 Jun 2023 15:49:20 +0200 (CEST)
Date: Wed, 21 Jun 2023 15:49:20 +0200
From: Gerd Hoffmann <kraxel@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Julian Andres Klode <julian.klode@canonical.com>
Subject: Re: [PATCH v2 2/2] grub-emu: Add SDL2 support
Message-ID: <n3bf7u365acx5j7web7jvuhjuzq3iphnmw27erepttlpzy2fbl@mefgctjeyahq>
References: <20230621131414.2952851-1-julian.klode@canonical.com>
 <20230621131414.2952851-3-julian.klode@canonical.com>
MIME-Version: 1.0
In-Reply-To: <20230621131414.2952851-3-julian.klode@canonical.com>
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.3
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 21 Jun 2023 13:49:28 -0000

On Wed, Jun 21, 2023 at 03:14:17PM +0200, Julian Andres Klode wrote:
> So all we did with the surface in SDL1 was split into window,
> surface, renderer, and texture. Instead of drawing into the
> surface and then flipping, you build your pixels, then update
> a texture, and then copy the texture to the renderer.
> 
> Here we use an empty RGB surface to hold our Pixels, which enables
> us to keep most of the code the same. The SDL1 code has been adjusted
> to refer to `surface` instead of `window` when trying to access the
> properties of the surface.
> 
> This approaches the configuration by adding a new  --enable-grub-emu-sdl2
> argument. If set to yes, or auto detected, it disables SDL1 support
> automatically.
> 
> This duplicates the `sdl` module block in Makefile.core.def which may
> be something to be aware of, but we also don't want to build separate
> module.

I'm wondering if it makes sense to keep SDL1 support at all?

SDL2 was released almost 10 years ago, I'd suggest to just do a hard
switch from SDL1 to SDL2 instead of supporting both.

take care,
  Gerd



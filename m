Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oiAvX-0002rp-Ak
	for mharc-grub-devel@gnu.org; Tue, 11 Oct 2022 04:47:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53786)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1oiAvW-0002oS-38
 for grub-devel@gnu.org; Tue, 11 Oct 2022 04:47:50 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:52636)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1oiAvS-0000sq-8w
 for grub-devel@gnu.org; Tue, 11 Oct 2022 04:47:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1665478064;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=bdNEFNMu3U35OPrUASk5+gzfpffD5H3M4IjHX2+MikQ=;
 b=B2726xdkLDz3lqg/DySNDxcoGKkbwLoyBID/WGmaaOfYzUB1FB13JI0vG17DG/QOpMQ5Pd
 qnaw2b9k+7djAhwR28mhB4eI8WnSU7dRAHtBgMzCT/9CqwbGqi0lzla3L/tsqXELPCPHRM
 mvavw4qa2WYVbSliXFFo8MTAbAhwgCQ=
Received: from mimecast-mx02.redhat.com (mx3-rdu2.redhat.com
 [66.187.233.73]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-439-GRX81TAfM-uJ3vsXyz6sSg-1; Tue, 11 Oct 2022 04:47:43 -0400
X-MC-Unique: GRX81TAfM-uJ3vsXyz6sSg-1
Received: from smtp.corp.redhat.com (int-mx10.intmail.prod.int.rdu2.redhat.com
 [10.11.54.10])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 1B4893C30504
 for <grub-devel@gnu.org>; Tue, 11 Oct 2022 08:47:43 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.195.183])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id D8776535D4A
 for <grub-devel@gnu.org>; Tue, 11 Oct 2022 08:47:42 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id AE3371800082; Tue, 11 Oct 2022 10:47:35 +0200 (CEST)
Date: Tue, 11 Oct 2022 10:47:35 +0200
From: Gerd Hoffmann <kraxel@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] efi/chainloader: fix device path handed to loaded image
Message-ID: <20221011084735.rujuwognt6icgio3@sirius.home.kraxel.org>
References: <CA+bRGFrwT4nBvghC9J2=iua8LH6d=pfqjfCkfMNSEtDsgPvGyw@mail.gmail.com>
 <CA+bRGFoNcczZhKyOWmi-yAkj9=4w-gQxa7euNwo0+dEuuxQnbg@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CA+bRGFoNcczZhKyOWmi-yAkj9=4w-gQxa7euNwo0+dEuuxQnbg@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.10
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
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 11 Oct 2022 08:47:50 -0000

On Sun, Oct 02, 2022 at 05:18:05PM +0200, Oliver Steffen wrote:
> According to UEFI Specification Version 2.9, Section 10.3.5
> multiple File nodes are allowed in the path.  So this is not really
> a bug.

Even though the uefi specification allows using multiple File nodes
actually doing so looks pointless to me.  We have extra code just to
do the split, for no obvious reason ...

So maybe apply the patch nevertheless?

take care,
  Gerd



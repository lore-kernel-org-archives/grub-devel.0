Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pxSzs-000665-DX
	for mharc-grub-devel@gnu.org; Fri, 12 May 2023 09:39:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1pxSzp-00065d-Lo
 for grub-devel@gnu.org; Fri, 12 May 2023 09:39:45 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1pxSzo-00030C-9O
 for grub-devel@gnu.org; Fri, 12 May 2023 09:39:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1683898782;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=+WhuvGZMZ+ALLT0qX62g8+oOy9qvPVBOc8ay4I0Zrh0=;
 b=WGNdjg+JPJIV3T2IqOzcPEdzRrhViEYEQItESQXBYglN+RQaqwWvUEMa8piQRCGOt3iL5a
 NTOFQ/swzxfUI+Up7JABA7OzLBGwz/OdQZQa/rmiQEh2P5s6PKMlac7Bx0hMM6bw0Rlz4A
 +wPIAkp0n+j7umwxzfsNO+PzLr7Kt8Q=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-572-V4ouU1QsMeWkZ1G0QsGymQ-1; Fri, 12 May 2023 09:39:37 -0400
X-MC-Unique: V4ouU1QsMeWkZ1G0QsGymQ-1
Received: from smtp.corp.redhat.com (int-mx10.intmail.prod.int.rdu2.redhat.com
 [10.11.54.10])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 31E4185C064;
 Fri, 12 May 2023 13:39:37 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.192.22])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id A13E4492C13;
 Fri, 12 May 2023 13:39:36 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 08B2C18003AB; Fri, 12 May 2023 15:39:35 +0200 (CEST)
Date: Fri, 12 May 2023 15:39:35 +0200
From: Gerd Hoffmann <kraxel@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: matoro <matoro_mailinglist_grub-devel@matoro.tk>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, dkiper@net-space.pl
Subject: Re: [PATCH v2 1/6] ia64: Remove support
Message-ID: <zl3ovx2tq4mdgljsmjadmutaifdkolrxsm4rsubiw3lib4nmjw@nuv43m6g6xfa>
References: <20230511120640.3518732-1-ardb@kernel.org>
 <20230511120640.3518732-2-ardb@kernel.org>
 <8b8ef9b94cb8ce54e24bb2d1954fa35af11636f4.camel@physik.fu-berlin.de>
 <CAMj1kXGTh531PL4sexOC2ERV=rAd=XBHc9fBdA0ZZq_6rVyPdA@mail.gmail.com>
 <d875f33881a025ad967fbbbe97db52c8504a4e52.camel@physik.fu-berlin.de>
 <CAMj1kXEy7d3WxP9ExR5puaVk0V9b7i9ezFY8QXBJEQnj-1PVEg@mail.gmail.com>
 <d76516a8f3e4191037f67dff04cb1e26@matoro.tk>
 <CAMj1kXFsy0afqfgmnnvEV7AdSQd+K39ZxUeU3s73BqEeqg5d1g@mail.gmail.com>
 <2f3e998ba06810836057a8f3979cf9e6@matoro.tk>
 <CAMj1kXGQ5R2eVL5cmLEj3SyWajOsoFw-kAP+DrV=gBUDYgQWMQ@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAMj1kXGQ5R2eVL5cmLEj3SyWajOsoFw-kAP+DrV=gBUDYgQWMQ@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.10
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 12 May 2023 13:39:46 -0000

  Hi,

> - we decide that GRUB 2.xx (whichever was the most recent release at
> the time of the decision) is good enough to boot Linux on ia64 for the
> remaining life time of the architecture, and remove it from the GRUB
> tree.

That looks like the most reasonable option to me.

Note that ia64 firmware development is dead, upstream edk2 dropped ia64
support years ago.  All the efi changes in the pipeline are not relevant
for ia64.

take care,
  Gerd



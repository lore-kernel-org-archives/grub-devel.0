Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1khKRk-0001LM-5I
	for mharc-grub-devel@gnu.org; Mon, 23 Nov 2020 17:36:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:52754)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dwagenknecht@emlix.com>)
 id 1khKRh-0001Kz-97
 for grub-devel@gnu.org; Mon, 23 Nov 2020 17:36:29 -0500
Received: from mx1.emlix.com ([136.243.223.33]:44484)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dwagenknecht@emlix.com>)
 id 1khKRf-00068J-6S
 for grub-devel@gnu.org; Mon, 23 Nov 2020 17:36:28 -0500
Received: from mailer.emlix.com (p5098be52.dip0.t-ipconnect.de [80.152.190.82])
 (using TLSv1.2 with cipher ADH-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by mx1.emlix.com (Postfix) with ESMTPS id E70495FC95;
 Mon, 23 Nov 2020 23:36:24 +0100 (CET)
Message-ID: <09c73ba961ad1574f6fe061c441ab9f59389ec91.camel@emlix.com>
Subject: Re: [PATCH] search: Support searching for GPT partition label with
 --part-label
From: Daniel Wagenknecht <dwagenknecht@emlix.com>
To: Dmitry <reagentoo@gmail.com>, The development of GNU GRUB
 <grub-devel@gnu.org>
Date: Mon, 23 Nov 2020 23:36:24 +0100
In-Reply-To: <CABqXoSfft-Zfo2vrGzJrPu+TWtuXHGKdxG4xWYECW+RZ1tz8Wg@mail.gmail.com>
References: <20201123210405.97249-1-dwagenknecht@emlix.com>
 <CABqXoSfft-Zfo2vrGzJrPu+TWtuXHGKdxG4xWYECW+RZ1tz8Wg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.36.4-0ubuntu1 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=136.243.223.33;
 envelope-from=dwagenknecht@emlix.com; helo=mx1.emlix.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 23 Nov 2020 22:36:29 -0000

Hi,

> Previous related/similar patch
> > https://lists.gnu.org/archive/html/grub-devel/2020-11/msg00011.html
thanks! I saw that one and adapted my patch to mostly match that one,
so it can be rebased and maybe unified like done for the search
functions for fs_label/fs_uuid.

I'd be interested in feedback on where the get_utf8 helper function
should go. It is copied without modification from grub-core/fs/ntfs.c.

Daniel Wagenknecht




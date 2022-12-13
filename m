Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p58vV-0004LH-JK
	for mharc-grub-devel@gnu.org; Tue, 13 Dec 2022 12:18:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p58vM-0004Im-DP
 for grub-devel@gnu.org; Tue, 13 Dec 2022 12:18:44 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p58vJ-0002Tf-3T
 for grub-devel@gnu.org; Tue, 13 Dec 2022 12:18:36 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46998 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2169645AbiLMRO0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 13 Dec 2022 18:14:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 13 Dec 2022 18:14:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "development@efficientek.com" <development@efficientek.com>,
 "ps@pks.im" <ps@pks.im>
Subject: Re: [PATCH v9] plainmount: Support plain encryption mode
Message-ID: <20221213171424.lc4drwqkumgjr4sh@tomti.i.net-space.pl>
References: <Fs7VQnJKnEhx1z52eLtBjeBOIQgil1Wria8bePH95ymrmIax9O_kioKrwjTBVNvi334dGwYDQJVKNz2zCw0l1P0Cl9gEysFsJrVxVgE9IwE=@fomin.one>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <Fs7VQnJKnEhx1z52eLtBjeBOIQgil1Wria8bePH95ymrmIax9O_kioKrwjTBVNvi334dGwYDQJVKNz2zCw0l1P0Cl9gEysFsJrVxVgE9IwE=@fomin.one>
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
X-List-Received-Date: Tue, 13 Dec 2022 17:18:44 -0000

On Sun, Dec 04, 2022 at 01:15:33PM +0000, Maxim Fomin wrote:
> From 1b3ff732fd6f5390e85373cf56ebccb61c60c259 Mon Sep 17 00:00:00 2001
> From: Maxim Fomin <maxim@fomin.one>
> Date: Sat, 3 Dec 2022 15:15:11 +0000
> Subject: [PATCH v9] plainmount: Support plain encryption mode
>
> This patch adds support for plain encryption mode (plain dm-crypt) via
> new module/command named 'plainmount'.
>
> Signed-off-by: Maxim Fomin <maxim@fomin.one>

In general Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Though I would be more than happy if you convert all memcpy() calls
which operate on strings to strcpy(). If you do that feel free to
add my RB from above to the next/last version of the patch.

> ---
> Interdiff against v8:

Thank you for this interdiff.

Daniel


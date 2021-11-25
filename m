Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mqIjE-0001qL-Er
	for mharc-grub-devel@gnu.org; Thu, 25 Nov 2021 12:40:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52418)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mqIjD-0001q9-JY
 for grub-devel@gnu.org; Thu, 25 Nov 2021 12:40:11 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:45535)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mqIjB-0008As-OG
 for grub-devel@gnu.org; Thu, 25 Nov 2021 12:40:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45810 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2122356AbhKYRkA (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 25 Nov 2021 18:40:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 25 Nov 2021 18:39:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Peter Xu <xzpeter@gmail.com>
Cc: grub-devel@gnu.org, lists@e7p.de
Subject: Re: Grub dd?
Message-ID: <20211125173958.bzoyyeu3k3vbmvpx@tomti.i.net-space.pl>
References: <82323121-3c8a-07ca-6918-ff6a65ea09b5@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <82323121-3c8a-07ca-6918-ff6a65ea09b5@gmail.com>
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
X-List-Received-Date: Thu, 25 Nov 2021 17:40:11 -0000

On Sun, Nov 21, 2021 at 11:26:24AM +0800, Peter Xu wrote:
> Hi, Grub list,
>
> I found there's no "dd" command for grub.  Is there a reason?

In general the GRUB does not support disk writes except grubenv. Though
I think we could consider addition of dd command. However, as it was
pointed out in the other email it should be disabled at least on
platforms where lockdow/UEFI Secure Boot is enforced.

Daniel


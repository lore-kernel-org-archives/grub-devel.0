Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jY9rI-0005LS-RR
	for mharc-grub-devel@gnu.org; Mon, 11 May 2020 10:56:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34932)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jY9rH-0005Gp-6Q
 for grub-devel@gnu.org; Mon, 11 May 2020 10:56:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35730)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jY9rG-0001BU-Ah
 for grub-devel@gnu.org; Mon, 11 May 2020 10:56:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50616 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1932422AbgEKO4i (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 11 May 2020 16:56:38 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 11 May 2020 16:56:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] mips/cache: Add missing nop's in delay slots
Message-ID: <20200511145633.5va3lytwfordoelo@tomti.i.net-space.pl>
References: <CAEaD8JO4n+6PrzACmtd=H4mFgWCg8t1NWoYa34+nsHdcW+U7ag@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JO4n+6PrzACmtd=H4mFgWCg8t1NWoYa34+nsHdcW+U7ag@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/11 10:23:59
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Mon, 11 May 2020 14:56:43 -0000

On Mon, Apr 27, 2020 at 05:31:46PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Lack of them causes random instructions to be  executed before the
> jump really happens.
>
> Signed-off-by: Vladimir Serbinenko <phcoder@google.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel


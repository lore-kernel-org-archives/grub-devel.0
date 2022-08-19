Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP3AV-0001Lu-Qr
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 10:40:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45740)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oP3AT-0001Lk-A6
 for grub-devel@gnu.org; Fri, 19 Aug 2022 10:40:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:53254)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oP3AR-0005WU-4K
 for grub-devel@gnu.org; Fri, 19 Aug 2022 10:40:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36102 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2155400AbiHSOgS (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 19 Aug 2022 16:36:18 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 19 Aug 2022 16:36:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: "Andrea G. Monaco" <andrea.monaco@autistici.org>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add a link to environment variables inside docs
Message-ID: <20220819143616.lstngrubsxmkijy4@tomti.i.net-space.pl>
References: <87v9c6x8s5.fsf@autistici.org>
 <20220811143807.1c18fea7@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220811143807.1c18fea7@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Fri, 19 Aug 2022 14:40:14 -0000

On Thu, Aug 11, 2022 at 02:38:07PM -0500, Glenn Washburn wrote:
> On Sat, 09 Jan 2021 19:30:34 +0100
> "Andrea G. Monaco" <andrea.monaco@autistici.org> wrote:
>
> > This is trivial, but it might save some time to beginners. Please
> > consider for insertion.
>
> Reviewed-by: Glenn Washburn <development@efficientek.com>

Huh! Somehow this fell off from my radar. Glenn, thank you for reminding
me about it. Andrea, sorry for delay.

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel


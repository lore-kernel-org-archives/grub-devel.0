Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qChN4-0000zR-H5
	for mharc-grub-devel@gnu.org; Fri, 23 Jun 2023 10:02:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qChN2-0000wT-H8
 for grub-devel@gnu.org; Fri, 23 Jun 2023 10:02:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qChN0-0005GO-N7
 for grub-devel@gnu.org; Fri, 23 Jun 2023 10:02:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53770 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2175854AbjFWOCe (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 23 Jun 2023 16:02:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 23 Jun 2023 16:02:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
Message-ID: <20230623140230.vjk7b72qe32gsi5e@tomti.i.net-space.pl>
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
 <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHfPjO_DDmgyA33+3ie97+Bw+dCSL_k7AwSsgW=etSV7AS2kNQ@mail.gmail.com>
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
X-List-Received-Date: Fri, 23 Jun 2023 14:02:40 -0000

On Thu, Jun 22, 2023 at 11:40:47AM +0200, Tobias Powalowski via Grub-devel wrote:
> Hi tackled it down to this commit:
> https://git.savannah.gnu.org/cgit/grub.git/commit/
> ?id=6a080b9cde0be5d08b71daf17a806067e32fc13f

I hope you run the GRUB with this [1] patch. If not please use the
latest upstream master. It has the patch in.

It would be nice if you could give us more information about your shim,
GRUB and kernel versions too.

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2023-06/msg00092.html


Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qHR9A-0000AR-Gf
	for mharc-grub-devel@gnu.org; Thu, 06 Jul 2023 11:43:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qHR98-000094-6a
 for grub-devel@gnu.org; Thu, 06 Jul 2023 11:43:54 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qHR96-000370-Dm
 for grub-devel@gnu.org; Thu, 06 Jul 2023 11:43:53 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53986 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188867AbjGFPnt (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 6 Jul 2023 17:43:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 6 Jul 2023 17:43:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: grub-devel@gnu.org
Subject: Re: Next Arch Linux shim_lock error with latest grub.git
Message-ID: <20230706154347.zziwfux6s2bxiarl@tomti.i.net-space.pl>
References: <9275ee01-b369-82db-0cbb-c76e8d8d7005@googlemail.com>
 <20230706135320.xpp63vlo5msbidaq@tomti.i.net-space.pl>
 <a88e69aa-6742-85e3-6596-666a7524bae6@googlemail.com>
 <20230706144911.lbmaoozufdlvwhry@tomti.i.net-space.pl>
 <f27e9862-96b6-4bc8-fd86-d665ad8203d8@googlemail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f27e9862-96b6-4bc8-fd86-d665ad8203d8@googlemail.com>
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
X-List-Received-Date: Thu, 06 Jul 2023 15:43:54 -0000

On Thu, Jul 06, 2023 at 05:00:03PM +0200, Tobias Powalowski via Grub-devel wrote:
>      Probably. If you could share with me a link to the binary/package
>      which
>      fails I could double check all symbols are in place.
>
>      Daniel
> Hi Daniel,
> https://mirror.f4st.host/archlinux/core/os/x86_64/grub-2%3A2.06.r591.g6425c12cd-1-x86_64.pkg.tar.zst

LGTM...

Daniel


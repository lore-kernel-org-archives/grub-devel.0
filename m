Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qGHBu-0000BY-DD
	for mharc-grub-devel@gnu.org; Mon, 03 Jul 2023 06:53:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qGHBs-0000BQ-Uv
 for grub-devel@gnu.org; Mon, 03 Jul 2023 06:53:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qGHBq-0001Hg-SI
 for grub-devel@gnu.org; Mon, 03 Jul 2023 06:53:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54166 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2122504AbjGCKxp (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 3 Jul 2023 12:53:45 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 3 Jul 2023 12:53:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: =?utf-8?Q?Micha=C5=82?= Grzelak <mchl.grzlk@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] configure.ac: Fix typo by adding missing $
Message-ID: <20230703105337.bgitv3uo5bdlpj6p@tomti.i.net-space.pl>
References: <20230629181103.4744-1-mchl.grzlk@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230629181103.4744-1-mchl.grzlk@gmail.com>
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
X-List-Received-Date: Mon, 03 Jul 2023 10:53:57 -0000

On Thu, Jun 29, 2023 at 08:11:04PM +0200, Michał Grzelak wrote:
> During configuration of sdl, variable enable_grub_emu_sdl is checked
> whether to throw an error message. Howerever, error could not happen
> because two unequal strings were compared. Fix this by referencing
> value of enable_grub_emu_sdl, not name.
>
> Signed-off-by: Michał Grzelak <mchl.grzlk@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel


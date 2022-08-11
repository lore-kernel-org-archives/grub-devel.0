Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMCgh-00037G-Ig
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 14:13:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53550)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oMCgf-000366-MP
 for grub-devel@gnu.org; Thu, 11 Aug 2022 14:13:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:32946)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oMCge-0001DK-9X
 for grub-devel@gnu.org; Thu, 11 Aug 2022 14:13:41 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43062 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2150644AbiHKSNg (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 11 Aug 2022 20:13:36 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 11 Aug 2022 20:13:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 1/1] Add support for grub-emu to kexec Linux menu
 entries
Message-ID: <20220811181333.mvedqzyza5dwcmrt@tomti.i.net-space.pl>
References: <20220719203934.319797-1-rharwood@redhat.com>
 <CAEaD8JNOnW20W1LYCES2b5TVyfPynfzY2fu2gbdX-_YBxerrDg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JNOnW20W1LYCES2b5TVyfPynfzY2fu2gbdX-_YBxerrDg@mail.gmail.com>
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
X-List-Received-Date: Thu, 11 Aug 2022 18:13:41 -0000

On Mon, Aug 08, 2022 at 11:43:15PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> I like it in general however I had a comment: in future GRUB could be able to
> do the same through second approach: load a constructed kexec blob with all the
> parts. This would allow to e.g. kexec FreeBSD. This didn't have to be

I do not fully understand what you mean by "load a constructed kexec blob
with all the parts". Could you elaborate on this?

Daniel


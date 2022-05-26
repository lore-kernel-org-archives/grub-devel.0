Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nuFOh-0006wI-Ob
	for mharc-grub-devel@gnu.org; Thu, 26 May 2022 11:27:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53906)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nuFOf-0006uE-Nn
 for grub-devel@gnu.org; Thu, 26 May 2022 11:27:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:41426)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nuFOe-0005NP-91
 for grub-devel@gnu.org; Thu, 26 May 2022 11:27:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34048 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2133073AbiEZP1V (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 26 May 2022 17:27:21 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 26 May 2022 17:27:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Agner <stefan@agner.ch>
Cc: grub-devel@gnu.org, xypron.glpk@gmx.de, leif@nuviainc.com
Subject: Re: [PATCH v3] efidisk: pass buffers with higher alignment
Message-ID: <20220526152718.gnoysmhnli7tvpfy@tomti.i.net-space.pl>
References: <a1824bf4790962bb3ff820fac95bf38611637cc6.1652864329.git.stefan@agner.ch>
 <c0965e06f4a5503b40f596dc2244dbdb@agner.ch>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c0965e06f4a5503b40f596dc2244dbdb@agner.ch>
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
X-List-Received-Date: Thu, 26 May 2022 15:27:33 -0000

Hey,

On Thu, May 19, 2022 at 09:36:41AM +0200, Stefan Agner wrote:
> On 2022-05-18 10:59, Stefan Agner wrote:
> > Some devices report a IoAlign value of 2, however seem to require a
> > buffer with higher alignment.
>
> After releasing Home Assistant OS 8.0 publicly, some systems still
> refuse to boot even with this patch applied. See bug reports collected
> in this issue:
> https://github.com/home-assistant/operating-system/issues/1912
>
> At least in one instance using block size alignment helped. I am going
> to change to block size aligned unconditionally, and see how that
> behaves in wider deployment.

Any updates here? I would be more than happy to get this fixed.

Daniel


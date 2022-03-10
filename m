Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSRsS-00081e-7X
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2022 18:07:24 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55022)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSRsQ-00081P-3b
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:07:22 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:51456)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSRsO-000144-Gm
 for grub-devel@gnu.org; Thu, 10 Mar 2022 18:07:21 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52950 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2135752AbiCJXHN (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Mar 2022 00:07:13 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Mar 2022 00:07:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] po: Un-transliterate the %zu format code
Message-ID: <20220310230706.zervibfng3xfxkix@tomti.i.net-space.pl>
References: <20220307181536.3671774-1-development@efficientek.com>
 <20220309161001.rnewvl6z4dvv4bbc@tomti.i.net-space.pl>
 <20220309181012.4a09d94f@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220309181012.4a09d94f@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Thu, 10 Mar 2022 23:07:22 -0000

On Wed, Mar 09, 2022 at 06:10:12PM -0600, Glenn Washburn wrote:
> On Wed, 9 Mar 2022 17:10:01 +0100
> Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Mon, Mar 07, 2022 at 12:15:36PM -0600, Glenn Washburn wrote:
> > > Commit 45bffae13 uses the %zu format specifier which has not been used in
> >
> > If you mention a commit please use the following format:
> >   commit 45bffae13 (util/resolve: Bail with error if moddep.lst file line is too long)
>
> Ok, I'm not clear if this is just for the future, or you want me to
> resend this patch. I have no problem resending.

Yes, please resend because commit message should be extended as I said below.

Daniel


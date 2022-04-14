Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nf2BY-0000Oc-3E
	for mharc-grub-devel@gnu.org; Thu, 14 Apr 2022 12:19:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49824)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nf2BX-0000NH-9K
 for grub-devel@gnu.org; Thu, 14 Apr 2022 12:19:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34712)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nf2BV-0004Hm-8h
 for grub-devel@gnu.org; Thu, 14 Apr 2022 12:19:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52434 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2130217AbiDNQSw (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Apr 2022 18:18:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Apr 2022 18:18:50 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Maxim Fomin <maxim@fomin.one>
Cc: grub-devel@gnu.org, development@efficientek.com, ps@pks.im
Subject: Re: [PATCH v2 0/1] plainmount: Support plain encryption mode.
Message-ID: <20220414161850.yqmbxankrs6fnxyb@tomti.i.net-space.pl>
References: <Q2wRNrDL80pyd-EMc4J3GdzcMw7Onb227wCvkvFNa34qAk5MA97cE0PVBmLOK1EVCFk-dM1oY_CRq6RdRUWJjqQ0nmOPXIiTi3J42j8Kyb8=@fomin.one>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <Q2wRNrDL80pyd-EMc4J3GdzcMw7Onb227wCvkvFNa34qAk5MA97cE0PVBmLOK1EVCFk-dM1oY_CRq6RdRUWJjqQ0nmOPXIiTi3J42j8Kyb8=@fomin.one>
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
X-List-Received-Date: Thu, 14 Apr 2022 16:19:07 -0000

Hi Maxim,

Adding Glenn and Patrick. I would like to hear your opinion here.

Maxim, please CC Glenn and Patrick next time.

Daniel

PS Maxim, It looks you send the patch as an cover letter. Minor
   thing but a little annoying.

On Sat, Apr 02, 2022 at 08:00:20PM +0000, Maxim Fomin wrote:
> This patch adds support for plain encryption mode (plain dm-crypt) via
> new module/command named 'plainmount'. This is the second version of the
> patch send at https://lists.gnu.org/archive/html/grub-devel/2022-01/msg00179.html.
>
> The patch was significantly rewritten. Notable changes are:
> 1. removing UUID code - UUID path can be supported by other grub tools
> (grub probe and search), thus avoiding code duplication.
>
> 2. option -p (specify password, usefull for testing) was added as an
> alternative for console interactive password prompt.
>
> 3. K/M/G offset suffix support was added - previously offsets were
> specified as 512 byte blocks.
>
> 4. removed grub_print_error() inside plainmount internal functions -
> all errors are reported when grub command exits.
>
> 5. other minor coding changes. Error handling in cryptodisk_setkey() was
> refactored in dedicated function in order to handle GPG errors uniformly.
> However, the way GPG errors are handled was not changed due to reasons
> mentioned in previous discussion. Option -Z (sector size) was renamed to
> -S. Also, unique cryptodisk UUIDs were added.
>
> Maxim Fomin (1):
>   plainmount: Support plain encryption mode.
>
>  docs/grub.texi              |  47 ++++
>  grub-core/Makefile.core.def |   5 +
>  grub-core/disk/plainmount.c | 511 ++++++++++++++++++++++++++++++++++++
>  3 files changed, 563 insertions(+)
>  create mode 100644 grub-core/disk/plainmount.c
>
> --
> 2.35.1


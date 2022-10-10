Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ohzPF-0003ip-UC
	for mharc-grub-devel@gnu.org; Mon, 10 Oct 2022 16:29:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56672)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ohzPE-0003iI-Gx
 for grub-devel@gnu.org; Mon, 10 Oct 2022 16:29:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49835)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ohzPD-0000SX-99
 for grub-devel@gnu.org; Mon, 10 Oct 2022 16:29:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58446 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152287AbiJJU3l (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 10 Oct 2022 22:29:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 10 Oct 2022 22:29:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tuan Phan <tphan@ventanamicro.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] Fix __clzsi2 logic
Message-ID: <20221010202938.zdtnqosxfffbpsnd@tomti.i.net-space.pl>
References: <20221003152600.n5gyqa3yichfapal@tomti.i.net-space.pl>
 <20221003182921.15998-1-tphan@ventanamicro.com>
 <CABYABGR-G=k02Uh48yZXL7VpHL85F9+g1b2zvw8NDDv-uFrfRA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABYABGR-G=k02Uh48yZXL7VpHL85F9+g1b2zvw8NDDv-uFrfRA@mail.gmail.com>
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
X-List-Received-Date: Mon, 10 Oct 2022 20:29:44 -0000

On Mon, Oct 10, 2022 at 09:43:20AM -0700, Tuan Phan wrote:
> On Mon, Oct 3, 2022 at 11:30 AM Tuan Phan <tphan@ventanamicro.com> wrote:
>      Fix the incorrect return value of __clzsi2 function.
>
>      Fixes: e795b90 ("RISC-V: Add libgcc helpers for clz")
>      Signed-off-by: Tuan Phan <tphan@ventanamicro.com>
>      Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>      ---
>      V2: Drop redundant brackets
>      Signed-off-by: Tuan Phan <tphan@ventanamicro.com>
>      ---
>       grub-core/kern/compiler-rt.c | 2 +-
>       1 file changed, 1 insertion(+), 1 deletion(-)
>
>      diff --git a/grub-core/kern/compiler-rt.c b/grub-core/kern/compiler-
>      rt.c
>      index 2057c2e0c..738bb8420 100644
>      --- a/grub-core/kern/compiler-rt.c
>      +++ b/grub-core/kern/compiler-rt.c
>      @@ -431,7 +431,7 @@ __clzsi2 (grub_uint32_t val)
>
>         for (; j; j >>= 1)
>           {
>      -      if ((temp = val) >> j)
>      +      if (temp = (val >> j))
>               {
>                 if (j == 1)
>                   {
>      --
>      2.25.1
>
> Hi Daniel,
> Any chances that this patch will be merged soon? 

It has been merged together with other patches last week.

Daniel


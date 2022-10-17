Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1okS8f-0004tH-0e
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2022 11:34:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57050)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1okS8a-0004me-NN
 for grub-devel@gnu.org; Mon, 17 Oct 2022 11:34:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42619)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1okS8L-0007Z4-9S
 for grub-devel@gnu.org; Mon, 17 Oct 2022 11:34:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37886 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2161985AbiJQPe1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 17 Oct 2022 17:34:27 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 17 Oct 2022 17:34:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Ross Philipson <ross.philipson@oracle.com>
Cc: Jagannathan Raman <jag.raman@oracle.com>, grub-devel@gnu.org,
 daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: Re: [PATCH 0/2] Fixes for CIDs 86750 and 396931
Message-ID: <20221017153425.3lojnia64uyw4ken@tomti.i.net-space.pl>
References: <cover.1666015159.git.jag.raman@oracle.com>
 <0b32df2f-0b3d-4d61-27ea-2b3803220846@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0b32df2f-0b3d-4d61-27ea-2b3803220846@oracle.com>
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
X-List-Received-Date: Mon, 17 Oct 2022 15:34:45 -0000

On Mon, Oct 17, 2022 at 10:37:08AM -0400, Ross Philipson wrote:
> On 10/17/22 10:04, Jagannathan Raman wrote:
> > Hi,
> >
> > This series provides fixes for CIDs 86750 and 396931.
> >
> > Kindly share your feedback.
> >
> > Thank you very much!
>
> These LGTM
>
> Reviewed-by: Ross Philipson <ross.philipson@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel


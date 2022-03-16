Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUY8j-0002mM-EH
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2022 14:12:53 -0400
Received: from eggs.gnu.org ([209.51.188.92]:60040)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nUY8i-0002kW-BQ
 for grub-devel@gnu.org; Wed, 16 Mar 2022 14:12:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58459)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nUY8g-0002vz-NN
 for grub-devel@gnu.org; Wed, 16 Mar 2022 14:12:51 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33782 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2132505AbiCPSMW (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 16 Mar 2022 19:12:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 16 Mar 2022 19:12:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v9 0/8] Update gnulib version and drop most gnulib patches
Message-ID: <20220316181220.illzypzalzcwdjvu@tomti.i.net-space.pl>
References: <20220315180545.54989-1-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220315180545.54989-1-rharwood@redhat.com>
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
X-List-Received-Date: Wed, 16 Mar 2022 18:12:52 -0000

On Tue, Mar 15, 2022 at 02:05:37PM -0400, Robbie Harwood wrote:
> This update adds two patches (dkiper's __set_errno() and my autotools warnings
> fix).  There are not changes to other patches in the series (except maybe
> things introduced by git rebase).
>
> Be well,
> --Robbie
>
> Daniel Kiper (1):
>   lib/posix_wrap/errno.h: Add __set_errno() macro
>
> Robbie Harwood (7):
>   Use visual indentation in config.h.in
>   Where present, ensure config-util.h precedes config.h
>   Drop gnulib fix-base64.patch
>   Drop gnulib no-abort.patch
>   Update gnulib version and drop most gnulib patches
>   Handle warnings introduced by updated gnulib
>   Fix various new autotools warnings

For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Thank you for patiently fixing all reported issues!

Daniel


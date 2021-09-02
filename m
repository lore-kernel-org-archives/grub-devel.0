Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLl75-0000Up-29
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 07:42:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51144)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLl71-0000QM-PM
 for grub-devel@gnu.org; Thu, 02 Sep 2021 07:42:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37123)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLl70-0005p0-4i
 for grub-devel@gnu.org; Thu, 02 Sep 2021 07:42:31 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50362 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2102098AbhIBLmZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Sep 2021 13:42:25 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Sep 2021 13:42:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Erwan Velu <e.velu@criteo.com>
Cc: Erwan Velu <erwanaliasr1@gmail.com>, grub-devel@gnu.org,
 alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: Re: [PATCH] kern/efi: Adding efi-watchdog command
Message-ID: <20210902114222.otqopynjwbnixtwp@tomti.i.net-space.pl>
References: <20210830140807.1328406-1-e.velu@criteo.com>
 <20210901162437.m3olfo74edbwxi5g@tomti.i.net-space.pl>
 <2199b508-68e8-f935-0f07-8d9dc14c869c@criteo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2199b508-68e8-f935-0f07-8d9dc14c869c@criteo.com>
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
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Sep 2021 11:42:32 -0000

On Thu, Sep 02, 2021 at 11:08:47AM +0200, Erwan Velu wrote:
> Le 01/09/2021 à 18:24, Daniel Kiper a écrit :
>
> First of all, thanks for your extensive review, I'll fix all this in a V2.

Cool!

> [...]
> > Here you should add Signed-off-by of original author.
>
> Yeah, I was wondering that but the only email I have was from his previous
> company.
>
> I have no idea what email I should use so its useful.

I thought you know where he works. So, maybe you will be able to find
his current email address too. If you find it please ask him which
address should be used in this patch. If you are not able to get his
current email address please use one from original patch.

Daniel


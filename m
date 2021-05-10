Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lg7Hv-0005rv-07
	for mharc-grub-devel@gnu.org; Mon, 10 May 2021 10:53:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42878)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lg7Hs-0005rO-Uo
 for grub-devel@gnu.org; Mon, 10 May 2021 10:53:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49630)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lg7Hr-0001Fg-HG
 for grub-devel@gnu.org; Mon, 10 May 2021 10:53:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58274 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2102596AbhEJOxc (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 10 May 2021 16:53:32 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 10 May 2021 16:53:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v3] util/mkimage: Fix wrong PE32+ section sizes for some
 arches
Message-ID: <20210510145330.usubqow37a2i4m5x@tomti.i.net-space.pl>
References: <20210427102508.1721280-1-javierm@redhat.com>
 <570ea405-341d-11ed-c5e4-ac260e48a1ef@physik.fu-berlin.de>
 <20210427153521.yey6z4rmyejiqzww@tomti.i.net-space.pl>
 <a87bf658-c93e-9e64-0688-a4dc55972c72@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a87bf658-c93e-9e64-0688-a4dc55972c72@physik.fu-berlin.de>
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
X-List-Received-Date: Mon, 10 May 2021 14:53:37 -0000

On Sun, May 09, 2021 at 03:28:53PM +0200, John Paul Adrian Glaubitz wrote:
> Hi Daniel!
>
> On 4/27/21 5:35 PM, Daniel Kiper wrote:
> >> Works on my ia64 machine.
> >>
> >> Tested-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >
> > Javier, Adrian, thank you for working patiently on this fix.
>
> Sure, no problem :-). Since this fix unbreaks grub on potentially many systems,
> could you merge the patch with higher priority?

I have just pushed this fix together with others...

Daniel


Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1olqmZ-0006ba-Tr
	for mharc-grub-devel@gnu.org; Fri, 21 Oct 2022 08:05:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olqmM-0006Yj-PY
 for grub-devel@gnu.org; Fri, 21 Oct 2022 08:05:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olqmK-0007Uc-DS
 for grub-devel@gnu.org; Fri, 21 Oct 2022 08:05:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46744 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2158906AbiJUMF2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 21 Oct 2022 14:05:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 21 Oct 2022 14:05:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, Raymund Will <rw@suse.com>,
 xxc3ncoredxx@gmail.com, John Jolly <jjolly@suse.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH v5 1/1] Add support for grub-emu to kexec Linux menu
 entries
Message-ID: <20221021120525.nizc3j23bljm3nsx@tomti.i.net-space.pl>
References: <20221019185000.74493-1-rharwood@redhat.com>
 <20221019185000.74493-2-rharwood@redhat.com>
 <20221020134130.q6b6xnph2kswxlfb@tomti.i.net-space.pl>
 <jlgzgdqti79.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <jlgzgdqti79.fsf@redhat.com>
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
X-List-Received-Date: Fri, 21 Oct 2022 12:05:45 -0000

On Thu, Oct 20, 2022 at 03:20:58PM -0400, Robbie Harwood wrote:
> Daniel Kiper <dkiper@net-space.pl> writes:
>
> > On Wed, Oct 19, 2022 at 02:50:00PM -0400, Robbie Harwood wrote:
> >
> >> diff --git a/grub-core/kern/emu/misc.c b/grub-core/kern/emu/misc.c
> >> index d0e7a107e7..521220b49d 100644
> >> --- a/grub-core/kern/emu/misc.c
> >> +++ b/grub-core/kern/emu/misc.c
> >> @@ -39,6 +39,7 @@
> >>  #include <grub/emu/misc.h>
> >>
> >>  int verbosity;
> >> +int kexecute;
> >
> > We have bool type now so I would use it here. Or at least try it does
> > not break other builds... :-)
>
> As written, it's not actually a boolean... it keeps track of how many
> times the flag has been passed, and that's how the "pass twice" behavior
> is implemented.

Ugh... Sorry, somehow I completely forgot about that thing.
Please ignore this comment then.

Daniel


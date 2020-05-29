Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jedID-0003jd-Rt
	for mharc-grub-devel@gnu.org; Fri, 29 May 2020 07:35:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46190)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jedIB-0003h7-Hn
 for grub-devel@gnu.org; Fri, 29 May 2020 07:35:15 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:51730)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jedI9-0006v9-EK
 for grub-devel@gnu.org; Fri, 29 May 2020 07:35:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45846 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1954258AbgE2LfF (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 29 May 2020 13:35:05 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 29 May 2020 13:35:01 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: Charles Duffy <charles@dyfis.net>, grub-devel@gnu.org,
 Ignat Korchagin <ignat@cloudflare.com>
Subject: Re: [PATCH REBASED] verify: search keyid in hashed signature
 subpackets
Message-ID: <20200529113501.3iq72outl5yzgtnx@tomti.i.net-space.pl>
References: <20200529030558.29851-1-dja@axtens.net>
 <CAEHm_sjeQtOKVwV13Sf1c5f5MCeeAkOdZB3nz-fKYxL1gYF-sQ@mail.gmail.com>
 <875zcf1iux.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <875zcf1iux.fsf@dja-thinkpad.axtens.net>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/29 07:35:09
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Fri, 29 May 2020 11:35:15 -0000

On Fri, May 29, 2020 at 02:10:46PM +1000, Daniel Axtens wrote:
> Charles Duffy <charles@dyfis.net> writes:
>
> > Amended the test repo to apply this patch; it applies and works-as-intended
> > on both 2.04 and current master.
> >
> > As for the DCO assertions, my portion of the contribution was implemented
> > strictly on personal time/equipment, so I'm able to to make the relevant
> > assertions in my individual capacity; amended below thusly.
>
> Awesome, me too.

Oh, nice to see that work revived...

> >> (Add further description per thread at
> >> https://lists.gnu.org/archive/html/grub-devel/2016-11/msg00073.html)
>
> I will leave doing further revisions to you - looking through the thread
> from 2016 it looks like the commit message needs more details and maybe
> some variable names and constants need to be cleaned up etc. Now that we
> have all the relevant Signed-off-bys, that should all be just a matter of
> programming. My understanding is that you should maintain all three

You mean that I have to wait for next version of it...

> S-O-Bs in the commit message for future spins, but I've never been clear
> on what order they should be in if you make further revisions.

Well, it seems to me that it depends on the project and maintainers
preference. I prefer the oldest SOB at the top. So, in this case:

  Signed-off-by: Ignat Korchagin <ignat@cloudflare.com>
  Signed-off-by: Charles Duffy <charles@dyfis.net>
  Signed-off-by: Daniel Axtens <dja@axtens.net>

Daniel


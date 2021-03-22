Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOMrh-0006Cx-W1
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 11:53:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41122)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOMrf-00069t-8s
 for grub-devel@gnu.org; Mon, 22 Mar 2021 11:53:11 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36951)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOMrb-0003CR-E1
 for grub-devel@gnu.org; Mon, 22 Mar 2021 11:53:10 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42294 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2093886AbhCVPuZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 22 Mar 2021 16:50:25 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 22 Mar 2021 16:50:22 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Darren Kenny <darren.kenny@oracle.com>, 93sam@debian.org,
 alexander.burmashev@oracle.com, chrco@microsoft.com,
 chris.coulson@canonical.com, cjwatson@debian.org,
 corsac@debian.org, cperry@redhat.com, dja@axtens.net,
 eric.snowberg@oracle.com, ilya.okomin@oracle.com,
 ivansprundel@ioactive.com, jan.setjeeilers@oracle.com,
 jaredz@redhat.com, javierm@redhat.com, jerecox@microsoft.com,
 john.haxby@oracle.com, joseph.tartaro@ioactive.com,
 julian.klode@canonical.com, kanth.ghatraju@oracle.com,
 km@mkukri.xyz, konrad.wilk@oracle.com, mario.limonciello@dell.com,
 mbenatto@redhat.com, mjg59@google.com, noamr@ssd-disclosure.com,
 nyanko@10x.moe, pfsmorigo@canonical.com, phcoder@gmail.com,
 pjones@redhat.com, rhughes@redhat.com, sajacobu@microsoft.com,
 teddy.reed@gmail.com, tf@miray.de, u.bauer@miray.de,
 xnox@ubuntu.com, grub-devel@gnu.org
Subject: Re: [SECURITY PATCH 000/117] Multiple GRUB2 vulnerabilities -
 2021/03/02 round
Message-ID: <20210322155022.3jfnwf7rwzrc2tam@tomti.i.net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <248a100b-d4ff-ec0e-e1a8-29adfb1b5820@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <248a100b-d4ff-ec0e-e1a8-29adfb1b5820@molgen.mpg.de>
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
X-List-Received-Date: Mon, 22 Mar 2021 15:53:11 -0000

On Thu, Mar 18, 2021 at 09:58:23AM +0100, Paul Menzel wrote:
> Dear Darren, dear Darren,
>
> Am 02.03.21 um 19:00 schrieb Daniel Kiper:
>
> Thank you very much for finding and fixing all these issues, and
> coordinating the publication.
>
> […]
>
> >   .../lib/gnulib-patches/fix-null-state-deref.patch  |  12 +
> >   .../gnulib-patches/fix-regcomp-uninit-token.patch  |  15 +
> >   .../gnulib-patches/fix-regexec-null-deref.patch    |  12 +
> >   .../lib/gnulib-patches/fix-uninit-structure.patch  |  11 +
> >   .../lib/gnulib-patches/fix-unused-value.patch      |  14 +
> Just a small question, if all these fixes were sent and applied upstream.

I am going to send all of these fixes upstream and bump the gnulib
version when they are applied or the issues are fixed in the other way.
Though after release. However, if you want to do it earlier go ahead.
Just keep me in the loop...

Daniel


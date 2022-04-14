Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nf1QX-0007po-FQ
	for mharc-grub-devel@gnu.org; Thu, 14 Apr 2022 11:30:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37886)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nf1QR-0007mi-Mu
 for grub-devel@gnu.org; Thu, 14 Apr 2022 11:30:30 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34652)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nf1QP-0005Jr-8s
 for grub-devel@gnu.org; Thu, 14 Apr 2022 11:30:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52400 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2135887AbiDNPaU (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Apr 2022 17:30:20 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Apr 2022 17:30:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, leif@nuviainc.com, stefanb@linux.ibm.com,
	ps@pks.im
Subject: Re: [PATCH v2 00/15] Dynamic allocation of memory regions and IBM
 vTPM v2
Message-ID: <20220414153018.7ojgxpwpgq4ii6ej@tomti.i.net-space.pl>
References: <20220328062240.878781-1-dja@axtens.net>
 <20220407144104.oau5itt3nk7fycfj@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220407144104.oau5itt3nk7fycfj@tomti.i.net-space.pl>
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
X-List-Received-Date: Thu, 14 Apr 2022 15:30:31 -0000

On Thu, Apr 07, 2022 at 04:41:04PM +0200, Daniel Kiper wrote:
> On Mon, Mar 28, 2022 at 05:22:25PM +1100, Daniel Axtens wrote:
> > Hi all,
> >
> > This is, at long last, an updated version of my series extending Patrick's
> > dynamic memory regions to ieee1275.
> >
> > Noteworthy changes:
> >
> >  - reworked debug prints as grub_dprintfs. Folded the ieee1275 ones into the
> >    ieee1275 patches.
> >
> >  - reworked the ieee1275 runtime memory claiming to be more resilient and better
> >    documented.
> >
> >  - fixed comment style and hopefully addressed all other change requests.
> >
> >  - grub will now try asking for contiguous memory and then, if that fails, for
> >    discontiguous memory - in case region merging with the discontiguous memory
> >    is sufficient to allow the eventual allocation to succeed.
>
> Patrick, all mm and EFI code got my RB. Could you test it with your
> Argon changes? If these changes pass your tests I will merge them.

Patrick, ping?

To be more precise, I am thinking about the patches up to #10.

Daniel


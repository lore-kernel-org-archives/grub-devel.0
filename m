Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jdCCZ-00049w-A8
	for mharc-grub-devel@gnu.org; Mon, 25 May 2020 08:27:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36770)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jdCCX-00047w-CB
 for grub-devel@gnu.org; Mon, 25 May 2020 08:27:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:45233)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jdCCW-0003ol-8w
 for grub-devel@gnu.org; Mon, 25 May 2020 08:27:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38196 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S334862AbgEYM1U (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 25 May 2020 14:27:20 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 25 May 2020 14:27:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif@nuviainc.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Marc Zyngier <maz@kernel.org>, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] Fix 32-bit ARM handling of the CTR register
Message-ID: <20200525122716.x552ldjgu2smluev@tomti.i.net-space.pl>
References: <20200524113248.367082-1-maz@kernel.org>
 <20200525115616.GJ1923@vanye>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200525115616.GJ1923@vanye>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/25 08:27:22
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
X-List-Received-Date: Mon, 25 May 2020 12:27:29 -0000

On Mon, May 25, 2020 at 12:56:16PM +0100, Leif Lindholm wrote:
> On Sun, May 24, 2020 at 12:32:48 +0100, Marc Zyngier wrote:
> > When booting on an ARMv8 core that implements either CTR.IDC or CTR.DIC
> > (indicating that some of the cache maintenance operations can be
> > removed when dealing with I/D-cache coherency, GRUB dies with a
> > "Unsupported cache type 0x........" message.
> >
> > This is pretty likely to happen when running in a virtual machine
> > hosted on an arm64 machine (I've triggered it on a system built around
> > a bunch of Cortex-A55 cores, which implements CTR.IDC).
> >
> > It turns out that the way GRUB deals with the CTR register is a bit
> > harsh for anything from ARMv7 onwards. The layout of the register is
> > backward compatible, meaning that nothing that gets added is allowed to
> > break earlier behaviour. In this case, ignoring IDC is completely fine,
> > and only results in unnecessary cache maintenance.
> >
> > We can thus avoid being paranoid, and align the 32bit behaviour with
> > its 64bit equivalent.
> >
> > Signed-off-by: Marc Zyngier <maz@kernel.org>
>
> This patch has the added benfit that it gets rid of a (gnu-specific)
> case range.
>
> Reviewed-by: Leif Lindholm <leif@nuviainc.com>
> Thanks!

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel


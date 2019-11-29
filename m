Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iaiTs-0008Nl-8D
	for mharc-grub-devel@gnu.org; Fri, 29 Nov 2019 10:46:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36081)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iaiTo-0008H9-UF
 for grub-devel@gnu.org; Fri, 29 Nov 2019 10:46:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iaiTl-0007c8-VN
 for grub-devel@gnu.org; Fri, 29 Nov 2019 10:46:46 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:55751)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iaiTl-0007Tv-2E
 for grub-devel@gnu.org; Fri, 29 Nov 2019 10:46:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50534 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1869428AbfK2Pqh (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 29 Nov 2019 16:46:37 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 29 Nov 2019 16:46:35 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
Subject: Re: [PATCH v5 4/5] normal/main: Search for specific config files for
 netboot
Message-ID: <20191129154635.77b4gp2nyq3gfhq3@tomti.i.net-space.pl>
References: <20191029141612.29488-1-javierm@redhat.com>
 <20191029141612.29488-5-javierm@redhat.com>
 <CAEaD8JOJXWuV+bBqK+ROjyKW3q-Hdc_nGHzDEfoEjs5=pRDUNw@mail.gmail.com>
 <8509c8d0-69f7-f207-e73b-47e666ebc7be@redhat.com>
 <CAEaD8JNcfawXb1esy+GKv0c-ueO_BaFuGyPPcGCh6EW_ukbi-g@mail.gmail.com>
 <b445aaf2-8324-5b9f-11bf-36099aef716a@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b445aaf2-8324-5b9f-11bf-36099aef716a@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Fri, 29 Nov 2019 15:46:51 -0000

On Wed, Oct 30, 2019 at 06:02:35PM +0100, Javier Martinez Canillas wrote:
> On 10/30/19 2:45 PM, Vladimir 'phcoder' Serbinenko wrote:
> > We had a discussion with Daniel and agreed on following:
> > 1) we accept the feature
>
> Great, thanks.
>
> > 2) we want to have an option to specify grub config file. And if this
> > option is present, the scanning would be disabled
>
> Sure, you mentioned that this should be a DHCP option. Which option were
> you thinking that could be used for this?

We took closer look at DHCP RFC and it seems to us that it is more
complicated than we expected. So, let's do this differently. Please add
a variable which can be used to disable this feature. However, it should
be noted in the GRUB doc that this variable has to be set in early
config file.

Daniel


Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP3vv-0002pu-Th
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 08:47:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56360)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jP3vu-0002pm-01
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:47:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jP3vs-00025O-PK
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:47:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42842)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jP3vs-00024K-EH
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:47:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59680 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1931489AbgDPMrt convert rfc822-to-quoted-printable (ORCPT
 <rfc822;grub-devel@gnu.org>); Thu, 16 Apr 2020 14:47:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Apr 2020 14:47:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: =?utf-8?B?QWxlxaE=?= Nesrsta <starous@volny.cz>
Cc: grub-devel@gnu.org
Subject: Re: XHCI support for grub2
Message-ID: <20200416124746.3epm43louuagiw7t@tomti.i.net-space.pl>
References: <816158c967854e65afca7b10b3cf45ad@Eltsrv03.Eltan.local>
 <20200414182443.bhojdeajsk7imgfu@tomti.i.net-space.pl>
 <20200415183023.8553745daa4890b1963e4e3c@volny.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20200415183023.8553745daa4890b1963e4e3c@volny.cz>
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
X-List-Received-Date: Thu, 16 Apr 2020 12:47:55 -0000

Hi,

On Wed, Apr 15, 2020 at 06:30:23PM +0200, Ale=C5=A1 Nesrsta wrote:
> Hi,
>
> just note:
>
> There was done some work mainly by Bj=C3=B8rn Forsman - but, AFAIK, i=
t is
> probably unfinished, see e.g. here:
> https://lists.gnu.org/archive/html/grub-devel/2017-03/msg00009.html
>
> From my point of view, the main problem is how to adapt advanced
> properties/functions of XHCI controller to very specific GRUB USB
> interface subsystem, which was created long, long time ago and
> originally was related just to UHCI controller...

If you think it is a big obstacle to have xHCI driver in the GRUB then
I think it is also good time to rework USB subsystem in the GRUB if it
is required. This is not a problem for me... I mean I would review and
accept the patches if somebody would post them here...

Daniel


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP3jt-0003xP-G5
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 07:30:57 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38857)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3jr-0003wM-Cf
	for grub-devel@gnu.org; Fri, 10 May 2019 07:30:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hP3jq-0001q4-KB
	for grub-devel@gnu.org; Fri, 10 May 2019 07:30:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38876)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hP3jq-0001nA-9z
	for grub-devel@gnu.org; Fri, 10 May 2019 07:30:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34104 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1906268AbfEJLav (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 10 May 2019 13:30:51 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 10 May 2019 13:30:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: andreas@rammhold.de
Cc: grub-devel@gnu.org
Subject: Re: [PATCH requesting feedback] resuce: allow disabling of the grub
	resuce shell
Message-ID: <20190510113049.z2pweucsy4srolyi@tomti.i.net-space.pl>
References: <20190501220656.19712-1-andreas@rammhold.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190501220656.19712-1-andreas@rammhold.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 10 May 2019 11:30:56 -0000

On Thu, May 02, 2019 at 12:06:56AM +0200, andreas@rammhold.de wrote:
> From: Andreas Rammhold <andreas@rammhold.de>
>
> Kindly requesting your feedback on the below diff.
>
> In some setups it might be desirable to disable access to the grub
> rescue shell. One of those environments is when your all your
> filesystems - besides a small EFI partition - are encrypted and you are
> using secure boot to restrict the payloads that UEFI accepts.

I am OK with the idea but the patch requires polishing and maybe splitting
into two or more. And certainly it is not a release material.

Daniel


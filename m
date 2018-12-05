Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gUVb2-0005hI-5W
	for mharc-grub-devel@gnu.org; Wed, 05 Dec 2018 06:44:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35626)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gUVb0-0005g9-QM
	for grub-devel@gnu.org; Wed, 05 Dec 2018 06:44:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gUVaw-0000z8-Jb
	for grub-devel@gnu.org; Wed, 05 Dec 2018 06:44:02 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:55905)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gUVaw-0000wF-64
	for grub-devel@gnu.org; Wed, 05 Dec 2018 06:43:58 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44416 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1871537AbeLELn1 (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 5 Dec 2018 12:43:27 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 5 Dec 2018 12:43:25 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: srb@cuci.nl
Cc: grub-devel@gnu.org
Subject: Re: Proposed patch for SESAME support
Message-ID: <20181205114325.j4zofobzpl52nfzk@tomti.i.net-space.pl>
References: <20181128234030.GA29251@cuci.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181128234030.GA29251@cuci.nl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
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
X-List-Received-Date: Wed, 05 Dec 2018 11:44:03 -0000

On Thu, Nov 29, 2018 at 12:40:30AM +0100, Stephen R. van den Berg wrote:
> commit 4d9673b72e1dd05489176073ea630ec4cf5b2760
> Author: Stephen R. van den Berg <srb@cuci.nl>
> Date:   Wed Sep 6 01:42:29 2017 +0200
>
>     GRUB_SESAME support.

OK, nice but I do not really know what problem this patch solves.
So, please explain that in the commit message. Then I will take
closer look at the code itself.

Daniel


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8kD0-0004Oq-DG
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 07:25:34 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47664)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kCy-0004Oa-Ti
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:25:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8kCy-0007gy-3i
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:25:32 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58266)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8kCw-0007fp-OO
	for grub-devel@gnu.org; Tue, 26 Mar 2019 07:25:32 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60528 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000641AbfCZLZ2 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 26 Mar 2019 12:25:28 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 26 Mar 2019 12:25:25 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] hostfs: #undef open and close.
Message-ID: <20190326112525.up4i6tieezhisfqs@tomti.i.net-space.pl>
References: <CAEaD8JNv5FyuYTUie=XFhirg=M0fmQ86W8tF4fxUWWVBcROweA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JNv5FyuYTUie=XFhirg=M0fmQ86W8tF4fxUWWVBcROweA@mail.gmail.com>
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
X-List-Received-Date: Tue, 26 Mar 2019 11:25:33 -0000

On Mon, Mar 25, 2019 at 04:24:50PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> >From 0cfd6226d200cce722e99230f5564e1bd9e45eff Mon Sep 17 00:00:00 2001
> From: Vladimir Serbinenko <phcoder@google.com>
> Date: Mon, 25 Mar 2019 16:14:54 +0100
> Subject: [PATCH] hostfs: #undef open and close.
>
> Unlike in case of disks in this case it's just a single place, so it's easier to
> just #undef

I would prefer if you do the same think like for disks. Just for consistency.

Daniel


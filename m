Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1El9qL-0003tE-HG
	for mharc-grub-devel@gnu.org; Sat, 10 Dec 2005 13:53:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1El9qJ-0003t4-Jn
	for grub-devel@gnu.org; Sat, 10 Dec 2005 13:53:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1El9qJ-0003ss-4G
	for grub-devel@gnu.org; Sat, 10 Dec 2005 13:53:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1El9qI-0003sp-UM
	for grub-devel@gnu.org; Sat, 10 Dec 2005 13:53:11 -0500
Received: from [66.187.233.31] (helo=mx1.redhat.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1El9ri-0007rx-LD
	for grub-devel@gnu.org; Sat, 10 Dec 2005 13:54:38 -0500
Received: from int-mx1.corp.redhat.com (int-mx1.corp.redhat.com
	[172.16.52.254])
	by mx1.redhat.com (8.12.11/8.12.11) with ESMTP id jBAIqiuw028362
	for <grub-devel@gnu.org>; Sat, 10 Dec 2005 13:52:44 -0500
Received: from devserv.devel.redhat.com (devserv.devel.redhat.com
	[172.16.58.1])
	by int-mx1.corp.redhat.com (8.11.6/8.11.6) with ESMTP id jBAIqi120631
	for <grub-devel@gnu.org>; Sat, 10 Dec 2005 13:52:44 -0500
Received: from localhost.localdomain (vpn83-133.boston.redhat.com
	[172.16.83.133])
	by devserv.devel.redhat.com (8.12.11/8.12.11) with ESMTP id
	jBAIqihc014270
	for <grub-devel@gnu.org>; Sat, 10 Dec 2005 13:52:44 -0500
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by localhost.localdomain (8.13.5/8.13.4) with ESMTP id jBAIqgNf005129
	for <grub-devel@gnu.org>; Sat, 10 Dec 2005 13:52:43 -0500
From: Peter Jones <pjones@redhat.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200512100123.57552.okuji@enbug.org>
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
	<1134169667.4975.10.camel@localhost.localdomain>
	<87vexxonh6.fsf@xs4all.nl> <200512100123.57552.okuji@enbug.org>
Content-Type: text/plain
Organization: Red Hat, Inc.
Date: Sat, 10 Dec 2005 13:52:41 -0500
Message-Id: <1134240761.10404.6.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.4.2 (2.4.2-2) 
Content-Transfer-Encoding: 7bit
Subject: Re: GRUB2 Build on Mac OS X
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 10 Dec 2005 18:53:11 -0000

On Sat, 2005-12-10 at 01:23 +0100, Yoshinori K. Okuji wrote:
> On Saturday 10 December 2005 12:32 am, Marco Gerards wrote:
> > Anyways, my primary concerns are making things work and moving
> > forwards to something that is releasable.  Making GRUB work in a way
> > so it works like everyone wants is secondary and not possible in
> > practice.  Paranoid security is secondary to me, but if we can get it
> > for free without making a mess of the code, that would be great.
> 
> Paranoid is called paranoid, because it is a disease. Many people tend to 
> forget that things are always based on a tradeoff. If such an attempt as 
> prohibiting all executable stacks is merely paranoid, we should not care 
> about it.

Except NX isn't just paranoid.  In Fedora Core 3, 43% of our
vulnerabilities did not apply to systems on which the hardware supported
non-executable stacks.

It's not a trivial number, and it wasn't all things that you could
predict without using some "hypothetical" examples.

Anyway, I certainly can't make you change the way you're doing
something.  I can say that if upstream GRUB 2 requires executable stacks
in userland (post-boot) processes, then neither Fedora Core nor RHEL can
ship anything very close to the upstream version of GRUB 2, because we
very seriously consider this practice to be a major security problem.

-- 
  Peter




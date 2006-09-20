Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQ7bV-0000et-Mh
	for mharc-grub-devel@gnu.org; Wed, 20 Sep 2006 15:19:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQ7bT-0000bw-C0
	for grub-devel@gnu.org; Wed, 20 Sep 2006 15:19:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQ7bQ-0000Xa-Mz
	for grub-devel@gnu.org; Wed, 20 Sep 2006 15:19:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQ7bQ-0000XR-Kg
	for grub-devel@gnu.org; Wed, 20 Sep 2006 15:19:24 -0400
Received: from [194.109.24.29] (helo=smtp-vbr9.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GQ7em-00045o-7w
	for grub-devel@gnu.org; Wed, 20 Sep 2006 15:22:52 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr9.xs4all.nl (8.13.6/8.13.6) with ESMTP id k8KJJBfZ036698
	for <grub-devel@gnu.org>; Wed, 20 Sep 2006 21:19:12 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <Pine.LNX.4.64.0609201155110.19747@indiana.corp.fedex.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 20 Sep 2006 21:26:44 +0200
In-Reply-To: <Pine.LNX.4.64.0609201155110.19747@indiana.corp.fedex.com> (Jeff
	Chua's message of "Wed, 20 Sep 2006 12:16:02 +0800 (SGT)")
Message-ID: <874pv249vv.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: how to increase commandline size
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
X-List-Received-Date: Wed, 20 Sep 2006 19:19:28 -0000

Jeff Chua <jeff84@silk.corp.fedex.com> writes:

> I need to pass parameters such as network IP, mask, hostname in
> grub.cfg, but currently grub2 can only handle up to 100 bytes???

Right, this is a bug.  I will have a look at this really soon.  We
need to change the code to do dynamic allocation.

--
Marco





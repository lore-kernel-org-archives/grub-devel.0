Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Etp5V-0002WP-Gt
	for mharc-grub-devel@gnu.org; Tue, 03 Jan 2006 11:32:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Etp5R-0002W2-T2
	for grub-devel@gnu.org; Tue, 03 Jan 2006 11:32:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Etp5Q-0002VV-KH
	for grub-devel@gnu.org; Tue, 03 Jan 2006 11:32:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Etp5Q-0002VG-06
	for grub-devel@gnu.org; Tue, 03 Jan 2006 11:32:36 -0500
Received: from [194.109.24.33] (helo=smtp-vbr13.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Etp6f-00079F-E7
	for grub-devel@gnu.org; Tue, 03 Jan 2006 11:33:53 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr13.xs4all.nl (8.13.3/8.13.3) with ESMTP id k03GUZ68003737
	for <grub-devel@gnu.org>; Tue, 3 Jan 2006 17:30:46 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <0592330b85aa3112f3b3d91f62791811@penguinppc.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Tue, 03 Jan 2006 17:30:29 +0100
In-Reply-To: <0592330b85aa3112f3b3d91f62791811@penguinppc.org> (Hollis
	Blanchard's message of "Mon, 2 Jan 2006 14:33:49 -0600")
Message-ID: <877j9hgtp6.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: [patch] HFS+ wrapper support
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
X-List-Received-Date: Tue, 03 Jan 2006 16:32:38 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> This patch (sent mostly for Marco) adds HFS wrapper support to the
> HFS+ code. All Apple-created HFS+ partitions are contained in an HFS
> wrapper for some backwards compatibility. The code is based on
> information found at
> http://developer.apple.com/technotes/tn/tn1150.html#HFSWrapper .

This patch was committed, I changed a few things so it also works on
little endian.  I've also committed a patch to fix endianess of apple
partition maps on non big endian.

Now HFS+ partitions with a HFS wrapper should work.  Hopefully that
means we will have a working macos loaders soon. :-)

Thanks,
Marco




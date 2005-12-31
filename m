Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EspRV-0007LS-Ff
	for mharc-grub-devel@gnu.org; Sat, 31 Dec 2005 17:43:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EspRT-0007Kz-PM
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:43:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EspRR-0007KA-Ul
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:43:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EspRR-0007K4-LM
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:43:13 -0500
Received: from [194.109.24.27] (helo=smtp-vbr7.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EspSD-0000SU-8R
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:44:01 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr7.xs4all.nl (8.13.3/8.13.3) with ESMTP id jBVMfdAn022330
	for <grub-devel@gnu.org>; Sat, 31 Dec 2005 23:41:40 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <b9996b6461298d013b17b2707199a571@penguinppc.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sat, 31 Dec 2005 23:41:43 +0100
In-Reply-To: <b9996b6461298d013b17b2707199a571@penguinppc.org> (Hollis
	Blanchard's message of "Sat, 31 Dec 2005 16:05:56 -0600")
Message-ID: <87lky0anyw.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: geninit.sh uniq problem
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
X-List-Received-Date: Sat, 31 Dec 2005 22:43:16 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> uniq -W, found in geninit.sh, is not a valid switch for uniq version
> 5.2.1, which is the version in SUSE Linux Enterprise Server 9.

Didn't Okuji fix this problem already? :-)

--
Marco




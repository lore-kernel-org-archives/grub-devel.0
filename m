Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EspQV-0006rf-Di
	for mharc-grub-devel@gnu.org; Sat, 31 Dec 2005 17:42:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EspQT-0006rG-SV
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:42:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EspQR-0006qb-Uz
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:42:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EspQR-0006qO-Fh
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:42:11 -0500
Received: from [194.109.24.26] (helo=smtp-vbr6.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EspRC-0000Hf-Ur
	for grub-devel@gnu.org; Sat, 31 Dec 2005 17:42:59 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr6.xs4all.nl (8.13.3/8.13.3) with ESMTP id jBVMeZfg066277
	for <grub-devel@gnu.org>; Sat, 31 Dec 2005 23:40:35 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E1EqYHm-0001Wi-H3@savannah.gnu.org>
	<c55100e19fd6024444e9ac3126247948@penguinppc.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sat, 31 Dec 2005 23:40:39 +0100
In-Reply-To: <c55100e19fd6024444e9ac3126247948@penguinppc.org> (Hollis
	Blanchard's message of "Sat, 31 Dec 2005 16:01:28 -0600")
Message-ID: <87psncao0o.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: HFS+ support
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
X-List-Received-Date: Sat, 31 Dec 2005 22:42:14 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Dec 25, 2005, at 9:59 AM, Marco Gerards wrote:
>
>> 	Add support for Apple HFS+ filesystems.
>
> Thanks very much for committing this!
>
> However, all normal HFS+ filesystems are wrapped in a plain HFS
> filesystem. Therefore, the HFS+ filesystem code is never used, and
> instead we get the "Where_have_all_my_files_gone?" HFS crap. How can
> we fix this?

This is something I have not tested because I don't have MacOSX.  Can
you please create some filesystem image for me which is both HFS and
HFS+?

--
Marco




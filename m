Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C2lwr-0006be-Eo
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2004 03:23:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C2lwq-0006aD-Db
	for grub-devel@gnu.org; Thu, 02 Sep 2004 03:23:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C2lwo-0006XP-NU
	for grub-devel@gnu.org; Thu, 02 Sep 2004 03:23:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C2lwo-0006XI-L7
	for grub-devel@gnu.org; Thu, 02 Sep 2004 03:23:54 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C2lrX-0004rX-MG
	for grub-devel@gnu.org; Thu, 02 Sep 2004 03:18:28 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 4D5B89076
	for <grub-devel@gnu.org>; Thu,  2 Sep 2004 09:12:21 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 13319-02 for <grub-devel@gnu.org>;
	Thu,  2 Sep 2004 09:12:19 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 61AAC9092
	for <grub-devel@gnu.org>; Thu,  2 Sep 2004 09:12:19 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 2027DC047
	for <grub-devel@gnu.org>; Thu,  2 Sep 2004 09:12:19 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org>
	<87acwafjfc.fsf@marco.marco-g.com>
	<2DBF90B3-FC22-11D8-806D-000A95A0560C@penguinppc.org>
	<873c218zjn.fsf@marco.marco-g.com>
	<F4C96158-FC9A-11D8-8626-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 02 Sep 2004 07:12:18 +0000
In-Reply-To: <F4C96158-FC9A-11D8-8626-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Wed, 1 Sep 2004 23:45:46 -0500")
Message-ID: <87vfex5elp.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Open Firmware: search devalias children for disks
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
X-List-Received-Date: Thu, 02 Sep 2004 07:23:56 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> I couldn't find where ":0" was documented until I looked at the
> disk-label package in the CHRP OF binding. There it indeed says
> partition 0 means "whole disk".
>
> However, I discovered that quik stage1 goes out of its way to omit the
> ":0" when calling "open"! Old World Open Firmware is not claimed to be
> CHRP-compliant... (New World OF is at least much closer, but I doubt
> it is claimed to be exactly CHRP-compliant either.)

Right.

> Since I assume the ":0" is needed on CHRP and New World systems (and
> after all it is in the spec), I'm thinking we need a global flag set
> in cmain() and read in grub_ofdisk_open(). Later on we may discover
> similar problems elsewhere. I'd suggest feature-based flags like
> "GRUB_NO_PARTITION_0".

Better use the GRUB_IEEE1275_ prefix.  so that will be:
GRUB_IEEE1275_NO_PARTITION_0.

> (I'd really like to be able to use the pre-existing quik packages, as
> everybody has those installed already. But sadly I don't think that
> can be done for the quik installer, as it has a hardcoded constant we
> can't live with.) :(

It would be nice if we did not have to depend on quik.

Thanks,
Marco




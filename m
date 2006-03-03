Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FFQmF-00035I-3s
	for mharc-grub-devel@gnu.org; Sat, 04 Mar 2006 02:02:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FFQmB-00033W-ND
	for grub-devel@gnu.org; Sat, 04 Mar 2006 02:02:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FFQm5-0002yd-00
	for grub-devel@gnu.org; Sat, 04 Mar 2006 02:01:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FFEWz-0006G0-Km
	for grub-devel@gnu.org; Fri, 03 Mar 2006 12:57:34 -0500
Received: from [194.109.24.33] (helo=smtp-vbr13.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FF8sR-0005Wq-MB
	for grub-devel@gnu.org; Fri, 03 Mar 2006 06:55:19 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr13.xs4all.nl (8.13.3/8.13.3) with ESMTP id k23BrXEb046077
	for <grub-devel@gnu.org>; Fri, 3 Mar 2006 12:53:33 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20060206185815.2A2483C9E0@irulan.endorphin.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 03 Mar 2006 12:53:32 +0100
In-Reply-To: <20060206185815.2A2483C9E0@irulan.endorphin.org> (Clemens
	Fruhwirth's message of "Mon, 06 Feb 2006 19:51:37 +0100")
Message-ID: <87u0afg2wz.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: PCI config space patcher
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
X-List-Received-Date: Sat, 04 Mar 2006 07:02:05 -0000

Clemens Fruhwirth <clemens@endorphin.org> writes:

Hi Clemens,

> I have had a problem with VIA chipsets. I abused GRUB to solve it. The
> intermediate product is a PCI config space patcher in GRUB. Not that
> it's anything new, as GRUB already contains proper PCI in
> netboot. However, I added a command line interface so it's available at
> boot.

This list is about GRUB 2, while what you did is for GRUB Legacy.

But I think you might be interested in GRUB 2 as well.  It will get
PCI support by default (Vincent is working on this, at the moment), so
it might be easier to patch GRUB 2 when it is ready.

--
Marco




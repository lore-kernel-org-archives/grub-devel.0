Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CInmU-0003BK-9V
	for mharc-grub-devel@gnu.org; Sat, 16 Oct 2004 08:35:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CInmR-0003BF-6f
	for grub-devel@gnu.org; Sat, 16 Oct 2004 08:35:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CInmQ-0003B3-Ov
	for grub-devel@gnu.org; Sat, 16 Oct 2004 08:35:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CInmQ-0003B0-L5
	for grub-devel@gnu.org; Sat, 16 Oct 2004 08:35:26 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CInf8-00050F-9u
	for grub-devel@gnu.org; Sat, 16 Oct 2004 08:27:54 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 6C1D78DF5
	for <grub-devel@gnu.org>; Sat, 16 Oct 2004 14:27:42 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 07619-02 for <grub-devel@gnu.org>;
	Sat, 16 Oct 2004 14:27:39 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id E79858FAA
	for <grub-devel@gnu.org>; Sat, 16 Oct 2004 14:27:39 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 950B6C046
	for <grub-devel@gnu.org>; Sat, 16 Oct 2004 14:27:39 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <878ya8144h.fsf@marco.marco-g.com>
	<200410151732.45230.okuji@enbug.org>
	<87oej3zjeo.fsf@marco.marco-g.com>
	<200410161340.12879.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 16 Oct 2004 12:27:41 +0000
In-Reply-To: <200410161340.12879.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sat, 16 Oct 2004 13:40:12 +0200")
Message-ID: <877jpqkfuq.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Framebuffer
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
X-List-Received-Date: Sat, 16 Oct 2004 12:35:27 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> This is quoted from the spec:
>
>    All of the graphics fields are enabled by flag bit 2. They specify
> the preferred graphics mode. Note that that is only a _recommended_
> mode by the OS image. If the mode exists, the boot loader should set
> it, when the user doesn't specify a mode explicitly. Otherwise, the
> boot loader should fall back to a similar mode, if available.
>
> Do you still believe that it sucks? I hope you will examine the spec 
> before criticizing it.

No, you are right.  I misunderstood things, but it is clear now.

Thanks,
Marco




Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B8QRp-0001Ma-Tm
	for mharc-grub-devel@gnu.org; Tue, 30 Mar 2004 16:07:01 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B8QRj-0001Lu-Ci
	for grub-devel@gnu.org; Tue, 30 Mar 2004 16:06:55 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B8QN4-0000CH-AD
	for grub-devel@gnu.org; Tue, 30 Mar 2004 16:02:37 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1B8QN3-0000Bo-Gn
	for grub-devel@gnu.org; Tue, 30 Mar 2004 16:02:05 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 38C46AD5A
	for <grub-devel@gnu.org>; Tue, 30 Mar 2004 23:02:02 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 28106-07; Tue, 30 Mar 2004 23:02:00 +0200 (CEST)
Received: from mail.han.nl (mail.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 129D5AD59; Tue, 30 Mar 2004 23:02:00 +0200 (CEST)
Received: from marco.marco-g.com (1Cust125.tnt32.rtm1.nld.da.uu.net
	[213.116.158.125]) by mail.han.nl (Postfix) with ESMTP
	id 537DFC04F; Tue, 30 Mar 2004 23:01:59 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87zna0mxir.fsf@marco.marco-g.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 30 Mar 2004 23:03:43 +0200
In-Reply-To: <87zna0mxir.fsf@marco.marco-g.com> (Marco Gerards's message of
	"Mon, 29 Mar 2004 00:12:28 +0200")
Message-ID: <87y8pim4i8.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Cc: 
Subject: Re: PPC Port
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 30 Mar 2004 21:06:56 -0000

Marco Gerards <metgerards@student.han.nl> writes:


> Some minutes ago I've committed the PPC port of GRUB 2.  It is not
> completely done yet, this mail is to describe some bugs and short
> comings of it.

Something I forgot to mention in this last mail was that I have
committed all my patches now.  From my side it is ok to change all
"pupa_" prefixes to "grub_".

--
Marco




Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7WW2-0001mc-Qq
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2004 05:55:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7WW0-0001mW-Jw
	for grub-devel@gnu.org; Wed, 15 Sep 2004 05:55:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7WW0-0001mK-5k
	for grub-devel@gnu.org; Wed, 15 Sep 2004 05:55:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7WW0-0001mH-2s
	for grub-devel@gnu.org; Wed, 15 Sep 2004 05:55:52 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7WQ4-0005fE-Ba
	for grub-devel@gnu.org; Wed, 15 Sep 2004 05:49:44 -0400
Received: from localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id DD839F54F85A
	for <grub-devel@gnu.org>; Wed, 15 Sep 2004 11:49:43 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 15 Sep 2004 11:50:00 +0200
User-Agent: KMail/1.6.1
References: <0DAD4FE3-05EC-11D9-8F77-000A95A0560C@penguinppc.org>
	<87y8jcq2z1.fsf@marco.marco-g.com>
In-Reply-To: <87y8jcq2z1.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200409151150.00889.okuji@enbug.org>
Subject: Re: [ppc patch] fix grub_ofconsole_cls on Old World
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
X-List-Received-Date: Wed, 15 Sep 2004 09:55:52 -0000

On Tuesday 14 September 2004 17:34, Marco Gerards wrote:
> It would be better to have something like a simple termcap database
> in GRUB.  It could be very simple, I think.  If it is not easy to
> implement this using simple termcaps, for example when it is not
> possible to move the cursor directly and only relatively (I can think
> of the possibility such terminal exists) we should work with modules.

GRUB Legacy already has terminfo support. So it is not difficult.

Okuji



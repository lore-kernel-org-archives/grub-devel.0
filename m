Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MpqEH-0008AV-Bn
	for mharc-grub-devel@gnu.org; Mon, 21 Sep 2009 17:15:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MpqEF-0008A8-06
	for grub-devel@gnu.org; Mon, 21 Sep 2009 17:15:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MpqE8-000892-Q7
	for grub-devel@gnu.org; Mon, 21 Sep 2009 17:15:21 -0400
Received: from [199.232.76.173] (port=57075 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MpqE8-00088z-NG
	for grub-devel@gnu.org; Mon, 21 Sep 2009 17:15:16 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:65332)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1MpqE8-0005qR-7m
	for grub-devel@gnu.org; Mon, 21 Sep 2009 17:15:16 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8LLFE5N063030
	for <grub-devel@gnu.org>; Mon, 21 Sep 2009 23:15:14 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 1A014164D1F
	for <grub-devel@gnu.org>; Mon, 21 Sep 2009 23:15:14 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 29799-06 for <grub-devel@gnu.org>;
	Mon, 21 Sep 2009 23:15:09 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id A5C88164D09
	for <grub-devel@gnu.org>; Mon, 21 Sep 2009 23:15:09 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 892F61C0C1A
	for <grub-devel@gnu.org>; Mon, 21 Sep 2009 23:15:09 +0200 (CEST)
Message-ID: <4AB7ECDD.8030007@zbh.uni-hamburg.de>
Date: Mon, 21 Sep 2009 23:15:09 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090912)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4AB65A8C.9020809@zbh.uni-hamburg.de> <4AB689CA.3030404@gmail.com>
	<4AB7C750.3050200@zbh.uni-hamburg.de>
In-Reply-To: <4AB7C750.3050200@zbh.uni-hamburg.de>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: AIX 4.3.2 and earlier
Subject: Re: Grub2 and Efi (MacBook 5,1)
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
X-List-Received-Date: Mon, 21 Sep 2009 21:15:23 -0000

> This is my grub-mkimage line:
> grub-mkimage -o grub.efi part_gpt hfsplus fat ext2 normal chain boot
> configfile part_apple appleldr
> 
> Next I try to include all modules.
> 
> greetings,
> 
> Stefan

OK, now I've included ALL modules BUT kernel in yesterdays SVN version
and I'm at the same state as with 1.96: Menu appears, items can be
choosed but the system hangs after giving some, what I guess is, video data.

greetings,

Stefan



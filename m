Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1r7k-0000Fr-8O
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 20:38:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1r7i-0000Dx-0D
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:38:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1r7d-000085-5q
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:38:17 -0400
Received: from [199.232.76.173] (port=51800 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1r7c-00007x-Vo
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:38:13 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:41397)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1N1r7c-0005kC-Fg
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:38:12 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n9P0cAiE050120
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 01:38:10 +0100
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id E093020102
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 02:38:10 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 05938-09 for <grub-devel@gnu.org>;
	Sun, 25 Oct 2009 02:38:06 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 83A2B20101
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 02:38:06 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 647651C0B9F
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 02:38:06 +0200 (CEST)
Message-ID: <4AE39DEE.3050505@zbh.uni-hamburg.de>
Date: Sun, 25 Oct 2009 02:38:06 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20091021)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<4ACF7891.40702@zbh.uni-hamburg.de>	<a5d587fb0910091354l2e249158l6a2db6f64daee215@mail.gmail.com>	<4ADCC668.4090006@zbh.uni-hamburg.de>	<ca0f59980910192031w768038ua911b141271ff559@mail.gmail.com>	<4AE2D260.3020300@zbh.uni-hamburg.de>	<ca0f59980910240317l6a68b826k2011dd494199c2c8@mail.gmail.com>	<4AE2D75D.8030306@zbh.uni-hamburg.de>	<ca0f59980910240338g792b69c8md70caf553eed458d@mail.gmail.com>	<4AE38EB4.7020502@zbh.uni-hamburg.de>
	<2e59e6970910241734h750760cwf508ff8d205889c4@mail.gmail.com>
In-Reply-To: <2e59e6970910241734h750760cwf508ff8d205889c4@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: AIX 4.3.2 and earlier
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sun, 25 Oct 2009 00:38:18 -0000

richardvoigt@gmail.com wrote:
>> I have an idea what might be wrong in my gentoo kernel. I hope I find
>> the time for a little bit of testing, tomorrow.
> 
> Did you compile it yourself (emerge
> gentoo-sources/vanilla-sources/hardened-sources then make menuconfig
> then make bzImage) or did you use genkernel?

I just used gentoo-ources without any patching by myself.

greetings,

Stefan



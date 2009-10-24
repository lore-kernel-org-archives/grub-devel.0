Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1q6s-0005BA-1b
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 19:33:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1q6p-0005Ap-Tl
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:33:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1q6l-00058V-NQ
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:33:19 -0400
Received: from [199.232.76.173] (port=47249 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1q6l-00058S-Ja
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:33:15 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:40494)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1N1q6l-00067D-35
	for grub-devel@gnu.org; Sat, 24 Oct 2009 19:33:15 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n9ONXDJh063114
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 01:33:13 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id E849020102
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 01:33:12 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 05606-02 for <grub-devel@gnu.org>;
	Sun, 25 Oct 2009 01:33:08 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 830FE20101
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 01:33:08 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 620221C06E3
	for <grub-devel@gnu.org>; Sun, 25 Oct 2009 01:33:08 +0200 (CEST)
Message-ID: <4AE38EB4.7020502@zbh.uni-hamburg.de>
Date: Sun, 25 Oct 2009 01:33:08 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20091021)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<ca0f59980910041310h4d9fbd5dveb9ccbf7881dc116@mail.gmail.com>	<a5d587fb0910091044n368e240sf32f06cc06862e1f@mail.gmail.com>	<4ACF7891.40702@zbh.uni-hamburg.de>	<a5d587fb0910091354l2e249158l6a2db6f64daee215@mail.gmail.com>	<4ADCC668.4090006@zbh.uni-hamburg.de>	<ca0f59980910192031w768038ua911b141271ff559@mail.gmail.com>	<4AE2D260.3020300@zbh.uni-hamburg.de>	<ca0f59980910240317l6a68b826k2011dd494199c2c8@mail.gmail.com>	<4AE2D75D.8030306@zbh.uni-hamburg.de>
	<ca0f59980910240338g792b69c8md70caf553eed458d@mail.gmail.com>
In-Reply-To: <ca0f59980910240338g792b69c8md70caf553eed458d@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Sat, 24 Oct 2009 23:33:20 -0000

> Hi,
> 
> The easier way is to use my new menu test demo, download resource file at:
> 
> http://grub4dos.sourceforge.net/menu.zip
> 
> Unzip to the boot partition, you should see many files under /menu/ directory.
> 
> Then you just need to add this line at the end of grub.cfg:
> 
> source /menu/menu_efi.cfg
> 
> It'd boot into graphic mode by default, you can use F8 to switch
> between text and graphic mode.
> 

Hi bean,

I am such an idiot!

I just placed the menu folder in the wrong directory. Placed it in
/efi/grub on the MacOS partition. Once I've placed the folder on the
whole path from / to /efi/grub and now it's working! Looks great.

I really ope you didn't work on that problem, today.

> 
> Yep, you need that, debian will enable it by default, I don't know
> about gentoo thought.
> 

I have an idea what might be wrong in my gentoo kernel. I hope I find
the time for a little bit of testing, tomorrow.

greetings,

Stefan



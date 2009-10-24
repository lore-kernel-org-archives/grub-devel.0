Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1fPT-0003Kk-P5
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 08:07:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1fPR-0003KZ-Vs
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:07:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1fPN-0003Iq-GS
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:07:49 -0400
Received: from [199.232.76.173] (port=45333 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1fPN-0003In-8L
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:07:45 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:63061)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1N1fPM-0002uP-LK
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:07:44 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n9OC7hZJ069572
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 14:07:43 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 0E8EC20102
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 14:07:43 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 30305-04 for <grub-devel@gnu.org>;
	Sat, 24 Oct 2009 14:07:38 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id A7FA820101
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 14:07:38 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 855BF1C06E3
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 14:07:38 +0200 (CEST)
Message-ID: <4AE2EE09.90405@zbh.uni-hamburg.de>
Date: Sat, 24 Oct 2009 14:07:37 +0200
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
X-List-Received-Date: Sat, 24 Oct 2009 12:07:50 -0000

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

Nope, does not work. I still have text mode.

greetings,

Stefan



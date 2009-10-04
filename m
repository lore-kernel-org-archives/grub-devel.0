Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MuXvW-00075I-AY
	for mharc-grub-devel@gnu.org; Sun, 04 Oct 2009 16:43:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MuXvU-00075A-Dy
	for grub-devel@gnu.org; Sun, 04 Oct 2009 16:43:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MuXvP-00074s-Ay
	for grub-devel@gnu.org; Sun, 04 Oct 2009 16:43:28 -0400
Received: from [199.232.76.173] (port=37496 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MuXvP-00074p-94
	for grub-devel@gnu.org; Sun, 04 Oct 2009 16:43:23 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:37270)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1MuXvO-0000QT-PA
	for grub-devel@gnu.org; Sun, 04 Oct 2009 16:43:23 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n94KhJKn030618
	for <grub-devel@gnu.org>; Sun, 4 Oct 2009 22:43:19 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 8BA56164D70
	for <grub-devel@gnu.org>; Sun,  4 Oct 2009 22:43:19 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 29738-06 for <grub-devel@gnu.org>;
	Sun,  4 Oct 2009 22:43:15 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 14C6D164D1F
	for <grub-devel@gnu.org>; Sun,  4 Oct 2009 22:43:15 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id EC9C11C06E3
	for <grub-devel@gnu.org>; Sun,  4 Oct 2009 22:43:14 +0200 (CEST)
Message-ID: <4AC908E2.1000001@zbh.uni-hamburg.de>
Date: Sun, 04 Oct 2009 22:43:14 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20091002)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<ca0f59980909271139l166097d9vaa50ea2ceabc6971@mail.gmail.com>	<4ABFB39E.8020105@zbh.uni-hamburg.de>	<4AC7A1A8.6080901@zbh.uni-hamburg.de>	<ca0f59980910031317u58bced91y1331165aaaf7cc93@mail.gmail.com>	<4AC7BA2D.20106@zbh.uni-hamburg.de>	<48f46e890910031958u6f91e482t3bbad03bdd327257@mail.gmail.com>	<4AC8B4F1.8030306@zbh.uni-hamburg.de>	<ca0f59980910040749y1a71473ev4c7537c82924fba5@mail.gmail.com>	<4AC8DB16.70100@zbh.uni-hamburg.de>
	<ca0f59980910041310h4d9fbd5dveb9ccbf7881dc116@mail.gmail.com>
In-Reply-To: <ca0f59980910041310h4d9fbd5dveb9ccbf7881dc116@mail.gmail.com>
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
X-List-Received-Date: Sun, 04 Oct 2009 20:43:29 -0000

>>> Hi,
>>>
>>> What's your video card, intel or nvidia ?
>>>
>> Nvidia.
> 
> Hi,
> 
> I found a small bug that could be the cause, please try the latest
> code from menu branch. I also upload the binary file to ubuntu forum
> in case you don't want to compile it yourself.
> 

OK, I tried that. (BTW, my clone of your repo only has the master
branch, what could I do about this?)

Now I'm back with my old menu, no fancy graphics and no terminal.
At least the menu is not disturbed any longer.

greetings,

Stefan



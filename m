Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MuSKu-0000R3-9r
	for mharc-grub-devel@gnu.org; Sun, 04 Oct 2009 10:45:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MuSKs-0000PZ-KN
	for grub-devel@gnu.org; Sun, 04 Oct 2009 10:45:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MuSKn-0000Lw-Pd
	for grub-devel@gnu.org; Sun, 04 Oct 2009 10:45:18 -0400
Received: from [199.232.76.173] (port=50875 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MuSKn-0000Lk-IM
	for grub-devel@gnu.org; Sun, 04 Oct 2009 10:45:13 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:62975)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1MuSKn-0007JV-1r
	for grub-devel@gnu.org; Sun, 04 Oct 2009 10:45:13 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n94EjAp1067094
	for <grub-devel@gnu.org>; Sun, 4 Oct 2009 16:45:10 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id C3B5A164D70
	for <grub-devel@gnu.org>; Sun,  4 Oct 2009 16:45:10 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 26725-09 for <grub-devel@gnu.org>;
	Sun,  4 Oct 2009 16:45:06 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 4765E164D1F
	for <grub-devel@gnu.org>; Sun,  4 Oct 2009 16:45:06 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 248C61C0C26
	for <grub-devel@gnu.org>; Sun,  4 Oct 2009 16:45:06 +0200 (CEST)
Message-ID: <4AC8B4F1.8030306@zbh.uni-hamburg.de>
Date: Sun, 04 Oct 2009 16:45:05 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20091002)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<a5d587fb0909270448q69762f3eu1a3c86273f3c9a37@mail.gmail.com>	<4ABF6203.1040009@zbh.uni-hamburg.de>	<ca0f59980909270811s65329138p582754540f5c5903@mail.gmail.com>	<4ABF884F.2080502@zbh.uni-hamburg.de>	<ca0f59980909271139l166097d9vaa50ea2ceabc6971@mail.gmail.com>	<4ABFB39E.8020105@zbh.uni-hamburg.de>	<4AC7A1A8.6080901@zbh.uni-hamburg.de>	<ca0f59980910031317u58bced91y1331165aaaf7cc93@mail.gmail.com>	<4AC7BA2D.20106@zbh.uni-hamburg.de>
	<48f46e890910031958u6f91e482t3bbad03bdd327257@mail.gmail.com>
In-Reply-To: <48f46e890910031958u6f91e482t3bbad03bdd327257@mail.gmail.com>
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
X-List-Received-Date: Sun, 04 Oct 2009 14:45:19 -0000

Peter Cros wrote:
> There is a grub.efi binary with the double buffering fix and menutest  from
> Bean here on Ubuntuforms.org apple mac subforum thread
> 
> grub2 EFI boot loader internal/external booting post #1054
> 
> http://ubuntuforums.org/showpost.php?p=8034856&postcount=1054
> 
> 

OK, I tried that, but only with little success.
I get a very distorted screen on boot. And iThis seems not to depend on
whether I pull in the 'menu' stuff mentiod in the ubuntuforum thread or
not. But at least the system stays in a bootable state and I get a sort
of graphical term ;-)

greetings,

Stefan



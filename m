Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwJep-0005DG-JM
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 13:53:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwJeo-0005CY-0p
	for grub-devel@gnu.org; Fri, 09 Oct 2009 13:53:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwJej-0005BG-6P
	for grub-devel@gnu.org; Fri, 09 Oct 2009 13:53:33 -0400
Received: from [199.232.76.173] (port=38730 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwJei-0005BD-V0
	for grub-devel@gnu.org; Fri, 09 Oct 2009 13:53:28 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:52652)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1MwJei-0000ki-EQ
	for grub-devel@gnu.org; Fri, 09 Oct 2009 13:53:28 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n99HrOh5025698
	for <grub-devel@gnu.org>; Fri, 9 Oct 2009 19:53:24 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id A1B2A164BAF
	for <grub-devel@gnu.org>; Fri,  9 Oct 2009 19:53:24 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 19707-09 for <grub-devel@gnu.org>;
	Fri,  9 Oct 2009 19:53:20 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 36120164B8E
	for <grub-devel@gnu.org>; Fri,  9 Oct 2009 19:53:20 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 18CD21C0C19
	for <grub-devel@gnu.org>; Fri,  9 Oct 2009 19:53:20 +0200 (CEST)
Message-ID: <4ACF7891.40702@zbh.uni-hamburg.de>
Date: Fri, 09 Oct 2009 19:53:21 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20091002)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<4ABFB39E.8020105@zbh.uni-hamburg.de>	<4AC7A1A8.6080901@zbh.uni-hamburg.de>	<ca0f59980910031317u58bced91y1331165aaaf7cc93@mail.gmail.com>	<4AC7BA2D.20106@zbh.uni-hamburg.de>	<48f46e890910031958u6f91e482t3bbad03bdd327257@mail.gmail.com>	<4AC8B4F1.8030306@zbh.uni-hamburg.de>	<ca0f59980910040749y1a71473ev4c7537c82924fba5@mail.gmail.com>	<4AC8DB16.70100@zbh.uni-hamburg.de>	<ca0f59980910041310h4d9fbd5dveb9ccbf7881dc116@mail.gmail.com>
	<a5d587fb0910091044n368e240sf32f06cc06862e1f@mail.gmail.com>
In-Reply-To: <a5d587fb0910091044n368e240sf32f06cc06862e1f@mail.gmail.com>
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
X-List-Received-Date: Fri, 09 Oct 2009 17:53:34 -0000

Hi again,

thanks for that hint. I will try the new beta-3 next week. More than
busy this weekend.

BTW, what kernel options/ version do I need for gfxterm? Just in case
that's my problem and everybody is searching in the wrong place ;-)

greetings,

Stefan

> 
> For me gfxterm works on an iMac with Radeon X1600 card but I am not
> sure what exact version I was running.
> 
> I forgot to load a font so the terminal only displayed question marks
> at about 1cps but it certainly did display something.
> 
> It says grub 1.97~beta3 but that is somewhat imprecise in this case.
> 
> Thanks
> 
> Michal
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> 




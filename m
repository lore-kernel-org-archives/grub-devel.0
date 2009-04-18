Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LuywS-00041K-48
	for mharc-grub-devel@gnu.org; Fri, 17 Apr 2009 21:02:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LuywQ-000416-U8
	for grub-devel@gnu.org; Fri, 17 Apr 2009 21:01:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LuywK-00040u-Us
	for grub-devel@gnu.org; Fri, 17 Apr 2009 21:01:57 -0400
Received: from [199.232.76.173] (port=59515 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LuywK-00040r-Rx
	for grub-devel@gnu.org; Fri, 17 Apr 2009 21:01:52 -0400
Received: from fed1rmmtao101.cox.net ([68.230.241.45]:62986)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1LuywK-0003ik-4l
	for grub-devel@gnu.org; Fri, 17 Apr 2009 21:01:52 -0400
Received: from fed1rmimpo01.cox.net ([70.169.32.71]) by fed1rmmtao101.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP id
	<20090418010151.HCKX27308.fed1rmmtao101.cox.net@fed1rmimpo01.cox.net>
	for <grub-devel@gnu.org>; Fri, 17 Apr 2009 21:01:51 -0400
Received: from mail.phx1.kidfixit.com ([70.176.72.70])
	by fed1rmimpo01.cox.net with bizsmtp
	id gp1q1b0081Wz6ty03p1qYY; Fri, 17 Apr 2009 21:01:51 -0400
X-Authority-Analysis: v=1.0 c=1 a=2gE2PFwcAAAA:8 a=Jo9QcJk9abPKO4WV-pYA:9
	a=Ujd5s_i7iXH_IBvf-pAaKJN9l_QA:4
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 7B6DF806BA72
	for <grub-devel@gnu.org>; Sat, 18 Apr 2009 01:01:50 +0000 (UTC)
References: <49E51246.8070606@gmail.com>
	<cone.1240010570.620934.3361.1000@toolshiner.phx1.kidfixit.com>
	<d7ead6de0904171640g1175c0aka4146647a0f056b1@mail.gmail.com>
Message-ID: <cone.1240016510.68173.3361.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 17 Apr 2009 18:01:50 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH] xnu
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
X-List-Received-Date: Sat, 18 Apr 2009 01:01:59 -0000

Thanks for the comments. After reading those and peeking around your code, I 
have a much better config that allos xnu.mod to give proper panic text:

#http://grub.enbug.org/gfxterm 
loadfont /osstore/STAGE1a/grub2/unifont.pf2 
set gfxmode="800x600x32" 
set vbe_mode=0x115 
terminal_output gfxterm 

thanks
-joey
 



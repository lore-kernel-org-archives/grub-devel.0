Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtTpf-0000UI-72
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 17:36:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtTpc-0000U7-KX
	for grub-devel@gnu.org; Mon, 13 Apr 2009 17:36:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtTpX-0000Tv-5n
	for grub-devel@gnu.org; Mon, 13 Apr 2009 17:36:43 -0400
Received: from [199.232.76.173] (port=57740 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtTpW-0000Ts-W9
	for grub-devel@gnu.org; Mon, 13 Apr 2009 17:36:39 -0400
Received: from fed1rmmtao101.cox.net ([68.230.241.45]:41256)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1LtTpW-0006la-IB
	for grub-devel@gnu.org; Mon, 13 Apr 2009 17:36:38 -0400
Received: from fed1rmimpo01.cox.net ([70.169.32.71]) by fed1rmmtao101.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP id
	<20090413213638.MTMC27308.fed1rmmtao101.cox.net@fed1rmimpo01.cox.net>
	for <grub-devel@gnu.org>; Mon, 13 Apr 2009 17:36:38 -0400
Received: from mail.phx1.kidfixit.com ([70.176.72.70])
	by fed1rmimpo01.cox.net with bizsmtp
	id f9cd1b0051Wz6ty039cdMN; Mon, 13 Apr 2009 17:36:37 -0400
X-Authority-Analysis: v=1.0 c=1 a=f1n3bCUfQx4A:10 a=qPhdCQoVIvfprq2sJ20A:9
	a=JJ1R3U0VFgojdKegjU8FDkmX2EUA:4 a=XF7b4UCPwd8A:10
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id DA24F806BA6F
	for <grub-devel@gnu.org>; Mon, 13 Apr 2009 21:36:36 +0000 (UTC)
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
	<49E29515.1090804@gmail.com>
	<cone.1239600839.900402.3361.1000@toolshiner.phx1.kidfixit.com>
	<cone.1239612694.790649.3361.1000@toolshiner.phx1.kidfixit.com>
	<cone.1239613847.117036.3361.1000@toolshiner.phx1.kidfixit.com>
	<49E303EB.9060005@gmail.com>
	<cone.1239615444.845141.3361.1000@toolshiner.phx1.kidfixit.com>
	<49E30E56.5060909@gmail.com>
Message-ID: <cone.1239658596.570159.3361.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 13 Apr 2009 14:36:36 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH] FreeBSD 64-bit kernel support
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
X-List-Received-Date: Mon, 13 Apr 2009 21:36:45 -0000

That did the trick - amd64 boots with a mfsroot now. thanks!

-joey

phcoder writes:

> Try this
> Joey Korkames wrote:
>> phcoder writes:
>> 
>>> Joey Korkames wrote:
>>>> Hmm, FreeBSD seems to choke when trying to load the grub-bootstrapped 
>>>> mfsroot.gz (as the root device - haven't tried loading without 
>>>> rooting from it)...



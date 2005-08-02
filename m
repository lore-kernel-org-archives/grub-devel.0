Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E01Hq-0004wN-IU
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2005 14:14:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E01Hk-0004nk-9v
	for grub-devel@gnu.org; Tue, 02 Aug 2005 14:14:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E01Hb-0004gX-Kk
	for grub-devel@gnu.org; Tue, 02 Aug 2005 14:14:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E01HW-0004bs-G5
	for grub-devel@gnu.org; Tue, 02 Aug 2005 14:14:26 -0400
Received: from [130.104.239.239] (helo=sprbodj.inma.ucl.ac.be)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E01Pn-00017U-IL
	for grub-devel@gnu.org; Tue, 02 Aug 2005 14:22:59 -0400
Received: from [192.168.0.20] (unknown [213.213.238.70])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id 118B619C8129
	for <grub-devel@gnu.org>; Tue,  2 Aug 2005 20:10:08 +0200 (CEST)
Message-ID: <42EFB6FC.3010206@inma.ucl.ac.be>
Date: Tue, 02 Aug 2005 20:10:04 +0200
From: Vincent Guffens <guffens@inma.ucl.ac.be>
User-Agent: Mozilla/4.0 (compatible; MSIE 6.0; Windows NT 5.1)
X-Accept-Language: en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42EF862F.1080306@inma.ucl.ac.be> <42EF92E6.4060805@gmail.com>
In-Reply-To: <42EF92E6.4060805@gmail.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-ucl-inma-MailScanner-Information: Please contact the ISP for more information
X-ucl-inma-MailScanner: Found to be clean
X-MailScanner-From: guffens@inma.ucl.ac.be
Subject: Re: doc on memory management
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
X-List-Received-Date: Tue, 02 Aug 2005 18:14:42 -0000

thanks, this is corrected now !


Vladimir Serbinenko wrote:
> You made an error in grub_memalign prototype:
> it's
> void *grub_memalign (grub_size_t align, grub_size_t size);
> Not:
> void grub_memalign (grub_size_t align, grub_size_t size);
>                                                                         
>                Vladimir
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> 


-- 
				Vincent Guffens
				PhD Student UCL/CESAME
				tel:   +32 10 47 80 30
Value your freedom, or you will lose it, teaches history.
"Don't bother us with politics," respond those who don't want to learn.
	      	-- Richard M. Stallman



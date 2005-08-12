Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E3gPX-0006VK-Ly
	for mharc-grub-devel@gnu.org; Fri, 12 Aug 2005 16:45:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E3gPV-0006UW-4J
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:45:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E3gPS-0006Ta-Rw
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:45:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E3gJJ-0003uo-Mz
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:39:25 -0400
Received: from [68.164.221.210] (helo=mailgate.ka8zrt.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E3gCi-0007ER-RF
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:32:37 -0400
Received: from pell.home.ka8zrt.com (pell.home.ka8zrt.com [192.168.0.2])
	by mailgate.ka8zrt.com (8.13.4/8.12.10) with ESMTP id j7CKHCgA002201
	for <grub-devel@gnu.org>; Fri, 12 Aug 2005 16:17:12 -0400 (EDT)
Received: from pell.home.ka8zrt.com (localhost [127.0.0.1])
	by pell.home.ka8zrt.com (8.12.10/8.12.10) with ESMTP id j7CKHCkm029935
	for <grub-devel@gnu.org>; Fri, 12 Aug 2005 16:17:12 -0400 (EDT)
Received: (from cinnion@localhost)
	by pell.home.ka8zrt.com (8.12.10/8.12.10/Submit) id j7CKHCXa029934
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:17:12 -0400 (EDT)
Date: Fri, 12 Aug 2005 16:17:12 -0400
From: Douglas Wade Needham <site.grub@ka8zrt.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050812201712.GA29910@pell.home.ka8zrt.com>
References: <200508122206.43633.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200508122206.43633.okuji@enbug.org>
User-Agent: Mutt/1.4.2i
X-Mailer-Info: http://www.math.fu-berlin.de/~guckes/mutt/
X-Editor: Emacs 20.7.1
X-Loop: cinnion@ka8zrt.com
Subject: Re: tab completion rewritten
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
X-List-Received-Date: Fri, 12 Aug 2005 20:45:49 -0000

What version of BSD were you using??

- Doug

Quoting Yoshinori K. Okuji (okuji@enbug.org):
> I refactored the tab completion. It is still not friendly with white space in 
> filenames, but this is somehow acceptable.
> 
> When I worked on this, I found that BSD disklabel support is broken, although 
> it should have worked in PUPA. I don't know why it is broken. For now, BSD 
> support is not my priority, so I myself won't investigate this problem in 
> near future. If you are interested in *BSD, please take a look at it.
> 
> Next, I will fix some buggy behaviors of the entry editor and add more useful 
> features.
> 
> Okuji
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

-- 
Douglas Wade Needham - KA8ZRT        UN*X Consultant & UW/BSD kernel programmer
Email:  cinnion @ ka8zrt . com       http://cinnion.ka8zrt.com
Disclaimer: My opinions are my own.  Since I don't want them, why
            should my employer, or anybody else for that matter! 



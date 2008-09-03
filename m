Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KamRa-0007bT-0e
	for mharc-grub-devel@gnu.org; Wed, 03 Sep 2008 03:06:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KamRX-0007bE-Dq
	for grub-devel@gnu.org; Wed, 03 Sep 2008 03:06:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KamRU-0007aM-Mw
	for grub-devel@gnu.org; Wed, 03 Sep 2008 03:06:18 -0400
Received: from [199.232.76.173] (port=55371 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KamRU-0007aJ-HR
	for grub-devel@gnu.org; Wed, 03 Sep 2008 03:06:16 -0400
Received: from mx20.gnu.org ([199.232.41.8]:56552)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <hans.lambermont@newtec.eu>)
	id 1KamRU-00047x-1h
	for grub-devel@gnu.org; Wed, 03 Sep 2008 03:06:16 -0400
Received: from mail.newtec.eu ([62.58.98.194])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hans.lambermont@newtec.eu>) id 1KamRP-0001W2-2S
	for grub-devel@gnu.org; Wed, 03 Sep 2008 03:06:11 -0400
Received: from (newtec5 [192.168.1.209]) by scmgateway.newtec.be with smtp
	id 452d_c66c4d8c_7986_11dd_8acd_00188b32e08b;
	Wed, 03 Sep 2008 09:06:10 +0200
Received: from betur.newtec.eu ([192.168.210.209])
	by mail.newtec.eu with ESMTP; Wed, 03 Sep 2008 09:05:41 +0200
Received: from (unknown [192.168.210.209]) by scmgateway.newtec.be with smtp
	id 44fe_b86861d0_7986_11dd_b8f6_00188b32e08b;
	Wed, 03 Sep 2008 09:05:41 +0200
Received: from gagh (gagh.ehv.newtec.eu [192.168.210.148])
	by betur.newtec.eu with ESMTP; Wed, 03 Sep 2008 09:05:26 +0200
Received: by gagh (Postfix, from userid 1001)
	id EC5577E96D; Wed,  3 Sep 2008 09:05:24 +0200 (CEST)
Date: Wed, 3 Sep 2008 09:05:24 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080903070524.GB7219@gagh.ehv.newtec.eu>
References: <1220373834.6359.42.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1220373834.6359.42.camel@fz.local>
User-Agent: Mutt/1.5.17+20080114 (2008-01-14)
From: hans.lambermont@newtec.eu (Hans Lambermont)
X-NAI-Spam-Score: 0
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [RFC] make output of compiling a bit less verbose to make
	warnings more visible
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
X-List-Received-Date: Wed, 03 Sep 2008 07:06:20 -0000

Felix Zielcke wrote on 20080902:

> I think it would be good if the output from compiling wouldn't be that
> verbose.

* shameless plug mode on *

Maybe my hmake wrapper for gnu make does what you want : A make and
cc/c++ output (color)filter written in perl. Especially useful if your
warning level is so high that the compiler starts to complain about your
system header files.  See http://lambermont.dyndns.org/hmake

* shameless plug mode off *

regards,
    Hans Lambermont
-- 
Hans Lambermont, M.Sc.  -  Newtec  -  OS-Platform&VAS
http://newtec.eu/    t:+31408519234    m:+31629064887



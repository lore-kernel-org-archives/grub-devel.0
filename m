Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E9eSU-0000lo-5S
	for mharc-grub-devel@gnu.org; Mon, 29 Aug 2005 03:53:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E9eSI-0000k7-EE
	for grub-devel@gnu.org; Mon, 29 Aug 2005 03:53:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E9eS3-0000iO-JE
	for grub-devel@gnu.org; Mon, 29 Aug 2005 03:53:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E9eS2-0000iA-Iz
	for grub-devel@gnu.org; Mon, 29 Aug 2005 03:53:06 -0400
Received: from [130.104.239.239] (helo=sprbodj.inma.ucl.ac.be)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E9eP5-0005bD-Ed
	for grub-devel@gnu.org; Mon, 29 Aug 2005 03:50:03 -0400
Received: from [130.104.239.234] (pc-babaorom.inma.ucl.ac.be [130.104.239.234])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id F067519C8150
	for <grub-devel@gnu.org>; Mon, 29 Aug 2005 09:47:44 +0200 (CEST)
Message-ID: <4312D9B5.7070207@inma.ucl.ac.be>
Date: Mon, 29 Aug 2005 11:47:33 +0200
From: Vincent Guffens <guffens@inma.ucl.ac.be>
User-Agent: Mozilla/4.0 (compatible; MSIE 6.0; Windows NT 5.1)
X-Accept-Language: en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <430A4263.1020103@inma.ucl.ac.be>
	<200508281449.34476.okuji@enbug.org>
In-Reply-To: <200508281449.34476.okuji@enbug.org>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-ucl-inma-MailScanner-Information: Please contact the ISP for more information
X-ucl-inma-MailScanner: Found to be clean
X-MailScanner-From: guffens@inma.ucl.ac.be
Subject: Re: backtrace support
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
X-List-Received-Date: Mon, 29 Aug 2005 07:53:28 -0000

Hi,

I will make change to the patch according to these comments.

>>+void EXPORT_FUNC(grub_register_debug_sym) (const char*, void*, 
> 
> grub_size_t);
> 
>>+void EXPORT_FUNC(grub_unregister_debug_sym) (void *);
>>+int EXPORT_FUNC(grub_print_debug_sym) (grub_addr_t);
>>+void EXPORT_FUNC(grub_backtrace) (void);
> 
> 
> Why do you need to export these functions? Are they used outside the kernel?
> 

grub_register_debug_sym is used by the module responsible for loading 
the debug symbols. grub_backtrace could be used by other modules.

-- 
				Vincent Guffens
				PhD Student UCL/CESAME
				tel:   +32 10 47 80 30
Value your freedom, or you will lose it, teaches history.
"Don't bother us with politics," respond those who don't want to learn.
	      	-- Richard M. Stallman



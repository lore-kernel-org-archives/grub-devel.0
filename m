Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOG3Y-00029t-F8
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2006 10:24:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOG3X-00029V-IO
	for grub-devel@gnu.org; Tue, 28 Mar 2006 10:24:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOG3V-00028B-Or
	for grub-devel@gnu.org; Tue, 28 Mar 2006 10:24:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOG3V-00027s-9q
	for grub-devel@gnu.org; Tue, 28 Mar 2006 10:24:25 -0500
Received: from [32.97.182.141] (helo=e1.ny.us.ibm.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FOG5F-0005UX-RN
	for grub-devel@gnu.org; Tue, 28 Mar 2006 10:26:14 -0500
Received: from d01relay04.pok.ibm.com (d01relay04.pok.ibm.com [9.56.227.236])
	by e1.ny.us.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	k2SFOMuw021121
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 10:24:22 -0500
Received: from d01av03.pok.ibm.com (d01av03.pok.ibm.com [9.56.224.217])
	by d01relay04.pok.ibm.com (8.12.10/NCO/VER6.8) with ESMTP id
	k2SFOLFj213284
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 10:24:22 -0500
Received: from d01av03.pok.ibm.com (loopback [127.0.0.1])
	by d01av03.pok.ibm.com (8.12.11/8.13.3) with ESMTP id k2SFOLHG008235
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 10:24:21 -0500
Received: from [192.168.0.101] (sig-9-65-60-119.mts.ibm.com [9.65.60.119])
	by d01av03.pok.ibm.com (8.12.11/8.12.11) with ESMTP id k2SFOLB0008198
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 10:24:21 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87mzfaucv9.fsf@hardknott.home.whinlatter.ukfsn.org>
References: <87mzfaucv9.fsf@hardknott.home.whinlatter.ukfsn.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <78dd8feceb07f278c681b8dca5906864@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 28 Mar 2006 09:24:31 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
Subject: Re: [patch] Distribute grub-install.in for powerpc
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
X-List-Received-Date: Tue, 28 Mar 2006 15:24:27 -0000

On Mar 28, 2006, at 3:39 AM, Roger Leigh wrote:

> The attached patch distributes grub-install.in for powerpc.

Thanks for the patch! However, don't we want to distribute 
grub-install, not grub-install.in?

-Hollis




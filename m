Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkExG-0006G7-DV
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2005 01:08:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkExF-0006Eo-38
	for grub-devel@gnu.org; Thu, 08 Dec 2005 01:08:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkExB-0006D7-8x
	for grub-devel@gnu.org; Thu, 08 Dec 2005 01:08:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkExA-0006Cx-VH
	for grub-devel@gnu.org; Thu, 08 Dec 2005 01:08:29 -0500
Received: from [69.17.117.23] (helo=mail21.sea5.speakeasy.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EkEy9-0003jc-2N
	for grub-devel@gnu.org; Thu, 08 Dec 2005 01:09:29 -0500
Received: (qmail 4700 invoked from network); 8 Dec 2005 06:08:09 -0000
Received: from dsl093-053-089.blt1.dsl.speakeasy.net (HELO [10.0.1.2])
	([66.93.53.89]) (envelope-sender <andre-smith@speakeasy.net>)
	by mail21.sea5.speakeasy.net (qmail-ldap-1.03) with RC4-SHA encrypted
	SMTP for <grub-devel@gnu.org>; 8 Dec 2005 06:08:08 -0000
Mime-Version: 1.0 (Apple Message framework v746.2)
Content-Transfer-Encoding: 7bit
Message-Id: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Andre Smith <andre-smith@speakeasy.net>
Date: Thu, 8 Dec 2005 01:10:19 -0500
X-Mailer: Apple Mail (2.746.2)
Subject: GRUB2 Build on Mac OS X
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
X-List-Received-Date: Thu, 08 Dec 2005 06:08:33 -0000

The GRUB2 build fails on Mac OS X, due to non-support of nested  
functions in GCC on OS X. The reasoning behind this, the GCC  
implementation of nested functions uses stack based execution.  
Hackers use buffer overflows, along with stack based execution, to  
exploit weaknesses in poorly written code. Apple has decided to  
disable nested function support until a volunteer has patched GCC  
with a non-stack based implementation of nested functions.

I would like to see the PowerPC port of Open Solaris build on Mac  
hardware. I have been working on patches for the code that uses  
nested functions in the GRUB2 project and I would like get some  
feedback from the list. I would also like to solicit help in testing  
the patches against the official tree for regression testing.

Thanks,
Andre



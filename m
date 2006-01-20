Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ezkiv-0003qX-Oc
	for mharc-grub-devel@gnu.org; Thu, 19 Jan 2006 20:05:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ezkiu-0003qF-0e
	for grub-devel@gnu.org; Thu, 19 Jan 2006 20:05:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ezkil-0003mH-Ks
	for grub-devel@gnu.org; Thu, 19 Jan 2006 20:05:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ezkil-0003m1-BB
	for grub-devel@gnu.org; Thu, 19 Jan 2006 20:05:43 -0500
Received: from [61.9.204.141] (helo=bridgehq-mail.bridgehq.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Ezkmr-0006xa-Cn
	for grub-devel@gnu.org; Thu, 19 Jan 2006 20:09:59 -0500
Received: by bridgehq-mail.bridgehq.com (Postfix, from userid 508)
	id CBFF31A12A; Fri, 20 Jan 2006 12:02:40 +1100 (EST)
Received: from localhost (localhost [127.0.0.1])
	by bridgehq-mail.bridgehq.com (Postfix) with ESMTP id CCFD41A129
	for <grub-devel@gnu.org>; Fri, 20 Jan 2006 12:02:36 +1100 (EST)
Received: from [10.30.0.50] (unknown [203.6.160.1])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by bridgehq-mail.bridgehq.com (Postfix) with ESMTP id 127331A12A
	for <grub-devel@gnu.org>; Fri, 20 Jan 2006 12:02:32 +1100 (EST)
Message-ID: <43D03698.2040403@yahoo.com.au>
Date: Fri, 20 Jan 2006 12:02:16 +1100
From: Tony and Robyn Lewis <gnutered@yahoo.com.au>
User-Agent: Mozilla Thunderbird 1.0.7 (X11/20051013)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: by AMaViS 0.3.12
Subject: GRUB failing with Xen Live CD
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
X-List-Received-Date: Fri, 20 Jan 2006 01:05:52 -0000

Hi folks,

I'm trying to get the Xen Live CD working on my Acer laptop, but it 
drops out at the "grub>" prompt, and I am unable to go further.

I raised a Xen bug about it: 
http://bugzilla.xensource.com/bugzilla/show_bug.cgi?id=464

Short version: the CD burn is good (works in other hardware, and under 
QEMU); the hardware is good (able to access the CD, run the CD under 
QEMU).  I wonder if it's a GRUB issue.

How might I debug / investigate the GRUB issues further?

Should I raise a bug against GRUB?

TIA,

Tony Lewis




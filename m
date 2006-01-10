Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EwAEx-0005jV-63
	for mharc-grub-devel@gnu.org; Mon, 09 Jan 2006 22:32:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EwAEv-0005hh-1D
	for grub-devel@gnu.org; Mon, 09 Jan 2006 22:32:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EwAEq-0005eX-E1
	for grub-devel@gnu.org; Mon, 09 Jan 2006 22:32:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EwAEq-0005eU-C5
	for grub-devel@gnu.org; Mon, 09 Jan 2006 22:32:00 -0500
Received: from [218.216.67.44] (helo=s93.xrea.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EwAHD-0007dE-QC
	for grub-devel@gnu.org; Mon, 09 Jan 2006 22:34:28 -0500
Received: (qmail 26813 invoked by uid 89); 10 Jan 2006 12:29:53 +0900
Received: from unknown (HELO bbb-jz5c7z9hn9y.digitalinfra.co.jp)
	(218.219.209.145)
	by 192.168.1.176 with SMTP; 10 Jan 2006 12:29:53 +0900
Message-Id: <200601100330.AA00637@bbb-jz5c7z9hn9y.digitalinfra.co.jp>
From: Jun OKAJIMA <okajima@digitalinfra.co.jp>
Date: Tue, 10 Jan 2006 12:30:09 +0900
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <43C30406.1060906@m17n.org>
References: <43C30406.1060906@m17n.org>
MIME-Version: 1.0
X-Mailer: AL-Mail32 Version 1.13
Content-Type: text/plain; charset=us-ascii
Subject: Re: Networking status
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
X-List-Received-Date: Tue, 10 Jan 2006 03:32:05 -0000

>
>FWIW, I developed a boot loader for M32R architecture which supports
>HTTP download: http://www.gniibe.org/software/m32r-g00ff-20060107.tar.gz
>


Dont get me wrong if my question is wrong   --- I dont know about
grub developmet so much. But, I have one question.

Why you dont use kexec() but grub?
I mean, first you boot a tiny linux kernel with kexec() patch.
A candidate is like linux-tiny. Then you wget to a desired kernel,
then kexec() it. What is wrong with this approach?

I believe implementing much function to boot loader is not so good idea.

                 --- Okajima, Jun. Tokyo, Japan.

URLs:
http://www.selenic.com/linux-tiny/



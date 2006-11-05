Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GgpU7-0003at-Oy
	for mharc-grub-devel@gnu.org; Sun, 05 Nov 2006 16:24:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GgpU6-0003Yr-AA
	for grub-devel@gnu.org; Sun, 05 Nov 2006 16:24:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GgpU2-0003Qz-3l
	for grub-devel@gnu.org; Sun, 05 Nov 2006 16:24:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GgpU1-0003Qg-TU
	for grub-devel@gnu.org; Sun, 05 Nov 2006 16:24:49 -0500
Received: from [66.249.92.174] (helo=ug-out-1314.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GgpU1-00050L-S4
	for grub-devel@gnu.org; Sun, 05 Nov 2006 16:24:50 -0500
Received: by ug-out-1314.google.com with SMTP id j3so804038ugf
	for <grub-devel@gnu.org>; Sun, 05 Nov 2006 13:24:48 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=bV1fUwiGoangqO3jrTsrvOOr7XFEtdnmwYcsbuhCab9M3JmXi27BKTn8q3psar5pBHutzYAwaDBzJR5soGS23d+5SDfB47JZvjxB3INH6MbHwFNvI1Rl8fCzPo25VIDAa3k1UqqF73jGuiVMlM8u28L9G3Pz1hXw9L18G3dogOc=
Received: by 10.67.22.7 with SMTP id z7mr6289715ugi.1162761888602;
	Sun, 05 Nov 2006 13:24:48 -0800 (PST)
Received: by 10.67.92.18 with HTTP; Sun, 5 Nov 2006 13:24:48 -0800 (PST)
Message-ID: <1d09f8b80611051324j51002aco39be9d26194bc18f@mail.gmail.com>
Date: Sun, 5 Nov 2006 16:24:48 -0500
From: "Will Buik" <willbuik@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Subject: Cross compiling GRUB 1.95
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
X-List-Received-Date: Sun, 05 Nov 2006 21:24:54 -0000

I am trying to cross compile GRUB 1.95 from an i686 linux system to an
i686 linux uclibc system.  However, when I run the configure script I
get the error:

checking if GCC has the regparm=3 bug... configure: error: cannot run
test program while cross compiling

How can I bypass this test or otherwise get it to compile?



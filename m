Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNvus-0000HM-Vi
	for mharc-grub-devel@gnu.org; Sat, 09 Feb 2008 15:03:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNvuq-0000FX-TB
	for grub-devel@gnu.org; Sat, 09 Feb 2008 15:03:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNvup-0000Dv-PQ
	for grub-devel@gnu.org; Sat, 09 Feb 2008 15:03:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNvup-0000Dd-GC
	for grub-devel@gnu.org; Sat, 09 Feb 2008 15:03:11 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JNvup-0002fk-2F
	for grub-devel@gnu.org; Sat, 09 Feb 2008 15:03:11 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 59CC13EB24
	for <grub-devel@gnu.org>; Sat,  9 Feb 2008 21:10:23 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 9 Feb 2008 21:03:09 +0100
User-Agent: KMail/1.9.4
References: <20080208161855.GA19377@thorin>
In-Reply-To: <20080208161855.GA19377@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200802092103.09542.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] if timeout is set to zero, don't bother drawing the menu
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
X-List-Received-Date: Sat, 09 Feb 2008 20:03:13 -0000

On Friday 08 February 2008 17:18, Robert Millan wrote:
> Fixes an ugly result of setting timeout=0.
>
> When this is combined with the "sleep" patch I just sent, user can
> implement hiddenmenu-like functionality via scripting:
>
> echo -n "Press `ESC' to enter the menu... "
> if sleep -v -i 10 ; then
>   set timeout=10
> else
>   set timeout=0
> fi

I think this is a bit strange. I don't think anybody expects that "sleep" 
outputs a counter or is interrupted by a key input. It is too different from 
POSIX's sleep.

My preference is rather to extend "read". Bash's "read" accepts a timeout and 
some other options.

Okuji



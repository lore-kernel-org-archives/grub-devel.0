Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLjKv-0008AG-9r
	for mharc-grub-devel@gnu.org; Sun, 03 Feb 2008 13:13:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLjKt-00089i-NV
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:12:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLjKs-00088z-BB
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:12:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLjKs-00088w-5G
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:12:58 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JLjKr-0002pF-UG
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:12:58 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 03 Feb 2008 13:12:56 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 03 Feb 2008
	13:12:56 -0500
Message-ID: <20080203131256.lsidtn8c2s0oss44@webmail.spamcop.net>
Date: Sun, 03 Feb 2008 13:12:56 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, "Yoshinori K. Okuji"
	<okuji@enbug.org>
References: <1202058946.12671.7.camel@rd> <200802031834.45898.okuji@enbug.org>
In-Reply-To: <200802031834.45898.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [PATCH] Fix boot device in chainloader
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
X-List-Received-Date: Sun, 03 Feb 2008 18:13:00 -0000

Quoting "Yoshinori K. Okuji" <okuji@enbug.org>:

> On Sunday 03 February 2008 18:15, Pavel Roskin wrote:
>> That's a very serious bug, which prevents Windows Vista from loading
>> (and perhaps many other OSes depend on it too).  Applying the patch
>> fixes it.  The patch needs to be applied before 1.96 is released, if
>> possible.
>
> Sorry that it's a bit too late. But thank you for finding this bug. Please go
> ahead.

Committed.  Hopefully 1.97 won't take too long :)

-- 
Regards,
Pavel Roskin



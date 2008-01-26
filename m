Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JIrMp-0005h6-Gu
	for mharc-grub-devel@gnu.org; Sat, 26 Jan 2008 15:11:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JIrMn-0005g9-FN
	for grub-devel@gnu.org; Sat, 26 Jan 2008 15:11:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JIrMl-0005dj-OY
	for grub-devel@gnu.org; Sat, 26 Jan 2008 15:11:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JIrMl-0005dg-Hz
	for grub-devel@gnu.org; Sat, 26 Jan 2008 15:11:03 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JIrMl-00073c-E0
	for grub-devel@gnu.org; Sat, 26 Jan 2008 15:11:03 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 26 Jan 2008 15:11:02 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sat, 26 Jan 2008
	15:11:02 -0500
Message-ID: <20080126151102.lo2xgh1bi88ksw4k@webmail.spamcop.net>
Date: Sat, 26 Jan 2008 15:11:02 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20080126194444.16214.26226.stgit@dv.roinet.com>
	<20080126195937.GC6486@thorin>
In-Reply-To: <20080126195937.GC6486@thorin>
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
Subject: Re: [PATCH] Don't abort if prefix is not set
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
X-List-Received-Date: Sat, 26 Jan 2008 20:11:06 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

>> +  if (! grub_dl_dir) {
>> +    grub_error (GRUB_ERR_FILE_NOT_FOUND, "\"prefix\" is not set");
>> +    return 0;
>
> Seems fine, but are you sure this error is handled somewhere?

If prefix is not set, the module is not loaded.  What other handling  
do we need?

I found that prefix would not be set on PowerPC if /memory/available  
is missing.  Even though I have a better workaround for it now, I  
still think that aborting for such minor reason is wrong.  After all,  
the user may unset prefix.

-- 
Regards,
Pavel Roskin



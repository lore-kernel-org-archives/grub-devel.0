Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JIrgj-0006sw-Gk
	for mharc-grub-devel@gnu.org; Sat, 26 Jan 2008 15:31:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JIrgg-0006sX-PA
	for grub-devel@gnu.org; Sat, 26 Jan 2008 15:31:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JIrge-0006sL-CJ
	for grub-devel@gnu.org; Sat, 26 Jan 2008 15:31:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JIrge-0006sI-6Z
	for grub-devel@gnu.org; Sat, 26 Jan 2008 15:31:36 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JIrge-0004cw-3f
	for grub-devel@gnu.org; Sat, 26 Jan 2008 15:31:36 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 26 Jan 2008 15:31:34 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sat, 26 Jan 2008
	15:31:34 -0500
Message-ID: <20080126153134.cvlkgjudc04w08co@webmail.spamcop.net>
Date: Sat, 26 Jan 2008 15:31:34 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20080126194444.16214.26226.stgit@dv.roinet.com>
	<20080126195937.GC6486@thorin>
	<20080126151102.lo2xgh1bi88ksw4k@webmail.spamcop.net>
	<20080126202457.GA7323@thorin>
In-Reply-To: <20080126202457.GA7323@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Sat, 26 Jan 2008 20:31:39 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Sat, Jan 26, 2008 at 03:11:02PM -0500, Pavel Roskin wrote:
>> Quoting Robert Millan <rmh@aybabtu.com>:
>>
>> >>+  if (! grub_dl_dir) {
>> >>+    grub_error (GRUB_ERR_FILE_NOT_FOUND, "\"prefix\" is not set");
>> >>+    return 0;
>> >
>> >Seems fine, but are you sure this error is handled somewhere?
>>
>> If prefix is not set, the module is not loaded.  What other handling
>> do we need?
>
> What I mean is, is the error message printed?  I recall it had to be handl=
ed
> somewhere.  Or maybe I'm confused...

It's printed.  Tested with grub-emu and in qemu.

>> I found that prefix would not be set on PowerPC if /memory/available
>> is missing.
>
> Sounds strange.. how is that so?

Because the environment is allocated in the heap, I believe.

>> Even though I have a better workaround for it now, I
>> still think that aborting for such minor reason is wrong.  After all,
>> the user may unset prefix.
>
> Agreed..

Applying.

--=20
Regards,
Pavel Roskin



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLzkK-0004lJ-Ck
	for mharc-grub-devel@gnu.org; Wed, 01 Jul 2009 09:21:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLzkI-0004iJ-0L
	for grub-devel@gnu.org; Wed, 01 Jul 2009 09:21:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLzkD-0004dL-DE
	for grub-devel@gnu.org; Wed, 01 Jul 2009 09:21:05 -0400
Received: from [199.232.76.173] (port=59686 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLzkD-0004dD-44
	for grub-devel@gnu.org; Wed, 01 Jul 2009 09:21:01 -0400
Received: from c60.cesmail.net ([216.154.195.49]:58564)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MLzkC-0000zk-J4
	for grub-devel@gnu.org; Wed, 01 Jul 2009 09:21:00 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 01 Jul 2009 09:20:46 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 01 Jul 2009
	09:20:49 -0400
Message-ID: <20090701092049.0s8j20jmw0o8cggg-cebfxv@webmail.spamcop.net>
Date: Wed, 01 Jul 2009 09:20:49 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20090701003502.25373.82948.stgit@mj.roinet.com>
	<20090701003509.25373.35314.stgit@mj.roinet.com>
	<20090701131025.GD17770@thorin>
In-Reply-To: <20090701131025.GD17770@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 2/3] Don't put modules without dependencies into
	moddep.lst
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
X-List-Received-Date: Wed, 01 Jul 2009 13:21:06 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Tue, Jun 30, 2009 at 08:35:09PM -0400, Pavel Roskin wrote:
>> +    if (modlist != "") {
>
> Are you sure this does what you expect?  I read it as "compare this
> char * with this const char *", which will always return false.

Yes, this check does the right thing.  And we do the same thing elsewhere:

if (depmod != "kernel" && depmod != mod)

Even the gawk info page has it:

if ($(NF+1) != "")

It works with POSIXLY_CORRECT too.

-- 
Regards,
Pavel Roskin



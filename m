Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0Xc3-00086v-Jr
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 06:40:43 -0400
Received: from [140.186.70.92] (port=50031 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0Xc0-00086o-3S
	for grub-devel@gnu.org; Tue, 28 Sep 2010 06:40:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1P0Xbw-0006cL-0q
	for grub-devel@gnu.org; Tue, 28 Sep 2010 06:40:40 -0400
Received: from web113214.mail.gq1.yahoo.com ([98.136.164.167]:28282)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1P0Xbv-0006cC-O2
	for grub-devel@gnu.org; Tue, 28 Sep 2010 06:40:35 -0400
Received: (qmail 16789 invoked by uid 60001); 28 Sep 2010 10:40:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1285670434; bh=b4L5GDtWT6QIsUkpkaSOWlCsavESFvWSNOP3fQZieXU=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=q/v57oqSKSS0+V1pPtNTgEUEXdNIl6mIzLmx9kp90qYaNZ/EN1G0Fkx2MUjl542fJtKqeNjMlspS9e4M8i5qCGgSxtC4boRcP0dKp169EEl8oh1XULN1vCjN992C8Tk57anP4xAveOYmlzyyFC+XvtQtzcBfuDnwYI08WDNvqVo=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=wvz7BypYBhi31b2YAn+HNMtUaEJLzgrUaM8VbvvL3lkbidsqkLL/cF0me8yJLp+KnhUFAUDxwsnfuc83P/gkoxgSA97nvodWbxhPM1NzEpba+ZnhxZDFP11js1DvPkplWZp9rg0woQ7cMoNLgjM/cNANchnBu1ZlGyrXyM4Djqs=;
Message-ID: <682000.8639.qm@web113214.mail.gq1.yahoo.com>
X-YMail-OSG: c0lHDFIVM1npWSz5w4U8TuncFslgZ8Gy.clhkFiwUYgYLdP
	HbNQCBhi6FRGry5rrogx4nZXIsDnQaEUvATryoqrloC32VxavLEVKDTYIuO1
	Ik6SD.X1djho1NVbv7BY3ElZCxQIBpkpYO.TdE04MgqJYvUtIPVrAFo16LkN
	whS9.si2YZ8v.IfdNAfc94Hj5f5FnmcwTmNCYkLoLmCmMtT0wGfwfV1nHszJ
	RSmZ7LMfzWUXOVZDTUu8Cmf0DM5m8VB0-
Received: from [86.123.128.64] by web113214.mail.gq1.yahoo.com via HTTP;
	Tue, 28 Sep 2010 03:40:34 PDT
X-Mailer: YahooMailRC/497 YahooMailWebService/0.8.105.279950
References: <20100923221923.GA21862@riva.ucam.org>
	<20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>
	<E1Oz8yL-0005zn-29@fencepost.gnu.org>
	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
	<197110.28172.qm@web113213.mail.gq1.yahoo.com>
	<20100928080423.GN21862@riva.ucam.org>
	<897967.51633.qm@web113214.mail.gq1.yahoo.com>
	<20100928094129.GO21862@riva.ucam.org>
	<850483.40307.qm@web113207.mail.gq1.yahoo.com>
	<20100928102556.GP21862@riva.ucam.org>
Date: Tue, 28 Sep 2010 03:40:34 -0700 (PDT)
From: Bogdan <love4boobies@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100928102556.GP21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
Subject: Re: Guidance on conflicts between GNU GRUB and proprietary software
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Sep 2010 10:40:41 -0000

> EDD is still INT 13h, last I checked - just function 42h rather than 2h.

> We use that.  Nevertheless, we still get occasional reports of problems
> due to BIOS limitations.

That's why I used the term "conventional INT 13h interface."

> Moving partitions in an OS installer as a prerequisite for actually
> working properly (which is a large part of what I care about given my
> work on Debian and Ubuntu) is far too unsafe, especially if the size of
> the partition exceeds half the size of the disk, as it often will.

Unfortunately, it's the only solution I can think of at the present time. GRUB 
can't interpret all file systems and having a data base of all applications that 
mess with the boot track is even worse IMO.

> Users can of course ask for it if they're clueful, but clueful users are
> unlikely to run into this problem in the first place!

That's a good point. 

Cheers,
Bogdan



      


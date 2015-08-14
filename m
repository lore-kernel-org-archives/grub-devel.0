Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZQF5X-0006Ss-11
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2015 09:32:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53352)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1ZQF5P-0006Ro-8x
	for grub-devel@gnu.org; Fri, 14 Aug 2015 09:32:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1ZQF5O-00087k-DF
	for grub-devel@gnu.org; Fri, 14 Aug 2015 09:31:55 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::12]:44273)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1ZQF5O-00085W-4F
	for grub-devel@gnu.org; Fri, 14 Aug 2015 09:31:54 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1439559111; l=147;
	s=domk; d=aepfle.de;
	h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Subject:To:From:Date;
	bh=c20TKbBo2HyjFFhX/JwrHznMYjO3ZsMd3cLvzG3FdI4=;
	b=tnkrmDClYGJy4kFtYsC/ETLvqbmEh+Rb7Fa1YtlismoyKGDyBV6wkAuR0NpGrJDcH8i
	Xmrj8eYNDg5ZhySOn7on5H5195grfDjIdElA98pao0Yze0GdQtXgpa4QI7rRpjx5VkWq4
	IIu9/mkshweoc0OXiHf2MLzdC5/1pOWvZx0=
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+yackYocTD1iAi8x+OWi/zfN1cLnDYRx5RV2Il4HhzTJmMoxg6b+K07a0JU2SSdrFgy8=
X-RZG-CLASS-ID: mo00
Received: from probook.fritz.box ([2001:a62:eb:9301:1ec1:deff:feb9:bb48])
	by smtp.strato.de (RZmta 37.9 AUTH) with ESMTPSA id V00d26r7EDIWCOj
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve secp521r1
	with 521 ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Fri, 14 Aug 2015 15:18:32 +0200 (CEST)
Received: by probook.fritz.box (Postfix, from userid 1000)
	id 11F5E503E3; Fri, 14 Aug 2015 15:18:31 +0200 (CEST)
Date: Fri, 14 Aug 2015 15:18:31 +0200
From: Olaf Hering <olaf@aepfle.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: i386-pc target and no block lists
Message-ID: <20150814131831.GA10554@aepfle.de>
References: <20150814122923.GA14446@aepfle.de>
	<20150814123230.GA6991@aepfle.de>
	<CAA91j0V5S+O9jDy8uFw8G_VqJ5EMkwOer=6JFsG4xvAeeE0WPw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAA91j0V5S+O9jDy8uFw8G_VqJ5EMkwOer=6JFsG4xvAeeE0WPw@mail.gmail.com>
User-Agent: Mutt/1.5.23 (2015-06-26)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:238:20a:202:5300::12
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 14 Aug 2015 13:32:01 -0000

On Fri, Aug 14, Andrei Borzenkov wrote:

> And the question is?

The question was graylisted, and then forced to fail. Or whatever...

Olaf


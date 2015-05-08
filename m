Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YqgXK-000171-GO
	for mharc-grub-devel@gnu.org; Fri, 08 May 2015 07:33:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35855)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YqgXI-00016u-6P
	for grub-devel@gnu.org; Fri, 08 May 2015 07:33:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YqgXH-0001bH-39
	for grub-devel@gnu.org; Fri, 08 May 2015 07:33:44 -0400
Received: from mail-qg0-x232.google.com ([2607:f8b0:400d:c04::232]:34829)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YqgXG-0001bC-W9
	for grub-devel@gnu.org; Fri, 08 May 2015 07:33:43 -0400
Received: by qgej70 with SMTP id j70so34746621qge.2
	for <grub-devel@gnu.org>; Fri, 08 May 2015 04:33:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=01FSnIc6K+S1TNDfNRehUo7UlcoZRqO05CWIKPvfptQ=;
	b=pUN9PYmxLx2Z9lbL25BZ2PbpAoSfs4X9g66yS9rXT7Zc+R/wexB73i6xeUQwfXR5qZ
	OfnHslM4/brMFu+5Ygjtep+C946EP2WhmANe7R0sSZZyadchFRqE/W+EdjqycYnUZAxc
	fxENSI04O/RPHUMH6MOHLSbpt1NowOw//HXwRD4coVHBEFYAVu50bFNf27s3J4IAOK4e
	DXBdSBOi0ZFUBwq0jmLsPN6YBf0KMnZf5sR4qVzxWjJuA9mCGw4dQHivTpmu4eewRSTy
	dfuuVbC7zKLaj47wng4oYyzcHSPTqPl3Fhm05QYhu49bxvIHRfj3k1BCHHxXw6CAERuN
	ODLA==
MIME-Version: 1.0
X-Received: by 10.55.43.83 with SMTP id r80mr6905223qkh.80.1431084822574; Fri,
	08 May 2015 04:33:42 -0700 (PDT)
Received: by 10.140.142.79 with HTTP; Fri, 8 May 2015 04:33:42 -0700 (PDT)
In-Reply-To: <20150508111515.GA5612@aepfle.de>
References: <20150429162800.GA32494@aepfle.de>
	<CAEaD8JONcdttsSYvNYNLEXedCqnGti8aMY2Hu+W9DQXaZ5h6Xg@mail.gmail.com>
	<20150429164921.GA9393@aepfle.de> <554B7A74.7010404@gmail.com>
	<20150507145426.GA26929@aepfle.de> <554B7DBA.8060501@gmail.com>
	<CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
	<554B830A.8040400@gmail.com> <20150508100958.GA13979@aepfle.de>
	<CAEaD8JOVmj8EemMNUZmjNT0eGA=Odc6W9k6zB04aXsJimrcVgw@mail.gmail.com>
	<20150508111515.GA5612@aepfle.de>
Date: Fri, 8 May 2015 14:33:42 +0300
Message-ID: <CAA91j0WO0OOpdw6X0wLWFdM2iR=Lmt5TVqjguH=rGf-QgfnpGg@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::232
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
X-List-Received-Date: Fri, 08 May 2015 11:33:45 -0000

On Fri, May 8, 2015 at 2:15 PM, Olaf Hering <olaf@aepfle.de> wrote:
> On Fri, May 08, Vladimir 'phcoder' Serbinenko wrote:
>
>> That's not the plan which is pushed by xen guys. They propose to make grub
>> stored on dom0 to just load grub from a predefined place in domU. This I.a.
>> allows easier upgrade of bootloader for distros as they don't have to worry
>> about dom0 having very old grub.
>
> Thats news, where was that proposed and discussed?
>

http://xenbits.xen.org/docs/unstable/misc/x86-xenpv-bootloader.html


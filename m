Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2wfu-0005AZ-FX
	for mharc-grub-devel@gnu.org; Tue, 14 Jan 2014 00:36:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51629)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2wfs-0005AL-4U
	for grub-devel@gnu.org; Tue, 14 Jan 2014 00:36:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2wfo-0002FI-4k
	for grub-devel@gnu.org; Tue, 14 Jan 2014 00:36:28 -0500
Received: from mail-we0-x234.google.com ([2a00:1450:400c:c03::234]:64072)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W2wfn-0002Ey-UM
	for grub-devel@gnu.org; Tue, 14 Jan 2014 00:36:24 -0500
Received: by mail-we0-f180.google.com with SMTP id q59so1649861wes.25
	for <grub-devel@gnu.org>; Mon, 13 Jan 2014 21:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=udYQ9xyZCnedo1hq9hFoSrNSAn6ai+2PSvfWWNcEPM4=;
	b=aWYkPN9LrFeTiph2IHIfk5p29VHr60LEr0+T/4rXsLgs8dWGli8AkwkTESui+YHdZ/
	wyeRT5fXqRvgyvhM9TCTTpdFdww4+si0l6M2Q9PJlqrM7RHDNaynSRcjl3ie+QWdChTy
	o1CW7rZ7MSO6fvIINIRWTFxd2FoLQ8oNlxIxj3PU6cuVaVTMmYRVEV4K7L1riWXtF1Wh
	BC65V30MVxNphgWYMX8f4QY/bq1oqlLgze8WRvSzoc7QZubcmzXpt+KSQYSsyyKfYOaU
	S91/K9Z/loxQorQpPVc3856RMxPWsOVV4Lj+rzdoGfrdrfN3F5xQ1+JjTTtKBWGV/niS
	fjrg==
MIME-Version: 1.0
X-Received: by 10.194.219.232 with SMTP id pr8mr24906085wjc.6.1389677782863;
	Mon, 13 Jan 2014 21:36:22 -0800 (PST)
Received: by 10.216.237.133 with HTTP; Mon, 13 Jan 2014 21:36:22 -0800 (PST)
In-Reply-To: <OFACD1AC8C.F99E47D2-ON87257C5F.007497A6-86257C5F.00760FEE@us.ibm.com>
References: <OF558EC96A.626A4FF8-ON87257C5C.00610894-86257C5C.0062CA1C@us.ibm.com>
	<20140110235252.2e009052@opensuse.site>
	<20140113125207.GA9599@riva.ucam.org>
	<OFACD1AC8C.F99E47D2-ON87257C5F.007497A6-86257C5F.00760FEE@us.ibm.com>
Date: Tue, 14 Jan 2014 09:36:22 +0400
Message-ID: <CAA91j0UfE0oPSURqcFK8-ngv_zWGV230jKRGhB2wGJP=OiVWWA@mail.gmail.com>
Subject: Re: [PATCH] Adding Bi-Endian 32-bit and 64-bit Support to the Grub
	ELF Parser
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::234
Cc: tbberry@us.ibm.com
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
X-List-Received-Date: Tue, 14 Jan 2014 05:36:29 -0000

On Tue, Jan 14, 2014 at 1:29 AM, Tomohiro B Berry <tbberry@us.ibm.com> wrote:
> Hi Colin,
>
> After some testing, it seems that Grub is able to boot the kernel just fine
> with an initrd with only these changes.  The initrd is loaded into memory
> while still in BE mode and it looks like the jump is handled in the
> firmware, so the address and size still have to be in big endian mode (and
> in fact byte swapping them on the grub side breaks the boot process).  So it
> looks like the initrd will not be a problem in this case.
>

it would still be good to explicitly restrict it to platforms known to
support it.


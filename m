Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrmXW-0005iA-IC
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 08:10:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50131)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YrmXU-0005i4-L3
	for grub-devel@gnu.org; Mon, 11 May 2015 08:10:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YrmXP-0007Eg-Ks
	for grub-devel@gnu.org; Mon, 11 May 2015 08:10:28 -0400
Received: from mail-oi0-x232.google.com ([2607:f8b0:4003:c06::232]:35553)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YrmXP-0007EP-GD
	for grub-devel@gnu.org; Mon, 11 May 2015 08:10:23 -0400
Received: by oign205 with SMTP id n205so102211183oig.2
	for <grub-devel@gnu.org>; Mon, 11 May 2015 05:10:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=TFQVScxch/38Mk4z0Hza3ETvCPNfzDIOIb6P0pg36RI=;
	b=YPFGgzSja047J2vnWMjrCWSwXqk4h1pnOQ5ov8S/puGscZQuFBHKUWrxsjhjC45aPV
	QEHP5iWrycbfbP93XVKTzJx53yWyRVMNe/TGP0yQ8gbkWdJMPbCTLDt2OgFgV1QtZ1Qs
	k9OZ9ai27tTkHYIXMW400gdJePyjjzvhIQcKfJqHO7YzH+1/FRd1JCN0I1PxyHKQrCO1
	AqPIb3C1uF18/wTvo/cdyeySoZcirfJXzGE6qv5GTMGkzrB41MovcNcdBBp9mJHCKz6x
	kV5FXmAYrGrpIQwUFweeA7x/97XYGwtU4BrjFUIffDVQ+RMKJTsy2P3SzaaNwDLoYcxk
	GQbw==
X-Received: by 10.202.186.214 with SMTP id k205mr7357417oif.10.1431346222708; 
	Mon, 11 May 2015 05:10:22 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com (charybdis-ext.suse.de.
	[195.135.221.2])
	by mx.google.com with ESMTPSA id x18sm8733628oep.1.2015.05.11.05.10.21
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 11 May 2015 05:10:21 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Mon, 11 May 2015 20:01:29 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Parse commandline in grub-xen
Message-ID: <20150511120129.GA7530@linux-dsax.tai.apac.novell.com>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
	<20150511110143.GA3595@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20150511110143.GA3595@aepfle.de>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::232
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
X-List-Received-Date: Mon, 11 May 2015 12:10:29 -0000

On Mon, May 11, 2015 at 01:01:43PM +0200, Olaf Hering wrote:
> On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
> 
> > Do you really own all those installs to be able to speak on behalf of all of
> > them?
> 
> Since there is zero upstream support for anything regarding grub xen
> distros are forced to provide their own grub-xen binary for dom0. This

I'd like to hear from upstream whether they consider to provide host
tools for setting up xen pv loaders from xen domU config? The
grub-mkstandalone has done part of the job but is not automated for the
config.

The extra= can be passing to the pvgrub2's config by the utils and is
from difference layer.

Thanks,
Michael


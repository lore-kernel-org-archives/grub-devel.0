Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yn1b2-0001eL-KR
	for mharc-grub-devel@gnu.org; Tue, 28 Apr 2015 05:14:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40948)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Yn1az-0001YA-Pt
	for grub-devel@gnu.org; Tue, 28 Apr 2015 05:14:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Yn1au-0001by-Or
	for grub-devel@gnu.org; Tue, 28 Apr 2015 05:14:25 -0400
Received: from mail-ob0-x229.google.com ([2607:f8b0:4003:c01::229]:32901)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Yn1HB-0002r0-Nt
	for grub-devel@gnu.org; Tue, 28 Apr 2015 04:53:57 -0400
Received: by oblw8 with SMTP id w8so103320846obl.0
	for <grub-devel@gnu.org>; Tue, 28 Apr 2015 01:53:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=17iE8J4F+ubUlvGvwvmP69EWPIohLxbP+kVABike4a8=;
	b=oOdwzBn2HBoyQWHzmFQDJMkkCM3ti2eqcpO0dUqR+22oQdUC2rnqqXdH1rhIwRaS+/
	M+uLQRSQSxp7ONOyp9kmj5/vcV+SyCy9i67w+yvdrXCcUCmN0SsvsNY8sIi35GABfpxg
	WR+n9AwMP4b92YSuIkxyudZjH4spUFHtceZcAw/o4BmoATms8ZroLGwFvcA6CPSt5tVI
	s3+oSLnCdtAQ9C58+PR2okRxzMimqqWlIn2b1UpmSop656WIRby9OH4Kslkcfj9aXB5k
	wDktNH+kX9wbPZ/s+tYsWL35kOFE76PREPAw/vD/OXsHF6ang5JbGi311IHV+hc8PARu
	95yg==
X-Received: by 10.182.27.103 with SMTP id s7mr13735580obg.2.1430211236837;
	Tue, 28 Apr 2015 01:53:56 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com ([203.192.156.9])
	by mx.google.com with ESMTPSA id
	l140sm12869415oig.20.2015.04.28.01.53.54
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 28 Apr 2015 01:53:56 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 28 Apr 2015 16:45:05 +0800
From: Michael Chang <mchang@suse.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [edk2] [PATCH 2/2] efinet: fix lost packets due to active MNP
	instances
Message-ID: <20150428084504.GF18130@linux-dsax.tai.apac.novell.com>
References: <1429430471-7229-1-git-send-email-arvidjaar@gmail.com>
	<1429430471-7229-2-git-send-email-arvidjaar@gmail.com>
	<20150420063000.GA19089@linux-dsax.tai.apac.novell.com>
	<20150421061254.GA19491@linux-dsax.tai.apac.novell.com>
	<20150426094252.627285a6@opensuse.site>
	<20150427064716.GC7481@linux-dsax.tai.apac.novell.com>
	<20150428060302.GD18130@linux-dsax.tai.apac.novell.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20150428060302.GD18130@linux-dsax.tai.apac.novell.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::229
Cc: grub-devel@gnu.org, edk2-devel@lists.sourceforge.net, mmazur@kernel.pl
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
X-List-Received-Date: Tue, 28 Apr 2015 09:14:26 -0000

On Tue, Apr 28, 2015 at 02:03:02PM +0800, Michael Chang wrote:
> On Mon, Apr 27, 2015 at 02:47:16PM +0800, Michael Chang wrote:
> Apparently I made a mistake here, the exclusive open still fails.
> 
> It's in your new patch that can survive the failed exlusive open by
> keep using the non-exclusive open for simple network protocol.

Again, sorry to create all the mess here.

I just updated edk2/ovmf to svn 17187 and exlusive open now return
successfully for IPv6. The version previously used was svn 16398 and
also some self-complied version around it.

The edk2 upstream seems to have fixed the problem already.

Thanks,
Michael


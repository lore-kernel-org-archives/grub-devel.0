Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yrj5s-0003Yo-Qw
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 04:29:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59808)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1Yrj5q-0003On-Ay
	for grub-devel@gnu.org; Mon, 11 May 2015 04:29:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YriuE-0004Yu-B6
	for grub-devel@gnu.org; Mon, 11 May 2015 04:17:43 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::9]:36925)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YriuE-0004VQ-0p
	for grub-devel@gnu.org; Mon, 11 May 2015 04:17:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1431332259; l=523;
	s=domk; d=aepfle.de;
	h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Subject:To:From:Date;
	bh=8fVnNarZK7/wZsMdoOvCbPeXZEDCGfiHuF+mncAIgD8=;
	b=PT9uy4wssNrx+Cb61cTapOsqUVQt9GBgRX9m7HHDXgNi6gG5TEuY4ok7rbAZokeoGuv
	YIZkIUZuYqTTm9HpA8BLZtnV+GATku2MKnlaUBe3/WN49YimssrDcJGUF7ywi/ivKsixQ
	GcwabtkJbbJIxaGmgFmB4NCnir52FlmoJh8=
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+yackYocTD1iAi8x+OWi/zfN1cLnBYfssVY1SE5ClEYfb5sQvxDNUdfk3GFAM3xrxaZN0YQ==
X-RZG-CLASS-ID: mo00
Received: from probook.fritz.box ([2001:a60:10a3:eb01:1ec1:deff:feb9:bb48])
	by smtp.strato.de (RZmta 37.5 AUTH) with ESMTPSA id k05ce4r4B8BUAFC
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (curve sect571r1 with 571
	ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Mon, 11 May 2015 10:11:30 +0200 (CEST)
Received: by probook.fritz.box (Postfix, from userid 1000)
	id 47D3D502A7; Mon, 11 May 2015 10:11:30 +0200 (CEST)
Date: Mon, 11 May 2015 10:11:30 +0200
From: Olaf Hering <olaf@aepfle.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: cursor position does not follow output
Message-ID: <20150511081130.GA507@aepfle.de>
References: <20150508180551.GA3996@aepfle.de>
	<20150511074550.GA20847@aepfle.de>
	<CAEaD8JMyVw63WP10cgtvu+pRSWXXc11x8p=r8QAm=AMzaDVj5w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAEaD8JMyVw63WP10cgtvu+pRSWXXc11x8p=r8QAm=AMzaDVj5w@mail.gmail.com>
User-Agent: Mutt/1.5.22.rev6346 (2013-10-29)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:238:20a:202:5300::9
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
X-List-Received-Date: Mon, 11 May 2015 08:29:43 -0000

On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:

> It's not forced, it's default. Unfortunately there is no way to know terminal
> size on xen, so we assume 80x24 size.

In the environment where grub runs doing a query for the terminal size
should be reliable. I will see if whatever initviocons does can be
ported to grub.

> You cab specify a different size with terminfo -g parameter

Does that cmd actually work for you? With 'terminfo -g 200x50'
grub_cmd_terminfo gets called with argc == 0.

Olaf


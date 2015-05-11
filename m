Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrlVJ-0002ki-QD
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 07:04:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34296)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YrlVH-0002jl-Dm
	for grub-devel@gnu.org; Mon, 11 May 2015 07:04:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YrlVG-0000jq-Dl
	for grub-devel@gnu.org; Mon, 11 May 2015 07:04:07 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::12]:29398)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YrlVG-0000iq-68
	for grub-devel@gnu.org; Mon, 11 May 2015 07:04:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1431342245; l=167;
	s=domk; d=aepfle.de;
	h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Subject:To:From:Date;
	bh=aIOWS0/KxtWvf6SnJNSIuumZ4hv+rdeaHnFIqHD+dVg=;
	b=YnsqdhJA2ZEGV+HY0WDe5PzVYvtyyo4MHfiOxZ+6a0nayUHa2FsalFLcWwoHw5q0ZQ1
	hWmmlLpVUMeXIghyXoICNAVhJRzjUF77EPR/si5RL6JyZRGZuESfsS+mp/ZDCUvOLQFeG
	CSkmEBxom1xrtdCs7lyQJfV8xdFJgKJzA5M=
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+yackYocTD1iAi8x+OWi/zfN1cLnBYfssVY1SE5ClEYfb5sQvxDNUdfk3GFAM3xrxaZN0YQ==
X-RZG-CLASS-ID: mo00
Received: from probook.fritz.box ([2001:a60:10a3:eb01:1ec1:deff:feb9:bb48])
	by smtp.strato.de (RZmta 37.5 AUTH) with ESMTPSA id h04cdbr4BB45Hvt
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (curve sect571r1 with 571
	ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Mon, 11 May 2015 13:04:05 +0200 (CEST)
Received: by probook.fritz.box (Postfix, from userid 1000)
	id C6B80502A7; Mon, 11 May 2015 13:04:04 +0200 (CEST)
Date: Mon, 11 May 2015 13:04:04 +0200
From: Olaf Hering <olaf@aepfle.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: passing options to grub in xen,openfirmware and efi
Message-ID: <20150511110404.GA6346@aepfle.de>
References: <CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
	<554B830A.8040400@gmail.com> <20150508100958.GA13979@aepfle.de>
	<CAEaD8JOVmj8EemMNUZmjNT0eGA=Odc6W9k6zB04aXsJimrcVgw@mail.gmail.com>
	<20150508111515.GA5612@aepfle.de>
	<CAA91j0WO0OOpdw6X0wLWFdM2iR=Lmt5TVqjguH=rGf-QgfnpGg@mail.gmail.com>
	<20150511093646.GA17438@aepfle.de>
	<CAA91j0WN_+nW5dZWhzJhe-nDi=yViBZODrmiusBZSUvYS5X9fw@mail.gmail.com>
	<20150511104305.GB29233@aepfle.de>
	<CAEaD8JP0Fh5BQYwL-yoiPVXnHihWaX=2=gGu5zxqHoX0tjJ8sg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAEaD8JP0Fh5BQYwL-yoiPVXnHihWaX=2=gGu5zxqHoX0tjJ8sg@mail.gmail.com>
User-Agent: Mutt/1.5.22.rev6346 (2013-10-29)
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
X-List-Received-Date: Mon, 11 May 2015 11:04:08 -0000

On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:

> The patch has been reviewed upstream and needs improvement

I see no followup to v2 of the patch.

Olaf


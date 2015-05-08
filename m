Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YqgLP-0006Mi-By
	for mharc-grub-devel@gnu.org; Fri, 08 May 2015 07:21:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60278)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YqgLM-0006IV-KP
	for grub-devel@gnu.org; Fri, 08 May 2015 07:21:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YqgLI-0004f8-Oa
	for grub-devel@gnu.org; Fri, 08 May 2015 07:21:24 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::7]:37659)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1YqgLI-0004et-Eo
	for grub-devel@gnu.org; Fri, 08 May 2015 07:21:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1431084079; l=390;
	s=domk; d=aepfle.de;
	h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Subject:To:From:Date;
	bh=y962H+w+aDPh0nCOkjOle65Vw6bP08l38KbrC52n+uo=;
	b=wxGhwN4V1bqMHBCr+X/92sjlU6mXWyv6OQCoYEG/GaAm82sFV2pBcjuEOZuuGSs8i7D
	X3ddnXngreqpei2wIY9SuFW26AnyuujCgcSvQ1bpGmGXq4AMgeBoPA3jCRThQCiAhpZo2
	1xBhCnDUJvBQ9YkQTDpm7vtX6Hrj/obNvRY=
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+yackYocTD1iAi8x+OWi/zfN1cLnBYfssVY1SE5ClEYfb5sQvxDNUdfk3GFAM3xrxaZN0YQ==
X-RZG-CLASS-ID: mo00
Received: from probook.fritz.box ([2001:a60:10a3:eb01:1ec1:deff:feb9:bb48])
	by smtp.strato.de (RZmta 37.5 AUTH) with ESMTPSA id R01dc8r48BFGo0R
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (curve sect571r1 with 571
	ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Fri, 8 May 2015 13:15:16 +0200 (CEST)
Received: by probook.fritz.box (Postfix, from userid 1000)
	id DF806502A7; Fri,  8 May 2015 13:15:15 +0200 (CEST)
Date: Fri, 8 May 2015 13:15:15 +0200
From: Olaf Hering <olaf@aepfle.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: passing options to grub in xen,openfirmware and efi
Message-ID: <20150508111515.GA5612@aepfle.de>
References: <20150429162800.GA32494@aepfle.de>
	<CAEaD8JONcdttsSYvNYNLEXedCqnGti8aMY2Hu+W9DQXaZ5h6Xg@mail.gmail.com>
	<20150429164921.GA9393@aepfle.de> <554B7A74.7010404@gmail.com>
	<20150507145426.GA26929@aepfle.de> <554B7DBA.8060501@gmail.com>
	<CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
	<554B830A.8040400@gmail.com> <20150508100958.GA13979@aepfle.de>
	<CAEaD8JOVmj8EemMNUZmjNT0eGA=Odc6W9k6zB04aXsJimrcVgw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAEaD8JOVmj8EemMNUZmjNT0eGA=Odc6W9k6zB04aXsJimrcVgw@mail.gmail.com>
User-Agent: Mutt/1.5.22.rev6346 (2013-10-29)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:238:20a:202:5300::7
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
X-List-Received-Date: Fri, 08 May 2015 11:21:26 -0000

On Fri, May 08, Vladimir 'phcoder' Serbinenko wrote:

> That's not the plan which is pushed by xen guys. They propose to make grub
> stored on dom0 to just load grub from a predefined place in domU. This I.a.
> allows easier upgrade of bootloader for distros as they don't have to worry
> about dom0 having very old grub.

Thats news, where was that proposed and discussed?

Olaf


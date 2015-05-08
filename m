Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yqmes-0005dy-Vq
	for mharc-grub-devel@gnu.org; Fri, 08 May 2015 14:05:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33461)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1Yqmer-0005dq-Ff
	for grub-devel@gnu.org; Fri, 08 May 2015 14:05:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1Yqmep-0001jM-L2
	for grub-devel@gnu.org; Fri, 08 May 2015 14:05:57 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::3]:52109)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1Yqmep-0001ip-BL
	for grub-devel@gnu.org; Fri, 08 May 2015 14:05:55 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1431108352; l=346;
	s=domk; d=aepfle.de;
	h=Content-Disposition:Content-Type:MIME-Version:Subject:To:From:Date;
	bh=DYlSMuY4h98N6nM7NlMEGk4ZIG3Ddp2m0aMfxytuUrU=;
	b=k6c65Mg7AxKO35/C19e2TnneAuR8OgSkwImwGzV/QDNtjXdkLW8zWgVIIzM3TruaGPo
	HnlWNndclNQbEZmr/jLPtvv+1Kx07x3K+ihvGR6wgYIQ/7nca1NzFOgIRb3LMvakc6fsY
	1AN8SCMxFMo0cNFfAYmUSIO9Na00IkLsVMY=
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+yackYocTD1iAi8x+OWi/zfN1cLnBYfssVY1SE5ClEYfb5sQvxDNUdfk3GFAM3xrxaZN0YQ==
X-RZG-CLASS-ID: mo00
Received: from probook.fritz.box ([2001:a60:10a3:eb01:1ec1:deff:feb9:bb48])
	by smtp.strato.de (RZmta 37.5 AUTH) with ESMTPSA id 301062r48I5qoKv
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (curve sect571r1 with 571
	ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Fri, 8 May 2015 20:05:52 +0200 (CEST)
Received: by probook.fritz.box (Postfix, from userid 1000)
	id EC984502A7; Fri,  8 May 2015 20:05:51 +0200 (CEST)
Date: Fri, 8 May 2015 20:05:51 +0200
From: Olaf Hering <olaf@aepfle.de>
To: grub-devel@gnu.org
Subject: cursor position does not follow output
Message-ID: <20150508180551.GA3996@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
User-Agent: Mutt/1.5.22.rev6346 (2013-10-29)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:238:20a:202:5300::3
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
X-List-Received-Date: Fri, 08 May 2015 18:05:58 -0000


In my testing with a PV guest I notice that the cursor during input
remains at the 24th row. The actual output of the help command for
example lists all possible commands and causes scrolling. If I enter
something the input does not appear at the bottom but at the 24 row.

Where is the code which controls the cursor position?


Olaf


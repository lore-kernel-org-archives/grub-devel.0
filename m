Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yrm18-0006hf-RO
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 07:37:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42240)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1Yrm14-0006fY-RX
	for grub-devel@gnu.org; Mon, 11 May 2015 07:36:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1Yrm13-0005xh-6p
	for grub-devel@gnu.org; Mon, 11 May 2015 07:36:58 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::12]:22262)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1Yrm12-0005wQ-TI
	for grub-devel@gnu.org; Mon, 11 May 2015 07:36:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1431344214; l=416;
	s=domk; d=aepfle.de;
	h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Subject:To:From:Date;
	bh=FEB4N8aTongXqUuxixM7mtSkLzh6+QiGRQQmaD55LAk=;
	b=ZqJTaao6iBXXq+/2OMGwdQ7NzyMXVaoKi5ENNh0M81Yy1ZvBJFRavacV+scgvgabUwi
	G3lsipakmJ9VB7ewbsiFE7CFFuNAeZfQGu9nriesfFieE+bUCrWGZQt7dWmgX1i719+Fs
	Jun5HRScGswDfyxQJr9b01Y3MpucLkmfFbA=
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+yackYocTD1iAi8x+OWi/zfN1cLnBYfssVY1SE5ClEYfb5sQvxDNUdfk3GFAM3xrxaZN0YQ==
X-RZG-CLASS-ID: mo00
Received: from probook.fritz.box ([2001:a60:10a3:eb01:1ec1:deff:feb9:bb48])
	by smtp.strato.de (RZmta 37.5 AUTH) with ESMTPSA id z06c1cr4BBasGx7
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (curve sect571r1 with 571
	ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Mon, 11 May 2015 13:36:54 +0200 (CEST)
Received: by probook.fritz.box (Postfix, from userid 1000)
	id 59ECE502A7; Mon, 11 May 2015 13:36:54 +0200 (CEST)
Date: Mon, 11 May 2015 13:36:54 +0200
From: Olaf Hering <olaf@aepfle.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Remove CPPFLAGS_XEN
Message-ID: <20150511113654.GA21655@aepfle.de>
References: <1431342798-12811-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JOnsPNNXnoifP-+yxePASOLYn7NNXF5dapcU9_C5Dc2Zw@mail.gmail.com>
	<20150511113013.GA19976@aepfle.de>
	<CAEaD8JNU-JxiF9ZkmwUKPzx=cO3+2GO+OB+Hdv44iLJTWF_GtQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAEaD8JNU-JxiF9ZkmwUKPzx=cO3+2GO+OB+Hdv44iLJTWF_GtQ@mail.gmail.com>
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
X-List-Received-Date: Mon, 11 May 2015 11:36:59 -0000

On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:

> GRUB is built with -nostd*. So when we want headers from /usr/include we can't
> omit including them

Likely, but which stdint.h is required for the changed commands? The one
from the system or the one from gnulib?
Looking at configure I see also TARGET_CPPFLAGS and HOST_CPPFLAGS.
Perhaps the former should be used for grub, I will try that.

Olaf


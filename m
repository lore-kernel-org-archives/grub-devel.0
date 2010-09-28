Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0SDs-0002by-Rw
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 00:55:25 -0400
Received: from [140.186.70.92] (port=60379 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0SDo-0002ZS-OL
	for grub-devel@gnu.org; Tue, 28 Sep 2010 00:55:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1P0SDn-0006cd-I3
	for grub-devel@gnu.org; Tue, 28 Sep 2010 00:55:20 -0400
Received: from web113213.mail.gq1.yahoo.com ([98.136.164.166]:20787)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1P0SDn-0006cN-9L
	for grub-devel@gnu.org; Tue, 28 Sep 2010 00:55:19 -0400
Received: (qmail 28572 invoked by uid 60001); 28 Sep 2010 04:55:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1285649718; bh=9Es59C5K0nowTahCObbdu3L8OSkr/JNAwo+2RnjOcy0=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=LhOfovJxvz3VoW1RR7dfE38w2oDLndTrFHsyUdlZovIh2LjKyqd5CXPUgJ2KPnpMU8mAno4WPHI654IuS36gnCFaXJbiUXpcOd/qcMoHyLR3kDcMogxbRJK7PaDievzQjb9e555U1dFAKAuLURbrkUdm3ppbKEfWzeC57h8gChE=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=ZMfBNczeeGPZ4Oml2ZMPWYO9PPP5PYk/GaG75/LNLkpOOVeZ8PaWlZ3zP2HU7O+gqBIHVbtxVxFH1MHMDXwznukPRMweNOgYQesxwOBnNa9Fx8X7VbZ1FWzErC+EQrAcVeShqGA6cjNdR44BHH1ALuLNxjD/wQfymSxkuDUNmHw=;
Message-ID: <197110.28172.qm@web113213.mail.gq1.yahoo.com>
X-YMail-OSG: YGe_ns0VM1mGyzrZ6PyoZ5PtlsrYLnKpd7j3Jt8MVO3X2Bb
	Lyla9wt.IKPLxpVfoRA4TB0chS1BB2q8I69Z_71V0IX1EXstbNuswdfUVkG8
	oN7ZXOtehnAzW8VlBPSfbkNsgjdlGplPV4rY2QrF8yasedws.6j4Om85L748
	dla_yFz0ebZGJl8ZnGMSc6IvnJ4ht2_zlMEUve4Fm_2zZBJ80F5hi.496tna
	P6VHeBWqWLHZFDHszqhEJmZ.q7whhgNc-
Received: from [86.123.128.64] by web113213.mail.gq1.yahoo.com via HTTP;
	Mon, 27 Sep 2010 21:55:17 PDT
X-Mailer: YahooMailRC/497 YahooMailWebService/0.8.105.279950
References: <20100923221923.GA21862@riva.ucam.org>
	<20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>
	<E1Oz8yL-0005zn-29@fencepost.gnu.org>
	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
Date: Mon, 27 Sep 2010 21:55:17 -0700 (PDT)
From: Bogdan <love4boobies@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
Subject: Re: Guidance on conflicts between GNU GRUB and proprietary software
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Sep 2010 04:55:21 -0000

Another potential solution that I have not seen proposed - GRUB could create its 
own partition in order to reserve space.

> P.S. Does anyone know if the Linux versions of those same proprietary license 
> managers abuse the boot track like their Windows behavior?

That's a good point although I don't consider this to be an affront to Windows, 
rather it was an affront to proprietary software (which I fully agree with - but 
this particular problem is very silly).

Cheers,
Bogdan



      


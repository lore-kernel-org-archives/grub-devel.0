Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0WCi-0003tX-D5
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 05:10:28 -0400
Received: from [140.186.70.92] (port=39074 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0WCd-0003rt-Sn
	for grub-devel@gnu.org; Tue, 28 Sep 2010 05:10:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1P0WCc-0002Kj-B2
	for grub-devel@gnu.org; Tue, 28 Sep 2010 05:10:23 -0400
Received: from web113214.mail.gq1.yahoo.com ([98.136.164.167]:30669)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1P0WCc-0002Kb-05
	for grub-devel@gnu.org; Tue, 28 Sep 2010 05:10:22 -0400
Received: (qmail 53672 invoked by uid 60001); 28 Sep 2010 09:10:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1285665020; bh=koHoA4IvhP39sJWjTBQDojHMR6utVcdWRyOIE2vTCGE=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=EkCHCZrl1RZCiG3I5+sl/aIax/0MH2gx7Dv3OURkl9zaTCFNDxRoVTjr8V5JxRL8+QNyBan0Y9KExCKTnCnQ/on605KChWabfl8d/O7My68pHK4+Kf8ePKWwfMmTd5ZOh1kw36kHqmR3CYR2ybEaR6otWeKNBB9EaOzw+pWOHMU=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=m39xbZZKAuuTEX0mI6tkQ9SSrqaJCILAa2alTR5uXTyUWR3jQTwTRu2gnkcfga9MKlmX2tPfJqhgY0nGUHctXz6TKvpLYq5s3yam1/gpfpNT1Q7xo3bpQSBPWb00uboHuAFUKAIha/sWQXBUlcP5yfSLnQnFYqofE2ykhCl3RQY=;
Message-ID: <897967.51633.qm@web113214.mail.gq1.yahoo.com>
X-YMail-OSG: RyByPAcVM1lqYJd8fy5X3eFUW9PUUsJlxV6a0QqAEGvraEN
	CauKCwFkkXbwF02a0Nq2LzHiGS8qj_ZbzXMscdUZ6M.3El.LRVBpdrJyZPMt
	LgjmSTi693KpIejsET3JvwWc_R.kwGs9PR81I.93MADhb.mxDdvs9pLe3wta
	W0fLhSxEkxlKDt.6zyOanNXRykAj4vFdbyEq_zL483HSCCXxCQlBL74IBzeM
	W.MIkoBQLDQ2vwvf51Hl85FxgZJqOwIGTHNOgKzkhdCneVjsIrn5fj0iVgvB
	k1vJVf.g-
Received: from [86.123.128.64] by web113214.mail.gq1.yahoo.com via HTTP;
	Tue, 28 Sep 2010 02:10:20 PDT
X-Mailer: YahooMailRC/497 YahooMailWebService/0.8.105.279950
References: <20100923221923.GA21862@riva.ucam.org>
	<20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>
	<E1Oz8yL-0005zn-29@fencepost.gnu.org>
	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
	<197110.28172.qm@web113213.mail.gq1.yahoo.com>
	<20100928080423.GN21862@riva.ucam.org>
Date: Tue, 28 Sep 2010 02:10:20 -0700 (PDT)
From: Bogdan <love4boobies@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100928080423.GN21862@riva.ucam.org>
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
X-List-Received-Date: Tue, 28 Sep 2010 09:10:25 -0000

>  * The BIOS can often only read from relatively near the start of the

>    disk, and core.img must be readable by the BIOS.  If some other
>    operating system is already installed - the common dual-boot case,
>    and the case where this problem is overwhelmingly most likely to
>    matter - it's likely to occupy a large stretch of partitioned space
>    right after the boot track.

Are you talking about the conventional INT 13h interface?

>  * The MBR format has so many irritating restrictions on primary
>    partitions that the more partitions an operating system needs to
>    create by default, the more stress we put on partitioning
>    algorithms.  (Most people don't notice any of this until they try to
>    install on a machine whose OEM helpfully created three or four
>    primary partitions already.)

Only one of the 4 primary partitions can be active. So, turn whatever is not 
needed into an extended partition. What tools with this screw over? Or, are we 
talking about OSes that don't support extended partitions here?

Cheers,
Bogdan



      


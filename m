Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0bkm-0002B5-5D
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 11:06:00 -0400
Received: from [140.186.70.92] (port=42108 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0bkh-0001yf-QU
	for grub-devel@gnu.org; Tue, 28 Sep 2010 11:05:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1P0bkD-0006Vg-4I
	for grub-devel@gnu.org; Tue, 28 Sep 2010 11:05:26 -0400
Received: from web113216.mail.gq1.yahoo.com ([98.136.164.169]:27521)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <love4boobies@yahoo.com>) id 1P0bkC-0006VX-RT
	for grub-devel@gnu.org; Tue, 28 Sep 2010 11:05:25 -0400
Received: (qmail 29794 invoked by uid 60001); 28 Sep 2010 15:05:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1285686323; bh=zgjl2kAUYsXfxx5MYwANVgnyBDj2WKsmB03o6NxtyIA=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=RE97k7UETp8hUz+caTxdJ4i1fjKtVuYiNnFqc4vuJZ3PNWMTbzP0s3uOfaQ5+turnK6miW7wOZELT6KdR9nlhV+5E9kudX+KIVqnWZfP5uYIYCQSqbVYJOS22VX4yb9VkStDvqvq8hDzFJP6dx9ynTzWhMX2i3pzrMcnASd8wtA=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=W7EFGm9AKCbOsOFZ2CO5MTVH8vVTZHGg5r+hkLK4NF5d97dUoSil+VLMtfkmiiYor95gvuC/LdE1HTto1rIKxYXlAKhTz1ZHRQqjbiEDxo7tUYoQp8uRRDs2MFraqx0f/QQOwGQm/dL3rt6EmEcTCPs5iaspEcBGzmBzBlYZY0E=;
Message-ID: <453269.28234.qm@web113216.mail.gq1.yahoo.com>
X-YMail-OSG: b_fMFaAVM1npe2yumcWfErU3Myc1M.b_Ok3Fy7F4Y9gRd3z
	pmvpNJIhybxALiF1vMzpxir6a.c9wGBNoYC7_RM54gpqkCYB0h9F1WZimtyg
	muEkfoOyDQYWd.i1rG_09ar9nNZmudx6htTM4ny7sBSMjpGNE9E4biAWBH7Y
	CkhieEu.h9lIgYpl6JpzWH99Ubv3iQGslkkDkJ1ls.SLrJ_x8q6sr7dSrEUf
	lK3z_IYa3OV8h.Pc_iZLm2k56KCtX_XA-
Received: from [86.123.128.64] by web113216.mail.gq1.yahoo.com via HTTP;
	Tue, 28 Sep 2010 08:05:23 PDT
X-Mailer: YahooMailRC/497 YahooMailWebService/0.8.105.279950
References: <20100923221923.GA21862@riva.ucam.org>
	<20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>
	<E1Oz8yL-0005zn-29@fencepost.gnu.org>
	<AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
	<197110.28172.qm@web113213.mail.gq1.yahoo.com>
	<20100928080423.GN21862@riva.ucam.org>
	<897967.51633.qm@web113214.mail.gq1.yahoo.com>
	<20100928145013.GR8579@caffeine.csclub.uwaterloo.ca>
Date: Tue, 28 Sep 2010 08:05:23 -0700 (PDT)
From: Bogdan <love4boobies@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100928145013.GR8579@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Tue, 28 Sep 2010 15:05:58 -0000

> On Tue, Sep 28, 2010 at 02:10:20AM -0700, Bogdan wrote:

> > Only one of the 4 primary partitions can be active. So, turn whatever is not 

> > needed into an extended partition. What tools with this screw over? Or, are 
>we 
>
> > talking about OSes that don't support extended partitions here?
>
> That would probably require resizing the filesystem since a logical
> partition needs to leave space for the extended partition table, not to
> mentioned screw up alignment of partitions too.

I'd be more worried about the space required by the actual partition, not the 
space required for the partition table (that requires 1 sector only). Either 
way, it the user has no more free space when (s)he wishes to install GRUB, (s)he 
would be asked to resize a partition on his/her own (since otherwise GRUB would 
need to interpret every file system out there).

Cheers,
Bogdan



      


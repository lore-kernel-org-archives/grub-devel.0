Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vtqhr-0003BI-34
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 22:24:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38575)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Vtqhi-0003B6-BC
	for grub-devel@gnu.org; Thu, 19 Dec 2013 22:24:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Vtqhb-00051n-1k
	for grub-devel@gnu.org; Thu, 19 Dec 2013 22:24:46 -0500
Received: from [50.115.112.57] (port=36038 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Vtqha-0004yP-Pk
	for grub-devel@gnu.org; Thu, 19 Dec 2013 22:24:38 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:60494
	helo=ming.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1VtqhU-004Lfa-EA
	for grub-devel@gnu.org; Thu, 19 Dec 2013 20:24:32 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <52B3376A.7030301@gmail.com>
Date: Thu, 19 Dec 2013 20:24:26 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <D8A01C86-8995-4F9B-AE83-E7EB7635F413@colorremedies.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<4B3D9706-740B-49A2-8314-FF3893071A12@colorremedies.com>
	<20131016065045.51027e72@opensuse.site>
	<CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
	<526DB36A.7090201@gmail.com>
	<20131219201350.289470c7@opensuse.site>
	<52B3376A.7030301@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Fri, 20 Dec 2013 03:24:53 -0000


On Dec 19, 2013, at 11:14 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 19.12.2013 17:13, Andrey Borzenkov wrote:
>> =D0=92 Mon, 28 Oct 2013 01:44:26 +0100
>> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>=20
>>> I changed in trunk to make / refer to real root and modified
>>> grub-mkrelpath to follow the same convention, even if disk is =
mounted
>>> with subvolid.
>>>=20
>>=20
>> Can it cause compatibility issues? It means if config file that works
>> for grub before this change will stop working after. So e.g. attempt =
to
>> "configfile /file/from/partition/with/old/grub-mkconfig" will fail.
>>=20
> Normally I'd consider this a problem but the current behaviour is the
> intended one, just back when the code was written thre were no =
changing
> default yes
>> May be subvolume support should use different syntax. Something like
>>=20
>> (hd0,1){sv=3Dsubvolume}/xxx
>> (hd0,1){svid=3DNNN}/yyy
>>=20
> This would complicate the code a lot and commit us to maintaining it
> long-term. Given that btrfs isn't clasified as stable, I consider this
> behaviour change acceptable and it's better to handle this now rather
> than perpetuating the issue.

I tend to agree. It'd also be a really small population of possible =
breakage, because it also requires the default subvolume to have been =
changed for breakage to happen.

I'm also going to opine that knowledge of configfile, is about as =
obscure as changing the btrfs default subvolume. I think if someone =
knows about configfile, even though it's orthogonal to btrfs, that they =
will have some idea how to troubleshoot or where to go to get help if =
boot breaks as a result of this change.


Chris Murphy=


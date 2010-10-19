Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P8BTi-0004Sw-3x
	for mharc-grub-devel@gnu.org; Tue, 19 Oct 2010 08:39:42 -0400
Received: from [140.186.70.92] (port=57618 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P8BTe-0004Se-VN
	for grub-devel@gnu.org; Tue, 19 Oct 2010 08:39:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1P8BTd-00029B-VJ
	for grub-devel@gnu.org; Tue, 19 Oct 2010 08:39:38 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:40259)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1P8BTd-00028H-Q4
	for grub-devel@gnu.org; Tue, 19 Oct 2010 08:39:37 -0400
Received: by ewy5 with SMTP id 5so1487378ewy.0
	for <grub-devel@gnu.org>; Tue, 19 Oct 2010 05:39:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=nWXn4mrIr9VCdG2kqTyH1QIpokziXr1sZoY9vryhq3Q=;
	b=jDe3md8xaqj6gqBvRG69fgocPtOkQ4yr+xIU/MVZ06eCxux8ppIibCm9yqAvyjKG5g
	gVsLZKJEgk0utAXCAdv5fpGTAneUugeotAHqp4VT1HcW+M4Pyj907dyzD06YcntQGhRT
	Q84+hlP/O7KrdF0cNFZokWmI1JCrc7G2W+kTA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=EMQ8uxZbjlXa4X7hXq1Gjvow/mK4JZpwe4uRfpWWbz5q+ZZ9E6B0q6D4eMvt1I7nl6
	73gqYhVawMzF26ceTHIrynILkC3gHRcS2GDuNjbHmQWACMP2z1dSsJ20GEH/rCvanWan
	Rs0QC/u+X797ZrzkspOELU7BIPN/Np5bPNKPo=
Received: by 10.216.208.230 with SMTP id q80mr6605198weo.103.1287491976790;
	Tue, 19 Oct 2010 05:39:36 -0700 (PDT)
Received: from [147.210.128.210] (laptop-147-210-128-210.labri.fr
	[147.210.128.210])
	by mx.google.com with ESMTPS id x23sm9245925weq.34.2010.10.19.05.39.35
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 19 Oct 2010 05:39:36 -0700 (PDT)
Message-ID: <4CBD9186.8030005@gmail.com>
Date: Tue, 19 Oct 2010 14:39:34 +0200
From: =?ISO-8859-1?Q?Gr=E9goire_Sutre?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; NetBSD i386; en-US;
	rv:1.9.2.9) Gecko/20100927 Lightning/1.0b3pre Lanikai/3.1.3
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4C9B3BD0.3060108@gmail.com>
	<20100924101858.GG21862@riva.ucam.org>	<4C9C7F53.8070409@gmail.com>
	<AANLkTi=gStm3yw=TeRsOkLk9okVMQNA63dKsei1_XDYG@mail.gmail.com>
In-Reply-To: <AANLkTi=gStm3yw=TeRsOkLk9okVMQNA63dKsei1_XDYG@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix getline name clash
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
X-List-Received-Date: Tue, 19 Oct 2010 12:39:40 -0000

On 10/19/2010 11:17, BVK Chaitanya wrote:
> How about the attached patch?

The patch fixes the problem. With the patch, grub trunk builds fine
on NetBSD 5.

Thanks,

Grégoire


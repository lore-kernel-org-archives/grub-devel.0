Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SN8iK-000148-3P
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2012 16:21:24 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50229)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SN8iG-00013a-Mr
	for grub-devel@gnu.org; Wed, 25 Apr 2012 16:21:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SN8iE-0002TY-CA
	for grub-devel@gnu.org; Wed, 25 Apr 2012 16:21:20 -0400
Received: from mail-qa0-f48.google.com ([209.85.216.48]:35012)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SN8iE-0002T6-4w
	for grub-devel@gnu.org; Wed, 25 Apr 2012 16:21:18 -0400
Received: by qam2 with SMTP id 2so1227514qam.0
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 13:21:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=DqUh0mYftvwEJg4j2wBptOsjYbkoSdC594UnJ/9d0sk=;
	b=sAOzb4fpjOG5Z9vC19ry688Lf+ygdWGB+amfBd6w6u9+xdsCYP+Jcw+aYEWqvPcGB5
	5b9BRNkpOmOT2Zladyq9zoMgp1MFICJYkwNRYqkibmhcf5ttgJ1xfSfffqCtwy2AAgR1
	TRMVFBF9/U7imI7VY2GDwyDWUh2Md3WMGgkFs/lp0ZP+Es5EueOAI6uDJI9xMo3HQUW8
	8PNR9GA5valqnrrUaEs/A92pv2l+T1Hlj0EI+yFLHAqVcBRaRXcFmplRUydU+pFezESm
	TEiVJqyK2cb72abb7u5s04OB4S1+r46fmvDqVk55UVjYarCYqffLtBGt7BmCos79YNmm
	XGbw==
MIME-Version: 1.0
Received: by 10.229.111.79 with SMTP id r15mr973827qcp.3.1335385276529; Wed,
	25 Apr 2012 13:21:16 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Wed, 25 Apr 2012 13:21:16 -0700 (PDT)
In-Reply-To: <040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
	<CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
	<040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
Date: Thu, 26 Apr 2012 04:21:16 +0800
Message-ID: <CAF-6-Q24uJk2NzDgBuYg+1EuHMroiXxRoWXFTJT=TjMX6ejqtA@mail.gmail.com>
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.48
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
X-List-Received-Date: Wed, 25 Apr 2012 20:21:23 -0000

On Thu, Apr 26, 2012 at 1:57 AM, Seth Goldberg <seth.goldberg@oracle.com> w=
rote:
> =A0Just to chime in here with some data -- I've found numerous UEFI syste=
ms' network functionality to be buggy (what a shock, right). =A0Specificall=
y, using the TFTP APIs allow files to be retrieved, but using GRUB 2's TFTP=
 stack, those same files fail to download, with the failure lying somewhere=
 within the network driver. =A0In other words, there is close coupling betw=
een the network driver and the TFTP implementation in some vendors' UEFI im=
plementations such that when you try to just use SNP, you end up with rando=
m timeouts that kill performance or dropped packets. =A0So, supporting use =
of UEFI's TFTP APIs seems like a good thing to do to deal with those types =
of systems.

Hi,

Actually I believe the problem is not in snp, but in timeout handling
mechanism. I once implemented a tftp service using udp, and found its
performance very bad compared to the native driver. After some
debugging, I found out that it set an event which is signaled by snp
while udp set the timeout to 0 so that it always returned whether or
not there is available packet. When I use similar technique, my own
tftp run as fast as the native service.

--=20
Best wishes
Bean


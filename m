Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emGs6-0000OE-TM
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 05:34:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53584)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGs4-0000MW-LA
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:34:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGs0-0008J8-Jn
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:34:32 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:54854)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emGs0-0008Is-BR
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:34:28 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FAVvLM176463; Thu, 15 Feb 2018 10:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=rQ+3xXS9pWBqjovynDSsNfwoH4Lkqc6/pM2xBFlOUKQ=;
	b=pEeaEAcczTDUWrd5qW+UtvzhpWDxOgQ+cS+FDDBzp8ALiPtY6iLf9i5h00Vy8kfw9wc1
	3Anu4qWJEjr4j2uVU2lpHYR4luFcCqOVxq3GvU6AhBsYcCX5sVIILrdzbiPyq4tUT0hN
	PMB3fyja9A/Kz4xuRhJZfiF6iP7nO9kWydqocRSoSMJEqhGh/baCvkWcBvCAk3+IUsS4
	WHT2XqhABKVHMrD5NtJ46C7XVDQEVRqjAplmtcRrMNHi/hfTrPo5XMbpJdfjOB+6sWt1
	CVbfFUlw/37wc47T6yXhgVxq4rPmcxDyZQbzA36Vg4glZ9FDVb7hmhnLur7OLgTJKe6a
	eA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2130.oracle.com with ESMTP id 2g58h0r0tp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 10:34:27 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w1FAYR7g004094
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 10:34:27 GMT
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1FAYRIe016043;
	Thu, 15 Feb 2018 10:34:27 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 02:34:25 -0800
Date: Thu, 15 Feb 2018 11:34:18 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 00/10] various cleanup
Message-ID: <20180215103418.GR19041@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180201181858.1472-1-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=945
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150131
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.79
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 15 Feb 2018 10:34:33 -0000

Sorry for delay.

On Thu, Feb 01, 2018 at 06:18:48PM +0000, Leif Lindholm wrote:
> So, sorry I dropped the ball on this last year.
>
> This series contains what I would hope to be non-contentious
> cleanup in preparation for the functional changes (/fixes) for
> the arm64 linux loader and its reuse in the arm-efi port.
>
>    1/10 Simply moves the EFI_PAGE definition to <grub/efi/memory.h>.
>  2-7/10 Cleans up and aligns the macro and struct naming for
>         <grub/cpu/linux.h>.
>    8/10 Makes it possible to include <grub/arm/linux.h> in a non-native
>         command or utility.
> 9-10/10 Switches to use the arm/arm64 kernel header structs in the
>         "file" command".

I am OK, excluding patch 9, with this patch series. If there are no
objections I will apply patches 1-8 and 10 next week.

Daniel


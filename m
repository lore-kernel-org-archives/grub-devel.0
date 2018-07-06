Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbSyV-0001SR-Io
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 11:48:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33075)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbSyT-0001SK-UX
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:48:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbSyQ-0007Am-SH
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:48:45 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:48126)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fbSyQ-0007AT-ID
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:48:42 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w66Fhnrp126347; Fri, 6 Jul 2018 15:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=M2KrKvEOY27g1qdQOw9RD6uaP21jaFNNZVbPewKJBzQ=;
	b=ssepZAawgmBPewyox3xJZdQk+hEzW07ssA2uT1RQHM0ljF8AuL9rOfXY7TWIbja7+B8d
	+UJK8EG1ShW2H4vx0acCSub5feS5FEzBxkxNsNmOxMbRe4G/s0vUN0WfH4adiyeBwCdV
	oLzHAW+82mBQMYOQfbnR/H19al3io9Vgj23GUf+Kx6kV6zoDsOWuQeJM2oxOtJnp/v3A
	T8Zrgcpr3gyCwOPifv7PJiSYdX1O2R454/UXnWuzbsCNu5CEF7FRZL7H2h6Y9Q5ytWaN
	WKq7IGVBe80XaSaUhfCED07VsoSn0PzErYbLMyI5Q8+sam6DHTkl9Ebyz4PYxu7lTPch
	Bg== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2130.oracle.com with ESMTP id 2k0dnjj7sb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 06 Jul 2018 15:48:39 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w66FmdFh027190
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 6 Jul 2018 15:48:39 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w66FmdO9024839;
	Fri, 6 Jul 2018 15:48:39 GMT
Received: from olila.local.net-space.pl (/10.175.201.76)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 06 Jul 2018 08:48:38 -0700
Date: Fri, 6 Jul 2018 17:48:21 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 4/6] arm/efi: switch to arm64 linux loader
Message-ID: <20180706154821.GP26572@olila.local.net-space.pl>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-5-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180627171720.27028-5-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8945
	signatures=668704
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=717
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807060174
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
X-List-Received-Date: Fri, 06 Jul 2018 15:48:46 -0000

On Wed, Jun 27, 2018 at 06:17:18PM +0100, Leif Lindholm wrote:
> Switch over to the EFI-stub aware arm64 loader for 32-bit ARM platforms.

Hmmm... Does it mean that ARM64 EFI stub can work on 32-bit ARM platforms?

Daniel


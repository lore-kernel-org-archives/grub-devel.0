Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eMYe4-00074R-Dj
	for mharc-grub-devel@gnu.org; Wed, 06 Dec 2017 07:17:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37385)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eMYe1-00073B-RG
	for grub-devel@gnu.org; Wed, 06 Dec 2017 07:17:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eMYdx-0007uY-Q0
	for grub-devel@gnu.org; Wed, 06 Dec 2017 07:17:45 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:40476)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1eMYdx-0007tH-G5
	for grub-devel@gnu.org; Wed, 06 Dec 2017 07:17:41 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.21/8.16.0.21) with SMTP id
	vB6CHcgP157894; Wed, 6 Dec 2017 12:17:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=EzbK1elxwxaNuhU39hAbkzlQ77Wl2EFasjYbQYJqxWw=;
	b=vEyniA/wo8xx4GgFUHDdrLPaYaM5osTak6y/ec/uj9Z/gjFqxw70i61zq1xR5jXZ+f0D
	a2nDUixoG7+plRMaKbHQhaiVOw8Z/6M6onPxd/T62ihR1yUIVK5Mnj48stY02DtJM4D9
	uLRDjEI3FbfuG5ewj4igsTCe/ZDceNfKIUui4/3mQBJgItwy9l5hG0Ky0FwYTz47X2x0
	/5VHmj4wqQoQC/WyiIBjhEtGa2qdwoKoclqt3sztFmvkwIgQ6ch0ccJQZa2uL7k5REqd
	q4B5pSvQV2Bo4bg50in2t+ZvLlutpDrhr0CQYBZkK12HiiTFOvKWTJGHd46RaWuj5fAy
	1Q== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2epcvqgqay-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256
	verify=NOT); Wed, 06 Dec 2017 12:17:40 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id vB6CHe5s014403
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 6 Dec 2017 12:17:40 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id vB6CHd2u014893;
	Wed, 6 Dec 2017 12:17:40 GMT
Received: from olila.local.net-space.pl (/10.175.204.109)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 06 Dec 2017 04:17:39 -0800
Date: Wed, 6 Dec 2017 13:17:35 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Julien Grall <julien.grall@linaro.org>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, fu.wei@linaro.org
Subject: Re: [PATCH] arm64/xen: Add missing #address-cells and #size-cells
	properties
Message-ID: <20171206121735.GZ16962@olila.local.net-space.pl>
References: <20171129170812.31951-1-julien.grall@linaro.org>
	<20171130130609.GA12877@olila.local.net-space.pl>
	<4ca4323f-54a3-b788-fef2-f764adb03ca8@linaro.org>
	<20171130212257.GD16962@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20171130212257.GD16962@olila.local.net-space.pl>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8736
	signatures=668641
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=0
	malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0 reason=mlx scancount=1 engine=8.0.1-1709140000
	definitions=main-1712060179
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Wed, 06 Dec 2017 12:17:47 -0000

On Thu, Nov 30, 2017 at 10:22:57PM +0100, Daniel Kiper wrote:

[...]

> Understood! I will apply this patch next week.

Pushed!

Thanks,

Daniel


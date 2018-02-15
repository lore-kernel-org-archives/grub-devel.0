Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emGnv-0006bg-4J
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 05:30:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52859)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGno-0006Sl-4R
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:30:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGnk-0005Ze-55
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:30:08 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:48514)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emGnj-0005YZ-RA
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:30:04 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FAR1AO135327; Thu, 15 Feb 2018 10:30:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=E8WwAG0GUP5ow6f0eZv7RnkhFxFKnYx51AP5HGGOlpM=;
	b=Bpl7iwGmVvbHTPAJ5DuJFtb16P7WqSjPl4oOD6xllAC5J09+hJLy1WiIHTWqo0ey4yJK
	lima/9nwg493K67qsTEbHLa75UARzEs0RxMqqnU/4o/SFjX/K6F5UnI6mLbtJG0/G0tX
	tIHQLAQPkcZ+teo38YhmddUcHjlR1ZONuHVgDjNJg0iQbzCcm5r3yep8T805xMs/em+d
	7fc5e5wi5zpU8BWFaDzj+V3n/H+h9EL6FRiW7rt8eD4IZS5DrVwRR/K6IfxozPP4rTOK
	FA7EoPaCa+4acTLJcCYNVPqPhiQqMNmuxDB7I0SYSq2F9FUfxiOE/N8Lt0C80Kl8Wzyn
	8A== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2120.oracle.com with ESMTP id 2g58ecg0vp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 10:29:59 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w1FAPAbr008576
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 10:25:10 GMT
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1FAPAZS007992;
	Thu, 15 Feb 2018 10:25:10 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 02:25:09 -0800
Date: Thu, 15 Feb 2018 11:25:06 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 08/10] arm: make linux.h safe to include for non-native
	builds
Message-ID: <20180215102506.GO19041@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180201181858.1472-9-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180201181858.1472-9-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150130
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
X-List-Received-Date: Thu, 15 Feb 2018 10:30:14 -0000

On Thu, Feb 01, 2018 at 06:18:56PM +0000, Leif Lindholm wrote:
> <grub/machine/loader.h> (for machine arm/efi) and
> <grub/machine/kernel.h> (for machine arm/coreboot) will not always
> resolve (and will likely not be valid to) if pulled in when building
> non-native commands, such as host tools or the "file" command.
> So explicitly include them with their expanded pathnames.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel


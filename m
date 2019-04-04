Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hC7Lo-0002gY-2y
	for mharc-grub-devel@gnu.org; Thu, 04 Apr 2019 14:44:36 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43930)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hC7Ll-0002g8-Eg
	for grub-devel@gnu.org; Thu, 04 Apr 2019 14:44:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hC7Lj-0000Yq-8D
	for grub-devel@gnu.org; Thu, 04 Apr 2019 14:44:33 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:49406)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1hC7Li-0000PK-TZ
	for grub-devel@gnu.org; Thu, 04 Apr 2019 14:44:31 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x34ITKqa015346; Thu, 4 Apr 2019 18:44:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=jmUXOU++hniwWdUSTpbcknQ+ml+3JLpDHc2Cwoe3LEk=;
	b=BNsMgCjeYG0QUkcjQYUdM/BpbbBN3CXPaLMXoQiYZRbipMcxNv9DYS+j9OU7E2UHAcg4
	vJ0b9z8fEUWr2dQKEGadNTnqrq8F1777VRhQgn7sc/cy+76dFbFl/IHv7ZLvg3Zs0uxG
	Ejjbrjoof6LbgQTZPW2utKl2RxcHP1U2hSvlGFgZG9mt/a50k3dbqJYN/AhUkW5Yrwwx
	qWAN69HP/MReyQ0BEJpGgaYpRpuk5vG6qnbTjKL5T2qFdxKAbJ9VyK7lpASt9j/0eTVs
	DRlVE/RA3mSrqE5deLeRXK/4Fv3SCMi6l1JZ9/S2i8aJEcUsuVp/CC95Yj0q1Yb/jfQK
	Mg== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
	by userp2130.oracle.com with ESMTP id 2rhyvth0t9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 04 Apr 2019 18:44:27 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
	by userp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x34IhewA078666; Thu, 4 Apr 2019 18:44:27 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userp3020.oracle.com with ESMTP id 2rm8f6ueq5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 04 Apr 2019 18:44:27 +0000
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x34IiLP9019943;
	Thu, 4 Apr 2019 18:44:26 GMT
Received: from tomti.i.net-space.pl (/10.175.173.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 04 Apr 2019 11:44:20 -0700
Date: Thu, 4 Apr 2019 20:44:17 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Snowberg <eric.snowberg@oracle.com>
Subject: Re: [PATCH] ieee1275: Null pointer dereference in
	grub_ieee1275_encode_devname
Message-ID: <20190404184417.5csizrpd6rzrpi6e@tomti.i.net-space.pl>
References: <1554223231-94892-1-git-send-email-eric.snowberg@oracle.com>
	<20190402172407.eg6422nupfphbeap@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190402172407.eg6422nupfphbeap@riva.ucam.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9217
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=695
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904040116
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9217
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=742
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1904040116
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Thu, 04 Apr 2019 18:44:34 -0000

On Tue, Apr 02, 2019 at 06:24:07PM +0100, Colin Watson wrote:
> On Tue, Apr 02, 2019 at 09:40:31AM -0700, Eric Snowberg wrote:
> > Function grub_strndup may return NULL, this is called from function
> > grub_ieee1275_get_devname which is then called from function
> > grub_ieee1275_encode_devname to set device.  The device variable
> > could then be used with a NULL pointer.
>
> Makes sense to me, and the handling matches how the
> immediately-following possible grub_malloc failure is handled.
>
> Reviewed-by: Colin Watson <cjwatson@ubuntu.com>

Pushed! Thanks!

Daniel


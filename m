Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f43lQ-0005ZN-5v
	for mharc-grub-devel@gnu.org; Thu, 05 Apr 2018 08:13:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48033)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1f43lO-0005Ye-1H
	for grub-devel@gnu.org; Thu, 05 Apr 2018 08:13:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1f43lK-0001gh-1a
	for grub-devel@gnu.org; Thu, 05 Apr 2018 08:13:09 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:42782)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1f43lJ-0001gJ-LC
	for grub-devel@gnu.org; Thu, 05 Apr 2018 08:13:05 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w35C45VT163044; Thu, 5 Apr 2018 12:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=Q91Yx/w45FAhhYbMaot/WhdNB0R3JFfaIKAtkExZa9A=;
	b=uAxdasb3QKig9QNu+Z2L7yaL8HcXzIN5L8uTm3EJxnhpvQUIQHE9MC+bNkDnVIpVLsJt
	gSoB4tbz55YbMGWMigM/aOoTWHAEwlMGgh6gEStWySWSMYbF2itBPJtgLVibK7kG57u9
	aS9e/h6uf66lGTDkYRSSowRYLdHqeaiGIC6aXiAWBYP5Wc40x2rITkhOhmXpamFfFf8T
	UBX+gPVqfFv2Ii1mKbK8LJkOb0G5frKGCPLYgOni4lwOgNgZ8l96zgap4rBCICiwrOGp
	hCc2VRPttJXgF5Lc5wuxzMShCcAEGZU4U0G3NtOIuBJh42o5XGswQXMhCaHXtPFaiqnk
	tg== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2120.oracle.com with ESMTP id 2h5k4b84vq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 05 Apr 2018 12:13:04 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w35CD2sH016608
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 5 Apr 2018 12:13:03 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w35CD1je008475;
	Thu, 5 Apr 2018 12:13:02 GMT
Received: from olila.local.net-space.pl (/10.175.208.178)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 05 Apr 2018 05:13:01 -0700
Date: Thu, 5 Apr 2018 14:12:57 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Hans de Goede <hdegoede@redhat.com>
Cc: grub-devel@gnu.org, Colin Watson <cjwatson@ubuntu.com>
Subject: Re: [PATCH 3/4] Optionally print less messages at boot
Message-ID: <20180405121257.GT26100@olila.local.net-space.pl>
References: <20180328145028.21555-1-hdegoede@redhat.com>
	<20180328145028.21555-4-hdegoede@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180328145028.21555-4-hdegoede@redhat.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8853
	signatures=668697
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1804050128
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Thu, 05 Apr 2018 12:13:11 -0000

On Wed, Mar 28, 2018 at 04:50:27PM +0200, Hans de Goede wrote:
> The patch optionally makes grub not show any text (be fully quiet) when
> timeout_style=hidden is set and the user does not interrupt the boot.
>
> Combined with a later patch in this series which makes grub not touch
> the EFI console unless it actually has some text to print, this will keep
> the vendor logo which EFI put on the display in place until the kernel
> touches the display. Leading to a more smooth / seamless boot experience.
>
> At least Fedora/RHEL/CentOS and Ubuntu have been carrying patches for this
> for a long time now (since 2013). There have been several attempts to
> upstream these patches in the past already, which have been rejected
> because not everyone likes the quiet behavior.

May I ask you to provide links to the relevant conversations?

> This patch makes the quiet behavior optional and defaults to off, so
> unless grub is compiled with the new --enable-quiet-boot configure option
> this patch changes nothing.

I am not sure why this should be build time option. I would see this as
a runtime option, e.g. boot_quiet shell variable or even timeout_style=quiet.
Hmmm... Latter is probably preferred.

Daniel


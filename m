Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNG2q-0002yt-1J
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2012 00:11:04 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58625)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SNG2m-0002xv-TI
	for grub-devel@gnu.org; Thu, 26 Apr 2012 00:11:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SNG2k-0001OJ-Vz
	for grub-devel@gnu.org; Thu, 26 Apr 2012 00:11:00 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:27009)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SNG2k-0001O0-PC
	for grub-devel@gnu.org; Thu, 26 Apr 2012 00:10:58 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by rcsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q3Q4Asnm014281
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 04:10:55 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q3Q4As5i004367
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 04:10:54 GMT
Received: from abhmt117.oracle.com (abhmt117.oracle.com [141.146.116.69])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q3Q4AsqV025936
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 23:10:54 -0500
Received: from [172.16.42.4] (/24.252.92.22)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 25 Apr 2012 21:10:53 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1084)
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
From: Seth Goldberg <seth.goldberg@oracle.com>
In-Reply-To: <CAF-6-Q3zsWawEn_zs0NiGK6BzQYn6q+OPyVFYcRZam2V9MVeGw@mail.gmail.com>
Date: Wed, 25 Apr 2012 21:10:53 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <BB30CFAB-F476-4C1A-A0B0-1CBDAEE1318A@oracle.com>
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
	<CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
	<040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
	<CAF-6-Q24uJk2NzDgBuYg+1EuHMroiXxRoWXFTJT=TjMX6ejqtA@mail.gmail.com>
	<4F986102.8070106@gmail.com>
	<CAF-6-Q3zsWawEn_zs0NiGK6BzQYn6q+OPyVFYcRZam2V9MVeGw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1084)
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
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
X-List-Received-Date: Thu, 26 Apr 2012 04:11:02 -0000


On Apr 25, 2012, at 7:23 PM, Bean wrote:

> 2012/4/26 Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com>:
>> On 25.04.2012 22:21, Bean wrote:
>>> On Thu, Apr 26, 2012 at 1:57 AM, Seth Goldberg =
<seth.goldberg@oracle.com> wrote:
>>>>  Just to chime in here with some data -- I've found numerous UEFI =
systems' network functionality to be buggy (what a shock, right).  =
Specifically, using the TFTP APIs allow files to be retrieved, but using =
GRUB 2's TFTP stack, those same files fail to download, with the failure =
lying somewhere within the network driver.  In other words, there is =
close coupling between the network driver and the TFTP implementation in =
some vendors' UEFI implementations such that when you try to just use =
SNP, you end up with random timeouts that kill performance or dropped =
packets.  So, supporting use of UEFI's TFTP APIs seems like a good thing =
to do to deal with those types of systems.
>>> Hi,
>>>=20
>>> Actually I believe the problem is not in snp, but in timeout =
handling
>>> mechanism. I once implemented a tftp service using udp, and found =
its
>>> performance very bad compared to the native driver. After some
>>> debugging, I found out that it set an event which is signaled by snp
>>> while udp set the timeout to 0 so that it always returned whether or
>>> not there is available packet. When I use similar technique, my own
>>> tftp run as fast as the native service.
>> It's very good that you found the real reason for this brain damage. =
I'm
>> happy that someone did. Do you have this in code/as patch?
>=20
> Hi,
>=20
> This requires significant modification to the driver interface, change
> the definition of get_card_packet from:
>=20
> static struct grub_net_buff *
> get_card_packet (const struct grub_net_card *dev)
>=20
> to something like this:
> static struct grub_net_buff *
> get_card_packet (const struct grub_net_card *dev, int timeout)
>=20
> The former uses async mode and return as soon as possible, while the
> later uses sync mode and wait for the packet for timeout before
> returning. Perhaps you can contact the network stack author to see if
> such transformation is possible.
>=20
> PS: the reason why async mode doesn't work very well is because it
> spent too much time in upper layers, which increase the chance of
> packet loss. Each lost packet would need to be re-transmitted by
> server which is a major performance killer.

  How does this work around the issue?  I'm not seeing it -- we call SNP =
directly.  We don't go through UDP or any other upper layers in efinet.  =
When I did the investigation, I removed ALL other consumers of SNP =
manually via the efi shell before loading GRUB 2 and still saw packet =
loss.

 --S

>=20
> --=20
> Best wishes
> Bean
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



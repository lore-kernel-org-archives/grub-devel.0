Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SN6TZ-0008OQ-2e
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2012 13:58:01 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55702)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SN6TW-0008OD-HG
	for grub-devel@gnu.org; Wed, 25 Apr 2012 13:57:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SN6TU-0000Nz-Cd
	for grub-devel@gnu.org; Wed, 25 Apr 2012 13:57:58 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:17529)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SN6TU-0000Ne-5y
	for grub-devel@gnu.org; Wed, 25 Apr 2012 13:57:56 -0400
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by rcsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q3PHvneL019382
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 17:57:52 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q3PHvmXH011367
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 17:57:49 GMT
Received: from abhmt113.oracle.com (abhmt113.oracle.com [141.146.116.65])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q3PHvmBc015957
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 12:57:48 -0500
Received: from dhcp-adc-twvpn-1-vpnpool-10-154-29-235.vpn.oracle.com
	(/10.154.29.235) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 25 Apr 2012 10:57:48 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1084)
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
From: Seth Goldberg <seth.goldberg@oracle.com>
In-Reply-To: <CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
Date: Wed, 25 Apr 2012 10:57:50 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
	<CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1084)
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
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
X-List-Received-Date: Wed, 25 Apr 2012 17:57:59 -0000

Hi,

On Apr 25, 2012, at 8:59 AM, Bean wrote:

> On Wed, Apr 25, 2012 at 8:16 AM, Richard Chan <rspchan@starhub.net.sg> =
wrote:
>> I am interested in getting UEFI/PXE working using the EFI IP/TFTP
>> stack as hacked versions of grub-legacy (e,g., Fedora 17). Is there
>> any wisdom that the list would like to shed?
>>=20
>> 1. ON EFI platforms grub-legacy directly uses the  EFI TFTP stack and
>> not its own i386-pc/TFTP stack.
>> Network tftp-able files are referred to using the device (nd)
>>=20
>> It has a (nd) "network device" and pulls, for it's configuration =
file,
>> (nd)/<UUID>
>> (nd)/<mac address)
>> (nd)/<IP address> reducing by the LS-Byte each time until finally
>> (nd)/efidefault
>>=20
>> Subsequently, network tftp-able files, e.g. kernel, initrd are
>> referred to using the (nd) device.
>>=20
>> 2. GRUB refers to TFTP-able files using the (pxe:<server>) device;
>> these use the TFTP protocol which is implemented to the i386-pc TFTP
>> stack.

 Just to chime in here with some data -- I've found numerous UEFI =
systems' network functionality to be buggy (what a shock, right).  =
Specifically, using the TFTP APIs allow files to be retrieved, but using =
GRUB 2's TFTP stack, those same files fail to download, with the failure =
lying somewhere within the network driver.  In other words, there is =
close coupling between the network driver and the TFTP implementation in =
some vendors' UEFI implementations such that when you try to just use =
SNP, you end up with random timeouts that kill performance or dropped =
packets.  So, supporting use of UEFI's TFTP APIs seems like a good thing =
to do to deal with those types of systems.

 --S



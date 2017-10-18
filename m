Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e4rjo-0000xk-6e
	for mharc-grub-devel@gnu.org; Wed, 18 Oct 2017 13:02:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49723)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e4rjl-0000vY-RO
	for grub-devel@gnu.org; Wed, 18 Oct 2017 13:02:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e4rjg-0004mg-EB
	for grub-devel@gnu.org; Wed, 18 Oct 2017 13:02:33 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:38309)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1e4rjg-0004lV-3Y
	for grub-devel@gnu.org; Wed, 18 Oct 2017 13:02:28 -0400
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v9IH2PX4006329
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 18 Oct 2017 17:02:25 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id v9IH2PXd012154
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 18 Oct 2017 17:02:25 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id v9IH2OQD026555;
	Wed, 18 Oct 2017 17:02:24 GMT
Received: from dhcp-adc-twvpn-3-vpnpool-10-154-116-84.vpn.oracle.com
	(/10.154.116.84) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 18 Oct 2017 10:02:24 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH] ls: prevent double open
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <CAEaD8JMmtoVXdVhooWv6DFkZxxeODyjE=-D1yRmscqgq=hakmw@mail.gmail.com>
Date: Wed, 18 Oct 2017 11:02:17 -0600
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
	"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <CF489EC2-C22E-4964-B31F-6D849A7B53C1@oracle.com>
References: <1508184672-164532-1-git-send-email-eric.snowberg@oracle.com>
	<CAEaD8JMmtoVXdVhooWv6DFkZxxeODyjE=-D1yRmscqgq=hakmw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3124)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Wed, 18 Oct 2017 17:02:34 -0000


> On Oct 18, 2017, at 10:32 AM, Vladimir 'phcoder' Serbinenko =
<phcoder@gmail.com> wrote:
>=20
>=20
>=20
> On Mon, Oct 16, 2017, 22:11 Eric Snowberg <eric.snowberg@oracle.com> =
wrote:
> Prevent a double open.  This can cause problems with some ieee1275
> devices, causing the system to hang.  The double open can occur
> as follows:
> Why does it? Underlying firmware device should not be aware of how =
many times grub device is open. If it is and it causes bugs, then it's a =
bug in device driver

Which device driver are you referring to?  The one in GRUB or Open =
Firmware?




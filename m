Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1erb5e-0001Y9-4A
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2018 22:10:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51807)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1erb5b-0001Xg-R5
	for grub-devel@gnu.org; Thu, 01 Mar 2018 22:10:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1erb5Y-00048h-JM
	for grub-devel@gnu.org; Thu, 01 Mar 2018 22:10:31 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:40590)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1erb5Y-00046E-3U
	for grub-devel@gnu.org; Thu, 01 Mar 2018 22:10:28 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w2237DM2166694; Fri, 2 Mar 2018 03:10:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2017-10-26; bh=HwIcV5s6mdhmsKChcRbl1w+Zui6oEzSgtomIEIyaBSg=;
	b=i454T9GYU8GudNrwAdKruTSO+rQev8VUTKSR7ATYFIrtnOLq3WFNwKfqRGBL7QgLSOIk
	dlHNjxKcJrS8Omd/pmTEL8bsJukOLHhKF/ff4aUU7wert6+veJDkqRDtpmbSdpm8c6BW
	31qcT1XBDlV8fBrVIf37yCFHbxTJX1fbxjjiL7A5d71Iq5l56boO1yjG6h413Fs7z7La
	yFT8aPg/E4+MTkrSZx/S10LUPIkwbxNcbafAvzH8S6yAcgcys6sbXOr8oD83kuUkSwD4
	8qECEXXd0L1Tz6wISwzmbqeOY6vli3Q+PseoJcpo2Ymi+j3tpSmYmSQtgSSG3U5P2pY+
	nw== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2130.oracle.com with ESMTP id 2gewcfg57h-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 02 Mar 2018 03:10:18 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w223AGVv003880
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Fri, 2 Mar 2018 03:10:17 GMT
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w223ADRP011708;
	Fri, 2 Mar 2018 03:10:13 GMT
Received: from [10.39.208.159] (/10.39.208.159)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 01 Mar 2018 19:10:13 -0800
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 8.2 \(2104\))
Subject: Re: [PATCH] ieee1275: Fix crash in of_path_of_nvme when of_path is
	empty
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20180301223453.28642-2-glaubitz@physik.fu-berlin.de>
Date: Thu, 1 Mar 2018 20:10:10 -0700
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	891773@bugs.debian.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <716E9371-2418-4766-A562-B6163006CEE7@oracle.com>
References: <20180301223453.28642-1-glaubitz@physik.fu-berlin.de>
	<20180301223453.28642-2-glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.2104)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8819
	signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=2
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=504
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1803020032
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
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
X-List-Received-Date: Fri, 02 Mar 2018 03:10:32 -0000


> On Mar 1, 2018, at 3:34 PM, John Paul Adrian Glaubitz =
<glaubitz@physik.fu-berlin.de> wrote:
>=20
> The of_path_of_nvme function (commit 2391d57, ieee1275: add nvme
> support within ofpath) introduced a functional regression:
>=20
> On systems which are not based on Open Firmware but have at
> least one NVME device, find_obppath will return NULL and thus
> trying to append the disk name to of_path will result in a
> crash.
>=20
> The proper behavior of of_path_of_nvme is, however, to just
> return NULL in such cases, like other users of find_obppath,
> such as of_path_of_scsi.
>=20
> Signed-off-by: John Paul Adrian Glaubitz =
<glaubitz@physik.fu-berlin.de>
> ---
> grub-core/osdep/linux/ofpath.c | 5 ++++-
> 1 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git a/grub-core/osdep/linux/ofpath.c =
b/grub-core/osdep/linux/ofpath.c
> index 1c30e7233..61806212e 100644
> --- a/grub-core/osdep/linux/ofpath.c
> +++ b/grub-core/osdep/linux/ofpath.c
> @@ -389,8 +389,11 @@ of_path_of_nvme(const char *sys_devname =
__attribute__((unused)),
>     }
>=20
>   of_path =3D find_obppath (sysfs_path);
> +
> +  if (of_path)
> +    strcat (of_path, disk);
> +
>   free (sysfs_path);
> -  strcat (of_path, disk);
>   return of_path;
> }
>=20
> --=20
> 2.16.2

Reviewed-by: Eric Snowberg <eric.snowberg@oracle.com>



Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hGoaY-0003oL-1m
	for mharc-grub-devel@gnu.org; Wed, 17 Apr 2019 13:43:14 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38835)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hGoaW-0003nB-9w
	for grub-devel@gnu.org; Wed, 17 Apr 2019 13:43:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hGoaV-00050b-Bs
	for grub-devel@gnu.org; Wed, 17 Apr 2019 13:43:12 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:40936)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1hGoaU-0004yK-Us
	for grub-devel@gnu.org; Wed, 17 Apr 2019 13:43:11 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3HHddfN100324; Wed, 17 Apr 2019 17:43:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=VOlBkwqpwzOFD5lCJPD2ZdNxMMOuLr1B/hWH/0jv4SE=;
	b=koWHKPkUozpp86qD1qzA2ruDx+mML5HhlpzVfAJsrqCIGO/SqQAmNMMHmYokwXL7IhHm
	OsAQf0EFoKZIo0h7jMnnTaHP44R9/NvW8ti6Z5r18w5pJxAktBaPSsrxhvQC4rqfaEiu
	rIEyaxu9yCaDAjrceO9mdP8V87rf9TI5KHIVTD+lFg7xJVjNX2S87UKEV4nZhylugIxq
	zbwAe74DLlfgl/wgXO82ok8QUPGavPA8hFbRm+kyayZ1+zAr3T5XLLxuc7yXnpfvxqy4
	jbSz+cWeqsuC4UR5tc7b1PkpFPUjBuHWUOXVkFhQck3QsQyJmzlnenYAfl33rbFBNmgr
	kw== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
	by userp2130.oracle.com with ESMTP id 2rvwk3vk3e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 17 Apr 2019 17:43:07 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
	by userp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3HHh1xU082226; Wed, 17 Apr 2019 17:43:06 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userp3030.oracle.com with ESMTP id 2ru4vtxrep-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 17 Apr 2019 17:43:06 +0000
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x3HHh5N6000598;
	Wed, 17 Apr 2019 17:43:05 GMT
Received: from [10.39.248.223] (/10.39.248.223)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 17 Apr 2019 10:43:05 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: GRUB fails to load kernel on linux-sparc64
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <9de6ffd2-8f1e-763c-023b-336ebf61aa73@physik.fu-berlin.de>
Date: Wed, 17 Apr 2019 11:43:01 -0600
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <82FC619C-0A07-4C64-A5BC-B4FF088E914B@oracle.com>
References: <b8c6749b-acec-d290-72aa-1996e0d0d200@physik.fu-berlin.de>
	<29D460D6-FD5B-43ED-928A-8225056DB640@oracle.com>
	<3f93dee9-dcf9-407e-2d45-110f4371786b@physik.fu-berlin.de>
	<CAEaD8JOZV-F7jVtKKhUa4bqKw4G4tC+7tZ1jp+trKr21YvgE=w@mail.gmail.com>
	<bb10d0ff-86ef-0726-b029-55853c56ee7d@physik.fu-berlin.de>
	<9de6ffd2-8f1e-763c-023b-336ebf61aa73@physik.fu-berlin.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9230
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904170118
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9230
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1904170118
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
X-List-Received-Date: Wed, 17 Apr 2019 17:43:13 -0000


> On Apr 17, 2019, at 3:40 AM, John Paul Adrian Glaubitz =
<glaubitz@physik.fu-berlin.de> wrote:
>=20
> On 4/17/19 11:34 AM, John Paul Adrian Glaubitz wrote:
>> Going to decompress the kernel now and see if that helps. I'm just =
surprised
>> that GRUB supposedly doesn't support compressed kernels on sparc64 =
when
>> we have used that before with 2.02.
>=20
> Okay, the uncompressed kernel works. Guess it was just pure luck that =
it
> worked with the compressed one in the past.

I don=E2=80=99t know the history behind the compression limitation, it =
was documented as a platform limitation before I started using GRUB on =
SPARC64.  It may be related to the hardcoded 2M heap.  In the past =
I=E2=80=99ve bumped it up and had better results with other things. You =
could try increasing it in: grub-core/kern/ieee1275/init.c (line 156) =
and see if it resolves your problem. I don=E2=80=99t know the impact a =
change like this would cause to older platforms or if the maintainers =
would accept such a change.



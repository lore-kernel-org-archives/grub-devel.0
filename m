Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jFLEA-0001Xl-Qx
	for mharc-grub-devel@gnu.org; Fri, 20 Mar 2020 13:14:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57981)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <eric.snowberg@oracle.com>) id 1jFLE8-0001Sw-2q
 for grub-devel@gnu.org; Fri, 20 Mar 2020 13:14:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eric.snowberg@oracle.com>) id 1jFLE5-0000oT-VU
 for grub-devel@gnu.org; Fri, 20 Mar 2020 13:14:31 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:33438)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
 id 1jFLE5-0000mV-L7
 for grub-devel@gnu.org; Fri, 20 Mar 2020 13:14:29 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 02KHCplU076717;
 Fri, 20 Mar 2020 17:14:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=content-type :
 mime-version : subject : from : in-reply-to : date : cc :
 content-transfer-encoding : message-id : references : to;
 s=corp-2020-01-29; bh=Wx1QBG/J37vMq80qQaxEcS92KHkXWZCeeiQV9RNJEjw=;
 b=bOnP9ScpioqBvkel5StXuYCgWwRuwlvYOZnGuqvXmGHGftkJvcannv2QBDXEaFbvmHhR
 dVUWr1emsl61Y2SLWmh3M+m30S7Wc8X0eP2e/CgNfvfoA2nuCza++62J8oY3tWC/5Ueb
 iXEViAdL5n3TTOXhklkKVk1l6HdGBVCISmQ+gGI97hn3zltK8UM8Ip/c6BGjMmSJnj2k
 8KfBAAdCjHa22JM4B7bsTSLN1eS/RNS8G8HuNGRFBSJb7DNh2TLnFzQMBeCyh2fzTjTS
 z3Vp4WszpMxTAc8ZMwVjTl7g2DXuQvbyVdXCnAY6ORtuWJotR27n10XuJjehtwm2ESy6 kQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2120.oracle.com with ESMTP id 2yrq7mes4w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Mar 2020 17:14:25 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 02KHChOH067524;
 Fri, 20 Mar 2020 17:14:24 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
 by userp3030.oracle.com with ESMTP id 2ys8rqb619-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Mar 2020 17:14:24 +0000
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
 by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id 02KHENpc010900;
 Fri, 20 Mar 2020 17:14:23 GMT
Received: from dhcp-10-65-137-115.vpn.oracle.com (/10.65.137.115)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 20 Mar 2020 10:14:22 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: Verifier running out of memory on ieee1275/powerpc64
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <df3214b1-97be-006a-af2e-bc065cb4e142@linux.ibm.com>
Date: Fri, 20 Mar 2020 11:14:20 -0600
Cc: Simon Hardy <simon.hardy@itdev.co.uk>
Content-Transfer-Encoding: quoted-printable
Message-Id: <39F5EDFC-196A-480B-BEB3-DDA2A1D34BF7@oracle.com>
References: <a09d69a2-8e3d-54ba-394e-4c7090ce2df3@linux.ibm.com>
 <20200318155906.GC2186@itdev.co.uk>
 <7ba9fa0c-75ad-e3c7-77ab-08b983ccae30@linux.ibm.com>
 <8066faa6-3879-91a2-80c6-c5ca6c753a7b@linux.ibm.com>
 <20200318221729.GA4451@itdev.co.uk>
 <df3214b1-97be-006a-af2e-bc065cb4e142@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9566
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 phishscore=0
 malwarescore=0 mlxscore=0 mlxlogscore=999 adultscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2003020000
 definitions=main-2003200070
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9566
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 suspectscore=0
 adultscore=0 bulkscore=0 mlxlogscore=999 priorityscore=1501 clxscore=1011
 malwarescore=0 mlxscore=0 phishscore=0 impostorscore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2003020000
 definitions=main-2003200070
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 20 Mar 2020 17:14:33 -0000


> On Mar 19, 2020, at 10:37 AM, Stefan Berger <stefanb@linux.ibm.com> =
wrote:
>=20
> On 3/18/20 6:17 PM, Simon Hardy wrote:
>>>> I was wondering whether it would not be possible to load the raw =
file
>>>> into memory, pass it to the firmware for hashing (and logging) via =
the
>>>> verifier, and if we do not trust that the firmware treated the file =
data
>>>> as a read-only array, load the file again into the same array right
>>>> after. This way we wouldn't need more memory. [*] However, I am not =
sure
>>>> how it fits into the architecture with the verifiers or whether the =
TPM
>>>> verifier would have to take on a special role (possibly with a =
flag)
>>>> then.
>>>>=20
>>>> You didn't pick up on the idea of a bigger heap. Is there a problem =
with
>>>> the heap size somehow? My machine has GBs of memory, so it really
>>>> shouldn't be a problem to get memory.
>>> I think that's the problem to solve, at least for this platform, =
since none
>>> of the verifiers will work due to the memory exhaustion issue.
>> Increasing the heap size may be the easiest way for you to solve this
>> problem. I am not so familiar with the issues around doing this, but =
I
>> have seen recent discussion on this list.
>=20
> I found the lsmmap command and it shows me some impressive memory =
ranges to be known:
>=20
> base_addr =3D 0x4000, length =3D 0x17c000, available RAM
>=20
> base_addr =3D 0x1fffff, length =3D 0x1, available RAM
>=20
> base_addr =3D 0x21ffff, length =3D 0x1, available RAM
>=20
> base_addr =3D 0x2000000, length =3D 0x7bbf0000, available RAM
>=20
> base_addr =3D 0x7feffffff, length =3D 0x1, available RAM
>=20
> base_addr =3D 0x800903dc, length =3D 0x7ff6fc24, available RAM
>=20
> There's more than needed memory here. It doesn't seem to be available =
for grub_malloc, though.

On SPARC, I thought the code was never written to claim memory in =
different regions.
Does that same problem exist on PPC?

I ran into a lot of memory corruption problems with ofdisk.  I don=E2=80=99=
t know if this
will solve your problem, but you could try this patch:

https://lists.gnu.org/archive/html/grub-devel/2016-06/msg00035.html

I couldn=E2=80=99t get any new ieee1275 code to work without it.



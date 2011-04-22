Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QDNTp-0008JI-7z
	for mharc-grub-devel@gnu.org; Fri, 22 Apr 2011 17:01:33 -0400
Received: from eggs.gnu.org ([140.186.70.92]:60611)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QDNTn-0008J9-Fe
	for grub-devel@gnu.org; Fri, 22 Apr 2011 17:01:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QDNTm-0004Uy-0N
	for grub-devel@gnu.org; Fri, 22 Apr 2011 17:01:31 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:62745)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1QDNTl-0004UW-RY
	for grub-devel@gnu.org; Fri, 22 Apr 2011 17:01:29 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	p3ML1OK6020767
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 22 Apr 2011 21:01:26 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	p3ML1NN8022948
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 22 Apr 2011 21:01:23 GMT
Received: from abhmt008.oracle.com (abhmt008.oracle.com [141.146.116.17])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p3ML1MfN017640
	for <grub-devel@gnu.org>; Fri, 22 Apr 2011 16:01:22 -0500
Received: from [192.168.2.5] (/108.13.152.23)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 22 Apr 2011 14:01:22 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1084)
Subject: Re: Issues with grub.cfg
From: Seth Goldberg <seth.goldberg@oracle.com>
In-Reply-To: <4DA55E8C.8080208@gmail.com>
Date: Fri, 22 Apr 2011 14:01:23 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <3929D0AC-4481-484C-816F-C05667656E9D@oracle.com>
References: <BANLkTikRZbvY6BNWGj=gT=qPQUP9ywu+dw@mail.gmail.com>	<4DA3F9B4.8020001@gmail.com>
	<564F3238-231E-4F24-B186-FF4FABEDED0C@oracle.com>
	<4DA55E8C.8080208@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1084)
X-Source-IP: acsinet15.oracle.com [141.146.126.227]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090206.4DB1ECA6.0028:SCFMA922111,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 148.87.113.121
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
X-List-Received-Date: Fri, 22 Apr 2011 21:01:32 -0000


On Apr 13, 2011, at 1:27 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:

> On 13.04.2011 01:41, Seth Goldberg wrote:
>> It has been fixed and should boot fine with the latest opensolaris =
release.
>>=20
> Inspection revealed that this problem was indeed fixed. However =
trouble
> was -B console=3Dgraphics. What is expected from GRUB when -B
> console=3Dgraphics ?=20

  That the console be in 640x480x16 and that the requisite video info be =
filled into the mbi1.

 --S

>> On Apr 11, 2011, at 9:05 PM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko<phcoder@gmail.com> wrote:
>>=20
>>> On 12.04.2011 08:48, Harshit Jain wrote:
>>>> 1) GRUB shell is able to detect the label 'rpool' for booting
>>>> Openindiana. However, on selecting menuentry named 'Solaris' =
computer
>>>> reboots without giving any output.
>>> This one is because of the bug in 32-bit Opensolaris kernel. I =
thought
>>> they already fixed it. Following patch will ignore bogus values in
>>> multiboot header:
>>>=20
>>> =3D=3D=3D modified file 'grub-core/loader/i386/multiboot_mbi.c'
>>> --- grub-core/loader/i386/multiboot_mbi.c       2010-09-29 21:51:12 =
+0000
>>> +++ grub-core/loader/i386/multiboot_mbi.c       2010-12-18 13:31:58 =
+0000
>>> @@ -101,7 +101,7 @@
>>>                        "unsupported flag: 0x%x", header->flags);
>>>    }
>>>=20
>>> -  if (header->flags & MULTIBOOT_AOUT_KLUDGE)
>>> +  if (0)//(header->flags & MULTIBOOT_AOUT_KLUDGE)
>>>    {
>>>      int offset =3D ((char *) header - buffer -
>>>                   (header->header_addr - header->load_addr));
>>>=20
>>>=20
>>>=20
>>> --=20
>>> Regards
>>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>>=20
>>>=20
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



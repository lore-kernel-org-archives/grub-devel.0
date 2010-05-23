Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OGHzB-0001j1-9M
	for mharc-grub-devel@gnu.org; Sun, 23 May 2010 16:41:25 -0400
Received: from [140.186.70.92] (port=44923 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OGHz8-0001h2-Gk
	for grub-devel@gnu.org; Sun, 23 May 2010 16:41:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OGHz6-00083A-Q0
	for grub-devel@gnu.org; Sun, 23 May 2010 16:41:22 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:27770)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OGHz6-00082p-Kt
	for grub-devel@gnu.org; Sun, 23 May 2010 16:41:20 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4NKfG1W015558
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sun, 23 May 2010 20:41:17 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4NIDWHC007210
	for <grub-devel@gnu.org>; Sun, 23 May 2010 20:41:15 GMT
Received: from abhmt004.oracle.com by acsmt353.oracle.com
	with ESMTP id 291372131274647266; Sun, 23 May 2010 13:41:06 -0700
Received: from [192.168.2.123] (/74.100.131.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 23 May 2010 13:41:06 -0700
Message-Id: <F9ED9B4A-7738-4D40-8ABF-4A1B3C237485@oracle.com>
From: "seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4BF9839A.2030704@gmail.com>
Content-Type: text/plain;
	charset=utf-8;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: quoted-printable
X-Mailer: iPhone Mail (7D11)
Mime-Version: 1.0 (iPhone Mail 7D11)
Date: Sun, 23 May 2010 13:41:01 -0700
References: <1268605383.2839.26.camel@homenes1>
	<4BB657BB.60801@gmail.com>	<1270669741.2732.129.camel@homenes1>
	<4BBCED68.3080900@gmail.com>	<1270762038.2730.37.camel@homenes1>
	<4BC892C3.3090507@gmail.com>	<1271794445.4221.93.camel@pracovna>	<1274485618.18038.56.camel@pracovna>	<4BF86523.4090509@gmail.com>
	<1274610426.5231.67.camel@pracovna>	<4BF93F58.3080307@gmail.com>
	<1274634978.6742.13.camel@pracovna> <4BF9839A.2030704@gmail.com>
X-Auth-Type: Internal IP
X-Source-IP: acsinet15.oracle.com [141.146.126.227]
X-CT-RefId: str=0001.0A090205.4BF992ED.018E:SCFMA922111,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [Patch] [bug #26237] multiple problems with usb devices
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 23 May 2010 20:41:24 -0000



On May 23, 2010, at 12:35 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.co=20
m> wrote:

>
>> Vladimir '=3DCF=3D86-coder/phcoder' Serbinenko wrote:
>
>> =3D20
>>> Ale=3DC5=3DA1 Nesrsta wrote:
>>>   =3D20
>>>> I will look into yeeloongfw branch, I got Bazaar working yesterday
>>>> evening only... I agree with You, first should be solved known =20
>>>> proble=3D
> ms
>>>> on simple base.
>>>> Unfortunately, I probably cannot help You as I don't have GEODE or
>>>> Yeeloong... I can hope only that my corrections would help You or
>>>> inspire You in some other ways.
>>>> For me were very "disgusting", unexpected and hard to find =20
>>>> problems w=3D
> ith
>>>> short max. packet size on control pipe and problem with toggling =20=

>>>> bulk=3D
>
>>>> transfers when EP have numbers 0x01 and 0x81.
>>>>
>>>> =3D20
>>>>     =3D20
>>> Forgot to mention: on Yeeloong the value you write into  registers
>>> expecting the memory address is not the same as the value of the =20
>>> point=3D
> er
>>> so simple cast won't work. You need to use dma32_alloc, =20
>>> dma_get_virt a=3D
> nd
>>> dma_get_phys functions.
>>>   =3D20
>>
>> Hi,
>>
>> it is interesting - why on Yeeloong only ? Why it is not needed on
>> "normal" GRUB ?
>> =3D20
> There are multiple considerations:
> 1) PCI BARs on Yeeloong don't map into standard address space but in
> separate windows found at 0xb0000000.
> 2) In kernel mode memory starts from 0x80000000 and not 0 as on x86 in
> no-paging mode.
> 3) But if you want to circumvent cache you need to OR 0x20000000 to =20=

> your
> address
> 4) PCI DMA space starts from 0x80000000
> So if you allocate e.g. 0x81234560 then you have to write 0x81234560 =20=

> to
> registers but use 0xa1234560 in pointer.
> On some platforms like sparc and PPC grub has to work in an =20
> environment
> where mapping is even more difficult.
>> And another idea - could be there some problem with PCI memory mapped
>> register access caching ? Some Linux drivers uses so called "barrier"
>> when doing access to PCI memory to be sure that previous access was
>> really done - could be there such case ?
>> =3D20
> I'm not sure. I've looked into intel manual and it looks like it
> supposes mobo has some kind of way to inform CPU of memory writes/=20
> reads.
> This may be wrong impression from very fast look into spec.
> Also there are MTRR and cacheability attribute in page table.

Besides cache attributes, another issue is forcing pci express posted =20=

writes to hit the device (reading back from that same address causes =20
the posted write to hit the device).

   --S




>> Best regards
>> Ales
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> =3D20
>
>
> --=3D20
> Regards
> Vladimir '=3DCF=3D86-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


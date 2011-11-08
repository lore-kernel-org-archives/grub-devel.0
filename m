Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RNqF0-00076u-9z
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2011 13:17:46 -0500
Received: from eggs.gnu.org ([140.186.70.92]:45315)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RNqEx-00073b-PW
	for grub-devel@gnu.org; Tue, 08 Nov 2011 13:17:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RNqEw-0006Bd-NX
	for grub-devel@gnu.org; Tue, 08 Nov 2011 13:17:43 -0500
Received: from rcsinet15.oracle.com ([148.87.113.117]:35631)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RNqEw-0006BU-Eo
	for grub-devel@gnu.org; Tue, 08 Nov 2011 13:17:42 -0500
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pA8IHc7c016181
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Tue, 8 Nov 2011 18:17:39 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pA8IHbTm020932
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Tue, 8 Nov 2011 18:17:38 GMT
Received: from abhmt110.oracle.com (abhmt110.oracle.com [141.146.116.62])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pA8IHWUN002689; Tue, 8 Nov 2011 12:17:32 -0600
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 08 Nov 2011 10:17:31 -0800
Date: Tue, 8 Nov 2011 10:16:12 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Support OpenIndiana in GRUB2
In-Reply-To: <4EB884CD.2050106@gmail.com>
Message-ID: <alpine.GSO.2.00.1111081013230.965@oretfbsg>
References: <4EB8839C.2000701@gmail.com> <4EB884CD.2050106@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED; BOUNDARY="-559023410-678972560-1320776173=:965"
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090207.4EB97243.0073,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
Cc: oi-dev@openindiana.org, developer@lists.illumos.org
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
X-List-Received-Date: Tue, 08 Nov 2011 18:17:44 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-678972560-1320776173=:965
Content-Type: TEXT/PLAIN; charset=UTF-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE



Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the following=
 on...:

> Resending because of wrong oi-dev address at first try which caused it
> to be rejected from other 2 lists as well
> On 08.11.2011 02:19, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> With this patch on top of trunk I was able to compile (using GCC+GAS+GNU
>> LD), install, generate config and boot OpenIndiana. Some areas are grey
>> to me. As like:
>> 1) Is it better to determine zfs-bootfs parameter on boot or on config.

(These opinions are based on Oracle Solaris):
Some grub entries may not specify a bootfs, in which case, GRUB should=20
derive it from the bootfs property in the pool

>> GRUB-Legacy does former but it has the problem that rpool may be
>> inaccessible to GRUB (it may be that only /boot/grub is accessible to it=
)

   If the rpool is in accessible, then the top-level dataset should also be=
=20
inaccessible (unless I'm misunderstanding what you mean).

>> 2) What's the best way to handle "local" keyword?

   Remove it ;) ?

>> 3) Does Illumos support* multiple kernels?

(For O.S.)  This is something that developers would use, IMHO, but not=20
something for production, because the boot environment construct is used to=
=20
isolate different bootable instances.

  --S
---559023410-678972560-1320776173=:965--


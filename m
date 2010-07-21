Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ObhK5-0006OE-CY
	for mharc-grub-devel@gnu.org; Wed, 21 Jul 2010 17:59:29 -0400
Received: from [140.186.70.92] (port=43233 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ObhK2-0006M9-0C
	for grub-devel@gnu.org; Wed, 21 Jul 2010 17:59:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1ObhK0-0004j2-BY
	for grub-devel@gnu.org; Wed, 21 Jul 2010 17:59:25 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:35277)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1ObhK0-0004iG-6I
	for grub-devel@gnu.org; Wed, 21 Jul 2010 17:59:24 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o6LLxJBf002012
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 21 Jul 2010 21:59:20 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o6KH6jgn002853
	for <grub-devel@gnu.org>; Wed, 21 Jul 2010 21:59:17 GMT
Received: from abhmt019.oracle.com by acsmt354.oracle.com
	with ESMTP id 425347811279749444; Wed, 21 Jul 2010 14:57:24 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 21 Jul 2010 14:57:24 -0700
Date: Wed, 21 Jul 2010 14:56:25 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4C476C56.3070106@gmail.com>
Message-ID: <alpine.GSO.2.00.1007211455180.101472@oretfbsg.ybpny>
References: <AANLkTikXMUh6OP2g_r2Ah_KCfTVuU3S6XwvZ7YA6nGWX@mail.gmail.com>
	<4C476C56.3070106@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-725123414-1279749385=:101472"
X-Source-IP: acsmt354.oracle.com [141.146.40.154]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090207.4C476DB6.0236:SCFMA4539814,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: ZFS on Debian GNU/kFreeBSD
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
X-List-Received-Date: Wed, 21 Jul 2010 21:59:27 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-725123414-1279749385=:101472
Content-Type: TEXT/PLAIN; charset=UTF-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE



Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the following=
 on...:

> On 07/21/2010 01:22 PM, Tuco wrote:
>> Hello
>>
>> I've been doing some experiments with ZFS on Debian GNU/kFreeBSD. My
>> goal is to setup ZFS as root filesystem. I setup the ZFS tools in
>> Debian with some tricks (my blog has detail about them:
>> http://tucobsd.blogspot.com/2010/07/how-to-enable-zfs-on-debian-gnukfree=
bsd.html),
>> but when trying to install GRUB in a ZFS filesystem I run into
>> trouble:
>>
>> /usr/sbin/grub-probe: error: cannot find a device for /boot/grub (is
>> /dev mounted?).
>>
>> I checked the command run by grub-install; in a normal (UFS) system
>> this command prints /dev/ad0s2.
>>
>> Is this a known problem? Should I investigate? Can you give some guideli=
ne?
>>
>>
> Yes it is. ZFS is in separate repo and isn't added to grub_probe source
> so it doesn't work in grub-probe.

  The main problem is that the st_dev that you'll get from a call to stat()=
 of=20
a file on a ZFS filesystem won't match the major/minor of any device in /de=
v=20
(at least on Solaris).  You have to look deeper to figure out the pool name=
,=20
then query the pool to figure out its devices.  And if you're REALLY good,=
=20
you'd invoke grub-setup for each member of a root pool mirror :).

  --S
---559023410-725123414-1279749385=:101472--


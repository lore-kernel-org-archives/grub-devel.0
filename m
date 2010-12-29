Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PY0Tu-0001lK-CD
	for mharc-grub-devel@gnu.org; Wed, 29 Dec 2010 13:10:38 -0500
Received: from [140.186.70.92] (port=52866 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PY0Tr-0001ko-If
	for grub-devel@gnu.org; Wed, 29 Dec 2010 13:10:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PY0Tq-0000x8-DI
	for grub-devel@gnu.org; Wed, 29 Dec 2010 13:10:35 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:60295)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PY0Tq-0000wy-60
	for grub-devel@gnu.org; Wed, 29 Dec 2010 13:10:34 -0500
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	oBTIATht012145
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 29 Dec 2010 18:10:30 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	oBTHJPqv011330
	for <grub-devel@gnu.org>; Wed, 29 Dec 2010 18:10:28 GMT
Received: from abhmt002.oracle.com by acsmt354.oracle.com
	with ESMTP id 914309481293646141; Wed, 29 Dec 2010 10:09:01 -0800
Received: from rebs (/10.142.243.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 29 Dec 2010 10:09:01 -0800
Date: Wed, 29 Dec 2010 10:07:35 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4D1AEF83.9080400@gmail.com>
Message-ID: <alpine.GSO.2.00.1012291007020.228356@oretfbsg>
References: <alpine.GSO.2.00.1012252254110.228356@oretfbsg>
	<4D1AEF83.9080400@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-1492211386-1293646057=:228356"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: `"prefix" is not set` error message in early GRUB startup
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
X-List-Received-Date: Wed, 29 Dec 2010 18:10:36 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-1492211386-1293646057=:228356
Content-Type: TEXT/PLAIN; charset=UTF-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE



Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the following=
 on...:

>
>>  My suggested fix is to move the calls to grub_machine_set_prefix()
>> and grub_set_root_dev before grub_load_modules().  A cursory
>> examination of these functions doesn't reveal any dependence on any
>> loadable modules, but I'm not 100% sure about that.
> The dependence is subtle: set_prefix may require working
> partitions_iterate (I think it does on EFI).
> I'll think how to fix the matters but since normal.mod isn't meant to be
> preloaded, I see the matter as minor.

   I think it's pretty reasonable to preload normal if it's embedded in a p=
xe=20
image, but there is a workaround, so it's not super-urgent.

  --S
---559023410-1492211386-1293646057=:228356--


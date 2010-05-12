Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OC4dV-00061b-HD
	for mharc-grub-devel@gnu.org; Wed, 12 May 2010 01:37:37 -0400
Received: from [140.186.70.92] (port=59458 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OC4dP-0005yp-EU
	for grub-devel@gnu.org; Wed, 12 May 2010 01:37:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OC4dN-00023N-G0
	for grub-devel@gnu.org; Wed, 12 May 2010 01:37:31 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:23251)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OC4dN-00022l-BC
	for grub-devel@gnu.org; Wed, 12 May 2010 01:37:29 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4C5bNmU025541
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 12 May 2010 05:37:25 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4BEVrWW004114
	for <grub-devel@gnu.org>; Wed, 12 May 2010 05:37:22 GMT
Received: from abhmt001.oracle.com by acsmt354.oracle.com
	with ESMTP id 233851631273642586; Tue, 11 May 2010 22:36:26 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 11 May 2010 22:36:26 -0700
Date: Tue, 11 May 2010 22:35:57 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTimHbtbED6Dn4AcmHFC-6qlpRppECjnW0YtMvwaB@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1005112234580.102552@oretfbsg.ybpny>
References: <p2gd019d53c1005050158qe8e19b40xf96805ab877b4d12@mail.gmail.com>
	<alpine.GSO.2.00.1005051014300.101373@oretfbsg.ybpny>
	<AANLkTimHbtbED6Dn4AcmHFC-6qlpRppECjnW0YtMvwaB@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-2071817628-1273642558=:102552"
X-Auth-Type: Internal IP
X-Source-IP: acsinet15.oracle.com [141.146.126.227]
X-CT-RefId: str=0001.0A090206.4BEA3E95.0127:SCFMA922111,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Function parameters support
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
X-List-Received-Date: Wed, 12 May 2010 05:37:34 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-2071817628-1273642558=:102552
Content-Type: TEXT/PLAIN; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE


Quoting BVK Chaitanya, who wrote the following on Wed, 12 May 2010:

> On Wed, May 5, 2010 at 11:06 PM, Seth Goldberg <seth.goldberg@oracle.com>=
 wrote:
>>
>> =A0This is a *great* start, but can you please add support for $* ...
>>
>
> Support for $@, $* and their double quoted forms is added.  Its
> available in people/bvk/func-params branch.
>
> One known bug is, "$@" currently expands to "" when no parameters are
> given which i don't want to fix, until somebody really needs it
> (because it needs to be handled as a special case).
>
> NOTE: As part of supporting $@, $* parameters, i had to rewrite
> arglist to argv conversion code, so patch become little big :(
>

   Awesome, thanks so much :).  What's the plan for moving this to trunk (i=
=2Ee.=20
how much time / testing is needed before it makes it in (maybe that's more=
=20
of a question for phcoder :))?)

  Thanks!
  --S
---559023410-2071817628-1273642558=:102552--


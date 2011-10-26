Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJAie-0002oC-01
	for mharc-grub-devel@gnu.org; Wed, 26 Oct 2011 17:09:04 -0400
Received: from eggs.gnu.org ([140.186.70.92]:50779)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJAib-0002mG-Aq
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:09:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJAiY-00031G-9J
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:09:01 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:45574)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJAiY-000310-07
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:08:58 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p9QL8ukU008236
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 21:08:56 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p9QL8tSZ012081
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 21:08:56 GMT
Received: from abhmt107.oracle.com (abhmt107.oracle.com [141.146.116.59])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p9QL8ooK023599
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 16:08:50 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 26 Oct 2011 14:08:50 -0700
Date: Wed, 26 Oct 2011 14:07:59 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Add prefix option to grub-mkconfig
In-Reply-To: <4EA875C0.3010803@gmail.com>
Message-ID: <alpine.GSO.2.00.1110261407060.445683@oretfbsg>
References: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>
	<loom.20111013T232741-512@post.gmane.org>
	<CAMPnHXxjWP1kes0W9_1CO8LcBxyABnH1pLwSyV51oossP6WV+A@mail.gmail.com>
	<alpine.GSO.2.00.1110261347260.445683@oretfbsg>
	<CAMPnHXyks35BPNSbBMjE8Y=bknGOO04mE1i=iLJPRtM2JsUs4A@mail.gmail.com>
	<4EA875C0.3010803@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-521220821-1319663279=:445683"
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090208.4EA876E9.001F:SCFMA922111,ss=1,re=-4.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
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
X-List-Received-Date: Wed, 26 Oct 2011 21:09:02 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-521220821-1319663279=:445683
Content-Type: TEXT/PLAIN; charset=UTF-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE



Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the following=
 on...:

> On 26.10.2011 22:54, Keshav P R wrote:
>> On Thu, Oct 27, 2011 at 02:18, Seth Goldberg <seth.goldberg@oracle.com
>> <mailto:seth.goldberg@oracle.com>> wrote:
>>
>>     Hi,
>>
>>      Personally, I'd love to see boot-directory go away also -- I
>>     think you should be able to specify the exact directory you want
>>     without worrying about /grub being appended.  Same goes for mkconfig=
=2E
>>
>>      --S
>>
>>
>> Yes, that would be best and gives direct control to the user. For now
>> GRUB_PREFIX denotes that final dir (atleast in the scripts).
>>
> Ok, I open directory you specifiec without thinking too much and spill
> loads of files in it. Happy sorting.

   That's kinda the way I feel about boot-directory ;).  One cannot protect=
=20
users from themselves for everything ;).

  --S
---559023410-521220821-1319663279=:445683--


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJBu5-00069Y-Qr
	for mharc-grub-devel@gnu.org; Wed, 26 Oct 2011 18:24:57 -0400
Received: from eggs.gnu.org ([140.186.70.92]:36030)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJBu3-00066g-Hv
	for grub-devel@gnu.org; Wed, 26 Oct 2011 18:24:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJBu1-0001zn-1x
	for grub-devel@gnu.org; Wed, 26 Oct 2011 18:24:55 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:18567)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJBu0-0001zg-KF
	for grub-devel@gnu.org; Wed, 26 Oct 2011 18:24:52 -0400
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p9QMOo5X021595
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 22:24:51 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p9QMOnmk011173
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 22:24:50 GMT
Received: from abhmt113.oracle.com (abhmt113.oracle.com [141.146.116.65])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p9QMOi3Y018767
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 17:24:44 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 26 Oct 2011 15:24:44 -0700
Date: Wed, 26 Oct 2011 15:23:51 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Add prefix option to grub-mkconfig
In-Reply-To: <4EA87EC3.7080701@gmail.com>
Message-ID: <alpine.GSO.2.00.1110261522140.445683@oretfbsg>
References: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>
	<loom.20111013T232741-512@post.gmane.org>
	<CAMPnHXxjWP1kes0W9_1CO8LcBxyABnH1pLwSyV51oossP6WV+A@mail.gmail.com>
	<alpine.GSO.2.00.1110261347260.445683@oretfbsg>
	<CAMPnHXyks35BPNSbBMjE8Y=bknGOO04mE1i=iLJPRtM2JsUs4A@mail.gmail.com>
	<4EA875C0.3010803@gmail.com>
	<alpine.GSO.2.00.1110261407060.445683@oretfbsg>
	<4EA87832.3000909@gmail.com>
	<alpine.GSO.2.00.1110261417450.445683@oretfbsg>
	<4EA87EC3.7080701@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-1506632846-1319667832=:445683"
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090202.4EA888B3.0040:SCFMA922111,ss=1,re=-4.000,fgs=0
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
X-List-Received-Date: Wed, 26 Oct 2011 22:24:56 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-1506632846-1319667832=:445683
Content-Type: TEXT/PLAIN; charset=UTF-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE



Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the following=
 on...:

> On 26.10.2011 23:22, Seth Goldberg wrote:
>>
>>>>   That's kinda the way I feel about boot-directory ;).  One cannot
>>>> protect users from themselves for everything ;).
>>>>
>>> Then you'll probably agree to rediscuss this issue after all
>>> platform-specific files are moved into their subdirectories. Should tak=
e
>>> care of the most of issue nicely.
>>
>>  I think that addresses my personal issue, but maybe not for others
>> that want to put it in directory X not X/$platform.  Would you be
>> amenable to an additional override flag?  Like
>> --force-prefix=3D/real/path/to/modules_and_stuff?
>>
> prefix will be "X". Just on runtime it will add platform to it when
> loading modules and .lst (but not locale, themes and grub.cfg)

   Sorry -- prefix is the wrong term.  It is interesting that you're going=
=20
beyond what I thought, though; I thought you were just going to do what=20
grub-mkrescue did by creating the platform subdirs and putting grub.cfg in=
=20
there that does platform-specific stuff then sources ../grub.cfg;  I think=
=20
that was a good approach, since you ended up with the generic entries in th=
e=20
=2E./grub.cfg file and platform-specific goodness in the platform dirs.

  --S
---559023410-1506632846-1319667832=:445683--


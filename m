Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJAwQ-0008Fp-9J
	for mharc-grub-devel@gnu.org; Wed, 26 Oct 2011 17:23:18 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47684)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJAwO-0008FI-6b
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:23:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJAwN-0006hn-9D
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:23:16 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:35343)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJAwM-0006hd-Tu
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:23:15 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p9QLNC1E016402
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 21:23:13 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p9QLNChN001696
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 21:23:12 GMT
Received: from abhmt118.oracle.com (abhmt118.oracle.com [141.146.116.70])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p9QLN6pa031620
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 16:23:07 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 26 Oct 2011 14:23:06 -0700
Date: Wed, 26 Oct 2011 14:22:13 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Add prefix option to grub-mkconfig
In-Reply-To: <4EA87832.3000909@gmail.com>
Message-ID: <alpine.GSO.2.00.1110261417450.445683@oretfbsg>
References: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>
	<loom.20111013T232741-512@post.gmane.org>
	<CAMPnHXxjWP1kes0W9_1CO8LcBxyABnH1pLwSyV51oossP6WV+A@mail.gmail.com>
	<alpine.GSO.2.00.1110261347260.445683@oretfbsg>
	<CAMPnHXyks35BPNSbBMjE8Y=bknGOO04mE1i=iLJPRtM2JsUs4A@mail.gmail.com>
	<4EA875C0.3010803@gmail.com>
	<alpine.GSO.2.00.1110261407060.445683@oretfbsg>
	<4EA87832.3000909@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090202.4EA87A41.00AD:SCFMA922111,ss=1,re=-4.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Wed, 26 Oct 2011 21:23:17 -0000


>>   That's kinda the way I feel about boot-directory ;).  One cannot
>> protect users from themselves for everything ;).
>>
> Then you'll probably agree to rediscuss this issue after all
> platform-specific files are moved into their subdirectories. Should take
> care of the most of issue nicely.

  I think that addresses my personal issue, but maybe not for others that want 
to put it in directory X not X/$platform.  Would you be amenable to an 
additional override flag?  Like --force-prefix=/real/path/to/modules_and_stuff?

  --S


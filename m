Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VPGo1-00017m-Pl
	for mharc-grub-devel@gnu.org; Thu, 26 Sep 2013 15:00:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58590)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VPGns-00014Z-3S
	for grub-devel@gnu.org; Thu, 26 Sep 2013 15:00:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VPGnj-0005VB-42
	for grub-devel@gnu.org; Thu, 26 Sep 2013 15:00:43 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:37920)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VPGni-0005V7-UA
	for grub-devel@gnu.org; Thu, 26 Sep 2013 15:00:35 -0400
Received: from ucsinet22.oracle.com (ucsinet22.oracle.com [156.151.31.94])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.1/Sentrion-MTA-4.3.1) with
	ESMTP id r8QJ0Xn3001776
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 19:00:34 GMT
Received: from aserz7022.oracle.com (aserz7022.oracle.com [141.146.126.231])
	by ucsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r8QJ0WYV012728
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 19:00:32 GMT
Received: from abhmt110.oracle.com (abhmt110.oracle.com [141.146.116.62])
	by aserz7022.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r8QJ0WMm014900
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 19:00:32 GMT
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 26 Sep 2013 12:00:31 -0700
Date: Thu, 26 Sep 2013 11:57:06 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] grub-install C rewrite
In-Reply-To: <52448222.4010608@gmail.com>
Message-ID: <alpine.GSO.2.00.1309261153250.12024@oretfbsg>
References: <524431E6.60807@gmail.com>
	<20130926133504.GQ13097@csclub.uwaterloo.ca>
	<6B80BB20-BE16-4296-9175-CBC0DD12D004@oracle.com>
	<52448222.4010608@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-1250535321-1380221827=:12024"
X-Source-IP: ucsinet22.oracle.com [156.151.31.94]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Thu, 26 Sep 2013 19:00:52 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-1250535321-1380221827=:12024
Content-Type: TEXT/PLAIN; charset=UTF-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE



Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the following=
 on...:

> On 26.09.2013 19:10, Seth Goldberg wrote:
>>
>>  Ditto here.  I'd prefer it stay *sh.
>>
> Even if it would mean to go with bash?
> Solaris was one of the worst platforms for making grub-install work
> there due to its very limited shell and standard tools behaving
> differently. Frankly I wouldn't be surprised if it got broken for
> solaris again.
> I see Solaris as one of platforms which can benefit a lot from this move.

  My motivation was mainly from a maintenance perspective, but it really=20
depends on how well-structured the C is.  In the past, some essential code=
=20
(*cough* relocator) was implemented monolithically and was extremely diffic=
ult=20
to understand.  There are certainly a lot of positives to implementing it i=
n C=20
(the tons of forks from the file-copies can be eliminated, for example).

  NB: bash is a first-class shell on Solaris these days, so I'm not too=20
concerned about that.

  Thanks,
  --S
---559023410-1250535321-1380221827=:12024--


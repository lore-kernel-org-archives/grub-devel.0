Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZfCBR-0005c4-1E
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2015 15:27:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44573)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZfCBO-0005bq-P1
	for grub-devel@gnu.org; Thu, 24 Sep 2015 15:27:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZfCBK-0007sq-OO
	for grub-devel@gnu.org; Thu, 24 Sep 2015 15:27:54 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:29896)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZfCBK-0007sj-Hs
	for grub-devel@gnu.org; Thu, 24 Sep 2015 15:27:50 -0400
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t8OJRijH020234
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 24 Sep 2015 19:27:44 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.13.8/8.13.8) with ESMTP id t8OJRhx7013811
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Thu, 24 Sep 2015 19:27:43 GMT
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id t8OJRhEo031017;
	Thu, 24 Sep 2015 19:27:43 GMT
Received: from [192.168.2.111] (/209.6.196.81)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 24 Sep 2015 12:27:42 -0700
User-Agent: K-9 Mail for Android
In-Reply-To: <575CD287-60FD-416B-814F-69886E19E091@gmail.com>
References: <20150903193429.GA19514@l.oracle.com>
	<20150908175702.GA20019@l.oracle.com>
	<1441820865.2932.12.camel@z-51.de> <55F2E685.3070900@gmail.com>
	<20150911144833.GA16333@l.oracle.com> <55F2F05E.90503@gmail.com>
	<20150911153453.GB21981@l.oracle.com>
	<20150922182800.GA14331@l.oracle.com>
	<575CD287-60FD-416B-814F-69886E19E091@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: Development practices?
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Date: Thu, 24 Sep 2015 15:27:39 -0400
To: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <3068A4C9-826F-41B5-B0A6-1341375726DD@oracle.com>
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
	Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>,
	Felix Zielcke <fzielcke@z-51.de>, Leif Lindholm <leif.lindholm@linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 24 Sep 2015 19:27:56 -0000

On September 24, 2015 3:09:20 PM EDT, Andrei Borzenkov <arvidjaar@gmail=2Ec=
om> wrote:
>
>
>=D0=9E=D1=82=D0=BF=D1=80=D0=B0=D0=B2=D0=BB=D0=B5=D0=BD=D0=BE =D1=81 iPhon=
e
>
>> 22 =D1=81=D0=B5=D0=BD=D1=82=2E 2015 =D0=B3=2E, =D0=B2 20:28, Konrad Rze=
szutek Wilk
><konrad=2Ewilk@oracle=2Ecom> =D0=BD=D0=B0=D0=BF=D0=B8=D1=81=D0=B0=D0=BB(=
=D0=B0):
>>=20
>>> On Fri, Sep 11, 2015 at 11:34:53AM -0400, Konrad Rzeszutek Wilk
>wrote:
>>> =2E=2E snip=2E=2E
>>>>>>>>> From what I have gathered so far the not enough reviewers
>>>>>>>>> is tied in folks being overworked - so there simply was no
>>>>>>>>> point of posting on the mailing list as nobody had the time
>>>>>>>>> to review it or test it properly?
>>>>>>>=20
>>>>>>> Hi Konrad,
>>>>>>>=20
>>>>>>> back in 2008/2009 (when Marco Gerards gave over Maintainance to
>Robert
>>>>>>> Millan) there were indeed not much people actively reviewing
>code=2E
>>>>>>>=20
>>>>>>> Active people on the mailing list was just given commit access=2E
>It was
>>>>>>> expected that they only commit stuff without posting which
>doesn't need
>>>>>>> a review and complies with the rules back at that time=2E
>>>>>>>=20
>>>>>>> Due to me missing a few years on the mailing list, I can't tell
>you
>>>>>>> unfortunately how it compares to today=2E
>>>>>>=20
>>>>>> Not much changes as far as I can tell=2E
>>>>>=20
>>>>> OK=2E
>>>>>=20
>>>>> What qualifies as needing an review? Personal preference by
>>>>> the patch author?
>>>>=20
>>>> I suppose, common sense=2E When I was given commit access, it was for
>>>> "committing after review" so I still sent all patches to the list=2E
>Then it
>>>> happened that Vladimir dropped off list for a long time and I tried
>to pick
>>>> up obvious bug fixes from list or bug tracker to keep things going=2E
>>>>=20
>>>> I would say, any non-trivial bug fix or feature change needs to be
>posted
>>>> first=2E
>>>>=20
>>>> I would love to have every patch posted and reviewed bug given
>current level
>>>> of activity it is simply unrealistic=2E
>>>=20
>>> I see=2E From my perspective we are paid to work on the hobbies (Xen,
>Linux, etc)
>>> so the activity level is high since we have 8 hours a day to focus
>on it
>>> (minus bug activities, lunch, etc)=2E
>>>=20
>>> While GRUB2 is all volunteer with whatever time can be spared?
>>>=20
>>> What if the companies that employ the committers allowed one day a
>week
>>> to focus on GRUB2 review/maintaince/etc? Would that help?
>>>=20
>>> Or is it unrealistic to expect that from committers employer's?
>>=20
>> ping?
>
>You realize that commiters' employers most likely do no read this list,
>right?
>


True, but I hoped that the commiters's would forward this to their manager=
s=2E

May I assume from your email that if you had one day a week it would allow=
 you to make much more progress on reviews, commits and a release?

>
>>>>=20
>>>>> Thank you for answering my questions!
>>>>=20




Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zkics-0007Mj-2L
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2015 21:07:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43995)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1Zki38-0001eC-Ht
	for grub-devel@gnu.org; Fri, 09 Oct 2015 20:30:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1Zki33-0001C9-Bc
	for grub-devel@gnu.org; Fri, 09 Oct 2015 20:30:10 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:45703)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1Zki33-0001Al-4r
	for grub-devel@gnu.org; Fri, 09 Oct 2015 20:30:05 -0400
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t9A0U31A024085
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Sat, 10 Oct 2015 00:30:03 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id t9A0U3mw001741
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Sat, 10 Oct 2015 00:30:03 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id t9A0U3PT027935;
	Sat, 10 Oct 2015 00:30:03 GMT
Received: from [192.168.2.111] (/209.6.196.81)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 09 Oct 2015 17:30:03 -0700
User-Agent: K-9 Mail for Android
In-Reply-To: <5617AFAF.5020406@gmail.com>
References: <56158B2B.6040205@gmail.com>
	<CAA91j0Uh1tyTG=D6amv=306MQGKDbKuwBz2Zvc99hMioTyj09w@mail.gmail.com>
	<0E11E6D6-2448-4F86-9720-63C115AD08FD@oracle.com>
	<5617AFAF.5020406@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: GNU GRUB maintenance
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Date: Fri, 09 Oct 2015 20:30:01 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>,
	=?UTF-8?Q?Vladimir_=27=CF=86-coder/phcoder=27_Serbinenko?=
	<phcoder@gmail.com>, Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <614D254E-ADC8-46A3-A5C2-E534BD91B7A8@oracle.com>
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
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
X-List-Received-Date: Sat, 10 Oct 2015 00:30:12 -0000

On October 9, 2015 8:14:39 AM EDT, "Vladimir '=CF=86-coder/phcoder' Serbine=
nko" <phcoder@gmail=2Ecom> wrote:
>On 08=2E10=2E2015 21:34, Konrad Rzeszutek Wilk wrote:
>> On October 8, 2015 10:52:25 AM EDT, Andrei Borzenkov
><arvidjaar@gmail=2Ecom> wrote:
>>> On Thu, Oct 8, 2015 at 12:14 AM, Vladimir '=CF=86-coder/phcoder'
>Serbinenko
>>> <phcoder@gmail=2Ecom> wrote:
>>>> Hello, all=2E I'm sorry for not being available to do enough
>>> maintenance
>>>> for GRUB in last time but I was overbooked=2E Yet there is a good
>news=2E
>>> At
>>>> Google there is a 20% project and GRUB has been approved as 20%
>>> project
>>>> for me=2E The goal is to have 2=2E02 released before the end of this
>>> year=2E
>>>> Other than the raw lack of time there is another issue which makes
>>>> maintenance difficult: inefficient VCS=2E
>>>
>>> VCS is actually OK=2E The project of size Linux kernel seems to work
>>> well using pull request e-mails=2E The disadvantages are
>>>
>>> - contributors must have repository available via Internet
>>=20
>>=20
>> That is quite easy nowadays=2E And you can always ask for signed tags
>if you are worried about repos being subverted=2E
>>=20
>>> - contributors are trusted to actually submit pull request for
>branch
>>> that was reviewed
>>=20
>>=20
>> <blinks>
>>=20
>> It is a disadvantage to trust people!?
>>=20
>>=20
>>> - it needs to be done locally and pushed
>>=20
>>=20
>> Or you can have different maintainers pushing the patches in if they
>are Acked or Reviewed=2E
>>=20
>> Meaning the committee does not have to be the same person who
>reviews/acks it=2E
>>=20
>>>
>>>>                                                       It requires
>me
>>> or someone with
>>>> privileges manually copy the patch=2E What other systems would be ok?
>>> It
>>>> obviously has to be a free software and hosted on free
>>> software-friendly
>>>> hosting=2E It also has to have an efficient 1-click merge (so that
>>> someone
>>>> with privileges can get any patch submitted to the system merged in
>>>> couple of clicks)=2E
>>>>
>>>>
>>=20
>> Clicks? That sounds like a GUI thing=2E And it sounds like you need to
>have an admin to set it up, patch it occasionally, deal with spammers,
>etc=2E
>>=20
>> What is wrong with the old mechanism of emails=2E
>>=20
>It takes too much effort to:
>a) Track if there are any unresolved issues

Isn't that the job of the folks submitting the patches?

>b) It takes non-trivial amount of effort to commit once it's reviewed:
>you need to copy patch from mail client to git, do commit, copy
>description and so on

Huh? 'git am' takes your patches in mbox format and commits them in=2E Wit=
h description and all=2E

I just save the emails from the mail client and then apply them all in one=
 go with 'git am -s'=2E


>c) No integration with continuous testing systems

There is no continuous testing at all now=2E

 But if you want - the 0-day build system picks up emails posted on LKML a=
nd compiles them to at least test that are compilable=2E

>
>
>
>------------------------------------------------------------------------
>
>_______________________________________________
>Grub-devel mailing list
>Grub-devel@gnu=2Eorg
>https://lists=2Egnu=2Eorg/mailman/listinfo/grub-devel




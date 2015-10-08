Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZkH0j-00054i-7H
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 15:37:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44568)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZkGxe-0004Tt-OL
	for grub-devel@gnu.org; Thu, 08 Oct 2015 15:34:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZkGxa-0005y4-Fu
	for grub-devel@gnu.org; Thu, 08 Oct 2015 15:34:42 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:47167)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZkGxa-0005xu-92
	for grub-devel@gnu.org; Thu, 08 Oct 2015 15:34:38 -0400
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t98JYXO9017361
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 8 Oct 2015 19:34:33 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.13.8/8.13.8) with ESMTP id t98JYWV2031725
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Thu, 8 Oct 2015 19:34:33 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by userv0121.oracle.com (8.13.8/8.13.8) with ESMTP id t98JYWiV009470;
	Thu, 8 Oct 2015 19:34:32 GMT
Received: from [192.168.2.111] (/209.6.196.81)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 08 Oct 2015 12:34:32 -0700
User-Agent: K-9 Mail for Android
In-Reply-To: <CAA91j0Uh1tyTG=D6amv=306MQGKDbKuwBz2Zvc99hMioTyj09w@mail.gmail.com>
References: <56158B2B.6040205@gmail.com>
	<CAA91j0Uh1tyTG=D6amv=306MQGKDbKuwBz2Zvc99hMioTyj09w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: GNU GRUB maintenance
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Date: Thu, 08 Oct 2015 15:34:25 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <0E11E6D6-2448-4F86-9720-63C115AD08FD@oracle.com>
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Thu, 08 Oct 2015 19:34:44 -0000

On October 8, 2015 10:52:25 AM EDT, Andrei Borzenkov <arvidjaar@gmail=2Ecom=
> wrote:
>On Thu, Oct 8, 2015 at 12:14 AM, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko
><phcoder@gmail=2Ecom> wrote:
>> Hello, all=2E I'm sorry for not being available to do enough
>maintenance
>> for GRUB in last time but I was overbooked=2E Yet there is a good news=
=2E
>At
>> Google there is a 20% project and GRUB has been approved as 20%
>project
>> for me=2E The goal is to have 2=2E02 released before the end of this
>year=2E
>> Other than the raw lack of time there is another issue which makes
>> maintenance difficult: inefficient VCS=2E
>
>VCS is actually OK=2E The project of size Linux kernel seems to work
>well using pull request e-mails=2E The disadvantages are
>
>- contributors must have repository available via Internet


That is quite easy nowadays=2E And you can always ask for signed tags if y=
ou are worried about repos being subverted=2E

>- contributors are trusted to actually submit pull request for branch
>that was reviewed


<blinks>

It is a disadvantage to trust people!?


>- it needs to be done locally and pushed


Or you can have different maintainers pushing the patches in if they are A=
cked or Reviewed=2E

Meaning the committee does not have to be the same person who reviews/acks=
 it=2E

>
>>                                                       It requires me
>or someone with
>> privileges manually copy the patch=2E What other systems would be ok?
>It
>> obviously has to be a free software and hosted on free
>software-friendly
>> hosting=2E It also has to have an efficient 1-click merge (so that
>someone
>> with privileges can get any patch submitted to the system merged in
>> couple of clicks)=2E
>>
>>

Clicks? That sounds like a GUI thing=2E And it sounds like you need to hav=
e an admin to set it up, patch it occasionally, deal with spammers, etc=2E

What is wrong with the old mechanism of emails=2E

>
>It does not like like we have much choice=2E If we speak about free
>external hosting, this is probably github, gerrithub, gitlab=2E I do not
>know if any of them is considered friendly enough by FSF=2E
>
>If we speak about self hosting, then it is probably gerrit and
>reviewboard (I wish we could join KDE reviewboard, but grub hardly can
>be called KDE application =2E=2E=2E :) )
>
>I am not thrilled by github workflows=2E From what I could gather
>gerrithub looks more appealing, but would love to hear from someone
>who actually used both=2E
>
>One problem is that none of them apparently allows reviewing by
>E-Mail=2E This worked (and probably works, just I'm no more involved)
>quite well in KDE reviewboard=2E This means all review must be done via
>web=2E For me it is rather disadvantage=2E Also merged requests are
>removed, which means history and past discussions are no more present=2E
>Which again is better using e-mail review=2E

Aye!

>
>_______________________________________________
>Grub-devel mailing list
>Grub-devel@gnu=2Eorg
>https://lists=2Egnu=2Eorg/mailman/listinfo/grub-devel




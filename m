Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZfBta-00059E-Ff
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2015 15:09:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40162)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZfBtX-00056p-KY
	for grub-devel@gnu.org; Thu, 24 Sep 2015 15:09:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZfBtS-0008JQ-Je
	for grub-devel@gnu.org; Thu, 24 Sep 2015 15:09:27 -0400
Received: from mail-wi0-x22a.google.com ([2a00:1450:400c:c05::22a]:34462)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZfBtS-0008JG-9A
	for grub-devel@gnu.org; Thu, 24 Sep 2015 15:09:22 -0400
Received: by wicfx3 with SMTP id fx3so41783156wic.1
	for <grub-devel@gnu.org>; Thu, 24 Sep 2015 12:09:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=content-type:mime-version:subject:from:in-reply-to:date:cc
	:content-transfer-encoding:message-id:references:to;
	bh=jMrqEO3hXGZTw0NyZmkEoaFuXE9KlxlacM8urqKrXR8=;
	b=mnIPdqJQv1Wi4oMKKSYgCvOLG18913NZDS8r9CIo8FIkriAFN6ixvMct8bwrq//uoC
	N4c/0Y8uqvuuunCazqASyI0ysnPy/jR6WGOmKsH219CtryGRNAUkWgUNhnXodyfkn20v
	RYwn1lN+mmMAo2TMXXPktKDyX29JhCQlpqupP6TrT1o9DJqLIJXX28deX4gW6c+eq5GC
	OGEnzt1nWteanDEjJ3vbSNFXFetbaycho8I8Ph+ytyH3MoPhqWoi6oSTssDVLlW022Z2
	VIHGhsA6LjZ7jHAJZdGKr6gJyC+SfI5RO5uUi+zOcP7GG/PCLoJgiWRNxZ18evm1oTsX
	4nPQ==
X-Received: by 10.194.52.67 with SMTP id r3mr1598915wjo.51.1443121761518;
	Thu, 24 Sep 2015 12:09:21 -0700 (PDT)
Received: from [10.15.146.60] ([195.226.164.210])
	by smtp.gmail.com with ESMTPSA id fu5sm4551858wic.0.2015.09.24.12.09.20
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 24 Sep 2015 12:09:21 -0700 (PDT)
Content-Type: text/plain;
	charset=koi8-r
Mime-Version: 1.0 (1.0)
Subject: Re: Development practices?
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: iPhone Mail (12H321)
In-Reply-To: <20150922182800.GA14331@l.oracle.com>
Date: Thu, 24 Sep 2015 21:09:20 +0200
Content-Transfer-Encoding: quoted-printable
Message-Id: <575CD287-60FD-416B-814F-69886E19E091@gmail.com>
References: <20150903193429.GA19514@l.oracle.com>
	<20150908175702.GA20019@l.oracle.com>
	<1441820865.2932.12.camel@z-51.de> <55F2E685.3070900@gmail.com>
	<20150911144833.GA16333@l.oracle.com> <55F2F05E.90503@gmail.com>
	<20150911153453.GB21981@l.oracle.com>
	<20150922182800.GA14331@l.oracle.com>
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22a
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
X-List-Received-Date: Thu, 24 Sep 2015 19:09:28 -0000



=EF=D4=D0=D2=C1=D7=CC=C5=CE=CF =D3 iPhone

> 22 =D3=C5=CE=D4. 2015 =C7., =D7 20:28, Konrad Rzeszutek Wilk <konrad.wilk@=
oracle.com> =CE=C1=D0=C9=D3=C1=CC(=C1):
>=20
>> On Fri, Sep 11, 2015 at 11:34:53AM -0400, Konrad Rzeszutek Wilk wrote:
>> .. snip..
>>>>>>>> =46rom what I have gathered so far the not enough reviewers
>>>>>>>> is tied in folks being overworked - so there simply was no
>>>>>>>> point of posting on the mailing list as nobody had the time
>>>>>>>> to review it or test it properly?
>>>>>>=20
>>>>>> Hi Konrad,
>>>>>>=20
>>>>>> back in 2008/2009 (when Marco Gerards gave over Maintainance to Rober=
t
>>>>>> Millan) there were indeed not much people actively reviewing code.
>>>>>>=20
>>>>>> Active people on the mailing list was just given commit access. It wa=
s
>>>>>> expected that they only commit stuff without posting which doesn't ne=
ed
>>>>>> a review and complies with the rules back at that time.
>>>>>>=20
>>>>>> Due to me missing a few years on the mailing list, I can't tell you
>>>>>> unfortunately how it compares to today.
>>>>>=20
>>>>> Not much changes as far as I can tell.
>>>>=20
>>>> OK.
>>>>=20
>>>> What qualifies as needing an review? Personal preference by
>>>> the patch author?
>>>=20
>>> I suppose, common sense. When I was given commit access, it was for
>>> "committing after review" so I still sent all patches to the list. Then i=
t
>>> happened that Vladimir dropped off list for a long time and I tried to p=
ick
>>> up obvious bug fixes from list or bug tracker to keep things going.
>>>=20
>>> I would say, any non-trivial bug fix or feature change needs to be poste=
d
>>> first.
>>>=20
>>> I would love to have every patch posted and reviewed bug given current l=
evel
>>> of activity it is simply unrealistic.
>>=20
>> I see. =46rom my perspective we are paid to work on the hobbies (Xen, Lin=
ux, etc)
>> so the activity level is high since we have 8 hours a day to focus on it
>> (minus bug activities, lunch, etc).
>>=20
>> While GRUB2 is all volunteer with whatever time can be spared?
>>=20
>> What if the companies that employ the committers allowed one day a week
>> to focus on GRUB2 review/maintaince/etc? Would that help?
>>=20
>> Or is it unrealistic to expect that from committers employer's?
>=20
> ping?

You realize that commiters' employers most likely do no read this list, righ=
t?


>>>=20
>>>> Thank you for answering my questions!
>>>=20


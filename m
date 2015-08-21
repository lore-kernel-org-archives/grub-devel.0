Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZSqZr-0001xO-1l
	for mharc-grub-devel@gnu.org; Fri, 21 Aug 2015 13:58:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54267)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=56758b3ed1=jbacik@fb.com>) id 1ZSqZo-0001wY-5Z
	for grub-devel@gnu.org; Fri, 21 Aug 2015 13:58:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=56758b3ed1=jbacik@fb.com>) id 1ZSqZj-0007bF-6c
	for grub-devel@gnu.org; Fri, 21 Aug 2015 13:58:04 -0400
Received: from mx0b-00082601.pphosted.com ([67.231.153.30]:46123)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=56758b3ed1=jbacik@fb.com>) id 1ZSqZj-0007b8-0v
	for grub-devel@gnu.org; Fri, 21 Aug 2015 13:57:59 -0400
Received: from pps.filterd (m0004060 [127.0.0.1])
	by mx0b-00082601.pphosted.com (8.14.5/8.14.5) with SMTP id
	t7LHl4sN022094
	for <grub-devel@gnu.org>; Fri, 21 Aug 2015 10:57:57 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fb.com;
	h=message-id : date : from :
	mime-version : to : subject : references : in-reply-to : content-type :
	content-transfer-encoding; s=facebook;
	bh=V+QqQ6Wzh9C1LhdzJ5iNH7FrcHo1mJUQqGeA9gG6YFs=;
	b=AHvWeYaltLV7a7nbooY+M36USFxnbf91nOgyf9V1QP9JEWg1SMVzrvjse+Y8NHhPp543
	gIacKsTwG2JofKYgsIf3bjCTpwvc4lLxYp0/CDP05FFRkQHLHAMtMGCYXYT+xQgM6GkL
	lFm8qRn7oIEfwxdCCF+d4kl1Tznz78x9vNM= 
Received: from mail.thefacebook.com ([199.201.64.23])
	by mx0b-00082601.pphosted.com with ESMTP id 1we6r0rnrc-1
	(version=TLSv1/SSLv3 cipher=AES128-SHA bits=128 verify=NOT)
	for <grub-devel@gnu.org>; Fri, 21 Aug 2015 10:57:57 -0700
Received: from localhost.localdomain (192.168.52.123) by mail.thefacebook.com
	(192.168.16.22) with Microsoft SMTP Server (TLS) id 14.3.248.2;
	Fri, 21 Aug 2015 10:57:55 -0700
Message-ID: <55D766A3.6050402@fb.com>
Date: Fri, 21 Aug 2015 10:57:55 -0700
From: Josef Bacik <jbacik@fb.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.7.0
MIME-Version: 1.0
To: <grub-devel@gnu.org>
Subject: Re: GRUB release schedule?
References: <20150720182245.GC14894@redhat.com>
	<55D7585B.7090508@fb.com>	<20150821171142.GM26663@l.oracle.com>
	<55D75D50.7050002@fb.com> <20150821173018.GA23640@l.oracle.com>
In-Reply-To: <20150821173018.GA23640@l.oracle.com>
Content-Type: text/plain; charset="windows-1252"; format=flowed
Content-Transfer-Encoding: 7bit
X-Originating-IP: [192.168.52.123]
X-Proofpoint-Spam-Reason: safe
X-FB-Internal: Safe
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:5.14.151, 1.0.33,
	0.0.0000
	definitions=2015-08-21_08:2015-08-21, 2015-08-21,
	1970-01-01 signatures=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 67.231.153.30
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
X-List-Received-Date: Fri, 21 Aug 2015 17:58:05 -0000

On 08/21/2015 10:30 AM, Konrad Rzeszutek Wilk wrote:
> On Fri, Aug 21, 2015 at 10:18:08AM -0700, Josef Bacik wrote:
>> On 08/21/2015 10:11 AM, Konrad Rzeszutek Wilk wrote:
>>> On Fri, Aug 21, 2015 at 09:56:59AM -0700, Josef Bacik wrote:
>>>> On 07/20/2015 11:22 AM, Peter Jones wrote:
>>>>> Hi everyone,
>>>>> Is there a plan for when upcoming GNU GRUB releases will happen?
>>>>>
>>>>> As far as I can tell, the last official release on
>>>>> ftp://ftp.gnu.org/gnu/grub/ was 2.00 on 28-Jun-2012, and the last beta
>>>>> on http://alpha.gnu.org/pub/gnu/grub/ for the next version was
>>>>> 2.02~beta2 on 24-Dec-2013 .  There are (give or take) 471 patches
>>>>> committed since that beta 18 months ago.
>>>>>
>>>>> In the mean time, nearly every Linux distro is shipping a package
>>>>> derived from the 2.02~beta2 release plus some number of patches,
>>>>> some from the upstream repo and some not, and it's cumbersome to rectify
>>>>> which ones aren't upstream vs which ones have been fixed upstream with
>>>>> /nearly/ the same patch, etc., with all the noise of so many patches
>>>>> since the release.
>>>>>
>>>>> I suspect this would be better for a lot of GRUB users if releases
>>>>> happened on a regular schedule, or if, relatively often (say once or
>>>>> twice per year), a release schedule that spans several weeks and
>>>>> organized some kind of alpha->beta->release progression were decided
>>>>> upon and followed.
>>>>>
>>>>> So, can we make a release process that happens according to some regular
>>>>> cadence?  What needs to be done to make regular releases happen?  Going
>>>>> for years with the patch volume GRUB sees without doing a release is
>>>>> really not good for anybody.
>>>>>
>>>>
>>>> I'd like to +1 this.  I think the tests are important for sure, but there's
>>>> no reason we can't set a release cadence and at least cut an -rc1 and spend
>>>> some time fixing up the test failures.  Facebook is going to be using grub2
>>>> in our provisioning environment, we would like to have official builds
>>>> rather than running from git.  Thanks,
>>>
>>> What is the tests that are needed? Surely as different distros we could
>>> pool some hardware together to make this work?
>>>
>>
>> There was just some mention of tests failing earlier in the thread, that's
>> what I was talking about.
>
> Right.
>>
>>> What do GRUB maintainers think are the top tests that are needed and
>>> on what architectures? And do you have any ideas on how to automate it?
>>
>> We're automating testing internally by provisioning the different types of
>> boxes we have with grub2.  Once I have the ipv6 and tcp window scaling stuff
>> in I plan to have continuous testing on grub2 to make sure our use case
>> doesn't get broken by somebody.  Thanks,
>
> Fantastic! Would there by any way to get this reflector copied on the emails
> on the testing?

Yeah, Facebook is not interested in carrying internal patches on open 
source patches for long periods of time (obviously we'll carry stuff to 
fix our problem right now while we work out getting it fixed upstream). 
  Whenever anything breaks there will be a loud screaming noise coming 
from my corner of the world followed by emails to everybody who's to 
blame.  Thanks,

Josef



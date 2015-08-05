Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZN5di-0000GB-KI
	for mharc-grub-devel@gnu.org; Wed, 05 Aug 2015 16:50:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45425)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=5659635212=jbacik@fb.com>) id 1ZN5dg-0000G3-W9
	for grub-devel@gnu.org; Wed, 05 Aug 2015 16:50:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=5659635212=jbacik@fb.com>) id 1ZN5db-0002HK-Tf
	for grub-devel@gnu.org; Wed, 05 Aug 2015 16:50:16 -0400
Received: from mx0a-00082601.pphosted.com ([67.231.145.42]:39990)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=5659635212=jbacik@fb.com>) id 1ZN5db-0002GJ-LM
	for grub-devel@gnu.org; Wed, 05 Aug 2015 16:50:11 -0400
Received: from pps.filterd (m0004348 [127.0.0.1])
	by m0004348.ppops.net (8.14.5/8.14.5) with SMTP id t75Kmxvw005337;
	Wed, 5 Aug 2015 13:50:09 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fb.com;
	h=message-id : date : from :
	reply-to : mime-version : to : cc : subject : references : in-reply-to
	: content-type : content-transfer-encoding; s=facebook;
	bh=rt9Te5p12LOOOvZdWY5qhpKa7jrEEhmJncRAlCJxBkk=;
	b=X8iAUieXq/GQWjctHs3RRpe8izY2D3X3ux1uRLoY3kyZSblX61UIzFa1q0tOXspxActd
	5QWYOC56D6L2ybHymRyt4dPInInm4NDcz5mafmRoCkiaW5AiAwg4PoLTiCVGV21MsBHi
	7vF5ghIAxZMEgEMm0gSfQxPNywbJBa2bPWU= 
Received: from mail.thefacebook.com ([199.201.64.23])
	by m0004348.ppops.net with ESMTP id 1w3r78g8ec-1
	(version=TLSv1/SSLv3 cipher=AES128-SHA bits=128 verify=NOT);
	Wed, 05 Aug 2015 13:50:09 -0700
Received: from localhost.localdomain (192.168.52.123) by mail.thefacebook.com
	(192.168.16.15) with Microsoft SMTP Server (TLS) id 14.3.195.1;
	Wed, 5 Aug 2015 13:50:08 -0700
Message-ID: <55C276FE.2010605@fb.com>
Date: Wed, 5 Aug 2015 16:50:06 -0400
From: Josef Bacik <jbacik@fb.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.7.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/3] efinet: handle get_status() properly
References: <1438799799-32097-1-git-send-email-jbacik@fb.com>	<20150805230442.1bf65b2d@opensuse.site>	<55C27179.6020104@fb.com>	<CAEaD8JNnLe-FQbbpbEyYgEyHrkrWLmFkfXZDcyfSZat2SytM9Q@mail.gmail.com>
	<55C27474.9010504@fb.com>
In-Reply-To: <55C27474.9010504@fb.com>
Content-Type: text/plain; charset="windows-1252"; format=flowed
Content-Transfer-Encoding: 7bit
X-Originating-IP: [192.168.52.123]
X-Proofpoint-Spam-Reason: safe
X-FB-Internal: Safe
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:5.14.151, 1.0.33,
	0.0.0000
	definitions=2015-08-05_10:2015-08-05, 2015-08-05,
	1970-01-01 signatures=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 67.231.145.42
Cc: Andrey Borzenkov <arvidjaar@gmail.com>, mchang@suse.com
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
X-List-Received-Date: Wed, 05 Aug 2015 20:50:18 -0000

On 08/05/2015 04:39 PM, Josef Bacik wrote:
> On 08/05/2015 04:32 PM, Vladimir 'phcoder' Serbinenko wrote:
>> This patch improperly assumes that GRUB is the only thing in EFI that
>> transmits. Your patch surely fixed your machine but likely breaks some
>> other machines. Could you instead make an explicit check for (void *)1
>> and add a comment on which machine it's necessary?
>>
>
> Yeah this is kind of a crap trade-off I know.  The problem is this is
> just on one box I'm testing with, we've got _a metric shit ton_ of
> boxes, if one of them returns 0x2 suddenly it can't be provisioned.  I
> realize this is racey with other things on UEFI doing stuff, but I don't
> have a better answer.  Maybe a range check for obviously bogus
> addresses?  Or maybe once we get a non-NULL from GetStatus() we call it
> again until we get a NULL from GetStatus()?  Thanks,
>

Could also just add a variable along the lines of 
"net_known_shitty_efi_firmware" and only do this if that variable is 
set, that way it's the users choice to work around this or not.  Thanks,

Josef



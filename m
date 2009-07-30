Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWYnS-00023i-J2
	for mharc-grub-devel@gnu.org; Thu, 30 Jul 2009 12:48:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWYnQ-000203-MR
	for grub-devel@gnu.org; Thu, 30 Jul 2009 12:48:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWYnN-0001tH-0S
	for grub-devel@gnu.org; Thu, 30 Jul 2009 12:48:00 -0400
Received: from [199.232.76.173] (port=40112 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWYnM-0001t0-NK
	for grub-devel@gnu.org; Thu, 30 Jul 2009 12:47:56 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:55257)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <patrik.hornik@gmail.com>) id 1MWYnM-0001jV-00
	for grub-devel@gnu.org; Thu, 30 Jul 2009 12:47:56 -0400
Received: by fxm1 with SMTP id 1so752952fxm.31
	for <grub-devel@gnu.org>; Thu, 30 Jul 2009 09:47:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:reply-to:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=WqCg9E5SvfZZXts/iVwFPbn3JEesTtiQV9UQTni15tM=;
	b=iW1riSZxZeTSRcX4GcfFqpzxZA4gKpiAQmdMyDUshkw5LvplILagnJngSry+BjAlPR
	Q6w5QlSzwvVSYXcMnAPKGttETmOCpsUYIBEpUZSquzl34zpF0DqkqWYBrBxS+b0VLIij
	SB4U5rhOU6hNzA7UAtWNy7A20vP7V3PhdkcfQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:reply-to:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=w9wxwhUZdREjnxGJlzLcWw1391QD47ohtH+YuDIPwfKuawfXMPFFue1vpubhBh6K4t
	q9V57koIPP9YBxDf0DHXSPASFbj917weAHbIDA39fR9hjFhafBz3HuCoqfZAuVa0DNMw
	v1eXQSSPB5YLJXH+5Do4bmagx4JlixUGXfXPw=
MIME-Version: 1.0
Sender: patrik.hornik@gmail.com
Received: by 10.204.118.207 with SMTP id w15mr1431234bkq.97.1248972473171; 
	Thu, 30 Jul 2009 09:47:53 -0700 (PDT)
In-Reply-To: <ca0f59980907280815x17dfd0bdg4d987736250b7555@mail.gmail.com>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<1340f8530907191211o53119415nf7510cc1e7a89ee1@mail.gmail.com>
	<ca0f59980907191234o286574b3j94a60760abff5eae@mail.gmail.com>
	<1340f8530907271358g2634fe16w15d4297b1b8f30df@mail.gmail.com>
	<ca0f59980907272027o6fb0df5fk640cd35e79ce6a5f@mail.gmail.com>
	<ca0f59980907280657n7d7dc65ay50b98595be9ace8@mail.gmail.com>
	<ca0f59980907280815x17dfd0bdg4d987736250b7555@mail.gmail.com>
Date: Thu, 30 Jul 2009 18:47:53 +0200
X-Google-Sender-Auth: 85294f2646e2ea67
Message-ID: <1340f8530907300947x3301f8a1w15e549e5c3e4d81b@mail.gmail.com>
From: =?ISO-8859-1?Q?Patrik_Horn=EDk?= <patrik@dsl.sk>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for LVM
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 30 Jul 2009 16:48:01 -0000

Hello Bean,

great, it is working now.

However, "grub-probe -t abstraction" separates different modules with
newline character, so grub-mkconfig generates incorrect grub.cfg.

Patrik Horn=EDk


On Tue, Jul 28, 2009 at 17:15, Bean<bean123ch@gmail.com> wrote:
> Hi,
>
> BTW, I found a regression on r2421 that cause raid5rec to fail:
>
> http://svn.savannah.gnu.org/viewvc/trunk/grub2/disk/raid6_recover.c?root=
=3Dgrub&r1=3D2197&r2=3D2421
>
> buf and buf2 are two different variable.
>
> This new patch include the revert raid5_recover.c to r1828.
>
> On Tue, Jul 28, 2009 at 9:57 PM, Bean<bean123ch@gmail.com> wrote:
>> Hi,
>>
>> Oh, I've found the problem. The abstraction is ok, but now partmap is
>> wrong. The original code assumes at most one level of abstraction when
>> detecting partmap, and it doesn't work on two level abstraction like
>> LVM on RAID. If you add module minicmd, you can use lsmod and see pc
>> module is missing.
>>
>> I also make some improvement to the patch. Now it also detect the raid
>> level, and add raid5rec or raid6rec accordingly.
>>
>> --
>> Bean
>>
>
>
>
> --
> Bean
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



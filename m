Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ja3ce-0001DC-6h
	for mharc-grub-devel@gnu.org; Fri, 14 Mar 2008 02:42:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ja3cc-0001Bn-LQ
	for grub-devel@gnu.org; Fri, 14 Mar 2008 02:42:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ja3cb-0001Aq-2W
	for grub-devel@gnu.org; Fri, 14 Mar 2008 02:42:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ja3ca-0001Aj-QF
	for grub-devel@gnu.org; Fri, 14 Mar 2008 02:42:28 -0400
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <mgerards@xs4all.nl>) id 1Ja3ca-0000bl-6s
	for grub-devel@gnu.org; Fri, 14 Mar 2008 02:42:28 -0400
Received: from smtp-vbr10.xs4all.nl ([194.109.24.30])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1Ja3cW-00015m-7v
	for grub-devel@gnu.org; Fri, 14 Mar 2008 02:42:24 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr10.xs4all.nl (8.13.8/8.13.8) with ESMTP id m2E6gKac037217
	for <grub-devel@gnu.org>; Fri, 14 Mar 2008 07:42:20 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980802171107y7fdf8cf1xb6d93c46dea10c1e@mail.gmail.com>
	<200802202237.23419.okuji@enbug.org>
	<ca0f59980802201912r50a60a3ct3ef847b6d74c7c1b@mail.gmail.com>
	<200802212216.56602.okuji@enbug.org>
	<ca0f59980803050924v779f67a2x86c7564653423e46@mail.gmail.com>
	<ca0f59980803132311r36b3ac48h15cfebfcaed684fd@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Fri, 14 Mar 2008 07:45:48 +0100
In-Reply-To: <ca0f59980803132311r36b3ac48h15cfebfcaed684fd@mail.gmail.com>
	(bean123ch@gmail.com's message of "Fri, 14 Mar 2008 14:11:48 +0800")
Message-ID: <871w6du7kz.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by mx20.gnu.org: FreeBSD 4.6-4.9
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Journal support for ext2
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
X-List-Received-Date: Fri, 14 Mar 2008 06:42:30 -0000

Bean <bean123ch@gmail.com> writes:

> On Thu, Mar 6, 2008 at 1:24 AM, Bean <bean123ch@gmail.com> wrote:
>> Hi,
>>
>>  I have converted all block type in fshelp to grub_disk_addr_t, the
>>  file system driver should be 64-bit enabled by now.
>
> Any comment ? i would like to check it in if there is no objection.

Sorry, at the moment I am swamped with work :-/.  Hopefully I will
have the time to review all patches during the weekend.

--
Marco




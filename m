Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KT1h9-00025I-0g
	for mharc-grub-devel@gnu.org; Tue, 12 Aug 2008 17:46:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KT1h6-00022s-MA
	for grub-devel@gnu.org; Tue, 12 Aug 2008 17:46:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KT1h2-000200-Qv
	for grub-devel@gnu.org; Tue, 12 Aug 2008 17:46:19 -0400
Received: from [199.232.76.173] (port=38276 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KT1h2-0001zt-JN
	for grub-devel@gnu.org; Tue, 12 Aug 2008 17:46:16 -0400
Received: from smtp-vbr10.xs4all.nl ([194.109.24.30]:4441)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KT1h1-0003Ei-Dz
	for grub-devel@gnu.org; Tue, 12 Aug 2008 17:46:16 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr10.xs4all.nl (8.13.8/8.13.8) with ESMTP id m7CLkBkU044121
	for <grub-devel@gnu.org>; Tue, 12 Aug 2008 23:46:12 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980808060402g475bc8feha5c13c1d5a8d73bb@mail.gmail.com>
	<87zlnkd9w8.fsf@xs4all.nl>
	<ca0f59980808110406qf4c2d5fg1ab57da272c3481b@mail.gmail.com>
	<87zlnj6z28.fsf@xs4all.nl>
	<ca0f59980808121013w63eb6673i787bce508e498b0a@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 12 Aug 2008 23:49:44 +0200
In-Reply-To: <ca0f59980808121013w63eb6673i787bce508e498b0a@mail.gmail.com>
	(bean123ch@gmail.com's message of "Wed, 13 Aug 2008 01:13:59 +0800")
Message-ID: <877ialdhtz.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] New command checktime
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
X-List-Received-Date: Tue, 12 Aug 2008 21:46:21 -0000

Bean <bean123ch@gmail.com> writes:

> On Tue, Aug 12, 2008 at 5:07 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
>>
>>>       * commands/date.c: New file.
>>>
>>>       * commands/datetime.c: Likewise.
>>
>> This is not a command.  But I do not really know a good place for this
>> module...
>
> How about the /hook directory ?

Perhaps?  Do you have suggestions what we can place there, besides
this?

Otherwise the patch looks fine to me :-)

--
Marco




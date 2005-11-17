Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EcpTL-0004ze-N8
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2005 14:31:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EcpTK-0004zO-E4
	for grub-devel@gnu.org; Thu, 17 Nov 2005 14:31:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EcpTI-0004yr-NI
	for grub-devel@gnu.org; Thu, 17 Nov 2005 14:31:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EcpTI-0004ym-Hr
	for grub-devel@gnu.org; Thu, 17 Nov 2005 14:31:00 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EcpTI-0000zq-Gd
	for grub-devel@gnu.org; Thu, 17 Nov 2005 14:31:00 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id E444784A5
	for <grub-devel@gnu.org>; Thu, 17 Nov 2005 20:30:58 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 21617-01 for <grub-devel@gnu.org>;
	Thu, 17 Nov 2005 20:30:58 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id EBCB68317
	for <grub-devel@gnu.org>; Thu, 17 Nov 2005 20:30:55 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id B111CC046
	for <grub-devel@gnu.org>; Thu, 17 Nov 2005 20:30:55 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200511132106.37668.T.E.Baldwin99@members.leeds.ac.uk>
	<200511152213.47689.T.E.Baldwin99@members.leeds.ac.uk>
	<87y83pxf28.fsf@student.han.nl>
	<200511171925.42940.T.E.Baldwin99@members.leeds.ac.uk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 17 Nov 2005 20:30:57 +0100
In-Reply-To: <200511171925.42940.T.E.Baldwin99@members.leeds.ac.uk> (Timothy
	Baldwin's message of "Thu, 17 Nov 2005 19:25:34 +0000")
Message-ID: <87psozxea6.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Support for including *.mk files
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
X-List-Received-Date: Thu, 17 Nov 2005 19:31:02 -0000

Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:

> On Wednesday 16 Nov 2005 06:49, Marco Gerards wrote:
>> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
>> > On Sunday 13 Nov 2005 21:16, Marco Gerards wrote:
>> >> It would be nice if you can
>> >> send in the patch that actually splits up the rmk files so I can see
>> >> why you made some changes in this patch.
>> >
>> > Here it is, and I have included the previous patch, as the tabs got
>> > changed to spaces.
>>
>> Nice!  Can you include the changelog entry for the second patch?
>
> Here it is, with revised patch as I split out to much.

Thanks a lot!  I will wait for Okuji's comment because this is quite a
big change and he wrote the build system.

--
Marco




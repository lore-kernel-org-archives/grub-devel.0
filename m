Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2Krb-00065M-AW
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2005 23:33:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2Kr7-0005sp-25
	for grub-devel@gnu.org; Mon, 08 Aug 2005 23:32:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2Kqw-0005mi-F9
	for grub-devel@gnu.org; Mon, 08 Aug 2005 23:32:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2Kqw-0005lo-Br
	for grub-devel@gnu.org; Mon, 08 Aug 2005 23:32:34 -0400
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E2Kym-00089N-IZ
	for grub-devel@gnu.org; Mon, 08 Aug 2005 23:40:40 -0400
Received: from [63.246.184.80] (helo=[192.168.0.103])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1E2Kkx-0002wN-3X
	for grub-devel@gnu.org; Mon, 08 Aug 2005 23:26:23 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <87psstlgef.fsf@student.han.nl>
References: <42C85357.20500@yahoo.fr> <200507050105.54961.okuji@enbug.org>
	<87y88ltv78.fsf@student.han.nl>
	<200507051756.44065.okuji@enbug.org>
	<873bqtte1u.fsf@student.han.nl> <42D422A4.9030801@yahoo.fr>
	<42D4D367.3030402@yahoo.fr> <87slyi8xr7.fsf@student.han.nl>
	<42D587CC.7000908@yahoo.fr> <87zmrxlwbt.fsf@student.han.nl>
	<87psstlgef.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <363882cee557dc40d8ae3ef286ea76ee@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 8 Aug 2005 22:26:28 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79db2281977f524fde58cb14023069dcae350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [PATCHv2] FIXME: These should be dynamically obtained from a
	terminal.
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
X-List-Received-Date: Tue, 09 Aug 2005 03:32:50 -0000

On Aug 4, 2005, at 1:13 PM, Marco Gerards wrote:

> Marco Gerards <metgerards@student.han.nl> writes:
>
>> Vincent Pelletier <subdino2004@yahoo.fr> writes:
>>
>> Hi Vincent,
>>
>> Finally I had the time and energy to both proofread and test your
>> patch.  It did work for me after making some changes.
>
> I have committed your patch with some changes and some extra code so
> the pager can use the screen height.

This patch introduced some build warnings which I've just taken care of.

-Hollis




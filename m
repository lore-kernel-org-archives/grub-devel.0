Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CrFXO-0003Fa-DO
	for mharc-grub-devel@gnu.org; Wed, 19 Jan 2005 08:06:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CrFXH-0003D4-UZ
	for grub-devel@gnu.org; Wed, 19 Jan 2005 08:06:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CrFXF-0003CK-SN
	for grub-devel@gnu.org; Wed, 19 Jan 2005 08:06:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CrFVC-0002WV-4p
	for grub-devel@gnu.org; Wed, 19 Jan 2005 08:04:02 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CrFEI-0006MM-J0
	for grub-devel@gnu.org; Wed, 19 Jan 2005 07:46:34 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 7B79592A6
	for <grub-devel@gnu.org>; Wed, 19 Jan 2005 13:40:22 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 31218-03 for <grub-devel@gnu.org>;
	Wed, 19 Jan 2005 13:40:20 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id E867D917B
	for <grub-devel@gnu.org>; Wed, 19 Jan 2005 13:40:19 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id A7B5CC045
	for <grub-devel@gnu.org>; Wed, 19 Jan 2005 13:40:19 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1D080FCA-64FE-11D9-B21C-000A95A0560C@penguinppc.org>
	<98B29D3E-6960-11D9-A482-000A95A0560C@penguinppc.org>
	<200501181636.09127.okuji@enbug.org>
	<B018C3A0-69BD-11D9-8405-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 19 Jan 2005 12:40:04 +0000
In-Reply-To: <B018C3A0-69BD-11D9-8405-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 18 Jan 2005 19:59:00 -0600")
Message-ID: <87sm4xwq1n.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: device syntax again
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
X-List-Received-Date: Wed, 19 Jan 2005 13:06:13 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Jan 18, 2005, at 9:36 AM, Yoshinori K. Okuji wrote:
>
>> On Tuesday 18 January 2005 15:52, Hollis Blanchard wrote:
>>> For now let's not talk about where aliases are created. What about my
>>> original question: grub has just booted, and when it asks what device
>>> it was booted from (the /chosen/bootpath property) it gets this:
>>> 	/pci@1f,0/pci@1,1/ide@3/disk@0,0
>>> (that is the real "disk" device on Vincent's UltraSparc). The next
>>> thing we want to do is load a config file from the same device. What
>>> value should we put into "prefix"?
>>
>> This has already been discussed. Marco suggested to have a "boot drive"
>> for this.
>
> He mentioned that to me on IRC today, but I had not heard the idea
> before. I believe that will work fine.

Huh?  I even explained it to you.  But I guess I misunderstood the
question you asked me, sorry about that.

The boot drive Okuji mentioned is the alias that is always created for
the device booted from.  This should be implemented on the PC as well
because it will solve some problems.

So (boot) will in all cases point to the string in /chosen/bootpath.
After we have this we can set the prefix.  If it is possible to
determine the partition number from bootpath it should be set in
prefix as well.

If (boot) is not the right drive for prefix we should considering
storing prefix in the ELF, this is how it is done on the PC as well.
This might be required when the modules are not stored on the drive
the ELF was loaded from.

Thanks,
Marco




Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1dts-0004Ix-Bj
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 06:31:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1dtp-0004Hj-Su
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:31:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1dtk-0004FF-VF
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:31:05 -0400
Received: from [199.232.76.173] (port=51548 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1dtk-0004F4-Jd
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:31:00 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:61767)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1N1dtk-0007ED-0E
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:31:00 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n9OAUvlh065024
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 12:30:58 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id E239C20102
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 12:30:57 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 29346-07 for <grub-devel@gnu.org>;
	Sat, 24 Oct 2009 12:30:53 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 75C2A20101
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 12:30:53 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 117141C0657
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 12:30:52 +0200 (CEST)
Message-ID: <4AE2D75D.8030306@zbh.uni-hamburg.de>
Date: Sat, 24 Oct 2009 12:30:53 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20091021)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<ca0f59980910040749y1a71473ev4c7537c82924fba5@mail.gmail.com>	<4AC8DB16.70100@zbh.uni-hamburg.de>	<ca0f59980910041310h4d9fbd5dveb9ccbf7881dc116@mail.gmail.com>	<a5d587fb0910091044n368e240sf32f06cc06862e1f@mail.gmail.com>	<4ACF7891.40702@zbh.uni-hamburg.de>	<a5d587fb0910091354l2e249158l6a2db6f64daee215@mail.gmail.com>	<4ADCC668.4090006@zbh.uni-hamburg.de>	<ca0f59980910192031w768038ua911b141271ff559@mail.gmail.com>	<4AE2D260.3020300@zbh.uni-hamburg.de>
	<ca0f59980910240317l6a68b826k2011dd494199c2c8@mail.gmail.com>
In-Reply-To: <ca0f59980910240317l6a68b826k2011dd494199c2c8@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: AIX 4.3.2 and earlier
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sat, 24 Oct 2009 10:31:06 -0000

Bean wrote:
> On Sat, Oct 24, 2009 at 6:09 PM, Stefan Bienert
> <bienert@zbh.uni-hamburg.de> wrote:
>> Hi again,
>>
>>> Hi,
>>>
>>> I have compiled a binary version and uploaded at ubuntu forum:
>>>
>>> http://ubuntuforums.org/showthread.php?t=1248647
>> So, I've tried that binary: Now the menu, while it is still text based,
>> takes the whole screen, which is an improvement.
> 
> Hi,
> 
> Is graphic mode working ok in grub ?

Sorry for this probably dull question: How do I know?

>> But I still have no output while booting. As far as I understand, this
>> would be the kernel side of the whole process. Hence, could it be that I
>> did not configure it in the right way?
> 
> What's the command line option to boot kernel ?

linux /boot/kernel-2.6.27-gentoo-r8-n root=/dev/sda4 video=efifb noefi
acpi=force

> In theory, if graphic
> mode is working in grub, it should be ok in linux.

Oh, I saw on some web page, that I need soemthing like 'EFI based
framebuffer support' in the kernel.

greetings,

Stefan



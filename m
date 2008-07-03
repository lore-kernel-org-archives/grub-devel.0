Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KETlk-0003M1-9M
	for mharc-grub-devel@gnu.org; Thu, 03 Jul 2008 14:43:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KETlh-0003KZ-DR
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:42:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KETlf-0003J1-KU
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:42:56 -0400
Received: from [199.232.76.173] (port=55668 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KETlf-0003In-C5
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:42:55 -0400
Received: from rv-out-0708.google.com ([209.85.198.240]:53478)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KETle-00076L-Cc
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:42:54 -0400
Received: by rv-out-0708.google.com with SMTP id k29so1071738rvb.6
	for <grub-devel@gnu.org>; Thu, 03 Jul 2008 11:42:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=bvK0EVQ2I8/k9hL3ZWjKm436bElEukJj4dmvAIT0lFw=;
	b=JCSw5jwVRgv4Pzh3vhj7vDbcdcuaRLuS2KwxrYuci+aZtVj4tMr+/9hn/n4cvh0ppn
	jFYBo1oUD2vEtYEoNWvFVbSBBEDDjIqKaKKVeEmbJO6enV+4SiBCMVmePbej+tdTlnRJ
	Cyc1ALJkXKbO6TK0ADD2FizkljwsjYax+M7C8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=GaIV3vMDHriDKa8T2I+dp53tw55dII6/XCcdLVZ46QRNZvQZZ2yBUZe2DhsKJBZV2t
	/Ksyx4krxMhetUgOvaTF5vaT0c7LxIsnyPxsLeX3e1/wL3D64JN5OksxNGCbw1N7QIWU
	Jm9X1uc4wTUF79bHKblspIlYXCvoszO3b6D6A=
Received: by 10.141.18.14 with SMTP id v14mr59900rvi.236.1215110570365;
	Thu, 03 Jul 2008 11:42:50 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Thu, 3 Jul 2008 11:42:50 -0700 (PDT)
Message-ID: <ca0f59980807031142y78218dd6l2cfb14859dabfdb3@mail.gmail.com>
Date: Fri, 4 Jul 2008 02:42:50 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87d4lu6cc8.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<ca0f59980806300306i636b51ffk9906b37a510832f2@mail.gmail.com>
	<87d4lu6cc8.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Loading windows in macbook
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
X-List-Received-Date: Thu, 03 Jul 2008 18:42:59 -0000

On Fri, Jul 4, 2008 at 2:40 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Hi,
>
> Bean <bean123ch@gmail.com> writes:
>
>> Oh, actually a20 of macbook can be disabled with fast a20 port 92.
>> However, the current a20 code do the keyboard controller test before
>> trying port 92, which cause it to hang. To fix it, I only need to
>> adjust the order of tests.
>
> What is the order you propose?  I wouldn't mind such a fix since the
> Intel Mac is quite popular, although changing this might break GRUB on
> other systems...

Hi,

Currently, the order is

bios
keyboard controller
fast a20 port

The second test would hang macbook, so I suggest
bios
fast a20 port
keyboard controller

I don't know if it will break other system. The fast a20 port code is
simple enough, it reads from port 92, modify and write it back, system
that don't support it shouldn't be affected, unless they use port 92
for other purpose.

-- 
Bean



Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LvzCs-0003O5-Ln
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 15:31:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvzCr-0003O0-Il
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:31:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvzCq-0003Nn-Od
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:31:04 -0400
Received: from [199.232.76.173] (port=56575 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvzCq-0003Nk-H8
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:31:04 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:53694)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LvzCp-0007pa-NV
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:31:04 -0400
Received: by fg-out-1718.google.com with SMTP id e12so306203fga.7
	for <grub-devel@gnu.org>; Mon, 20 Apr 2009 12:31:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=TFC0+qFNEvt3OoEc+qxWNzlo+uavgT1LChqxg0BPuWg=;
	b=rwVCf4yDGlAY5tlJQfE8CBWuBOt7ohPliTxpwd6K+teiPnFMWR6S+/a3YUA5XV+GoP
	roEycq9bnfYPfvsM+ehWsioHR/6giKCDhfOfMhyDPw9pJjQ4QQic5u9JyKvCL3eFwGQR
	4qb3yxeSHcXlPwyBHU4VkiYrgTuJjbs51avoo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=egKUt+AFz+RwRbrpo/fxAHp+CdMHEWTQKCQZF5VhM85fh0bWQVL1pazn9R0SpcgSqc
	N14KeaL+ZYuxmLvYEJSKlUnTM6mwZ4r8c+Rgz8e7rQur6oXqRUA89kv2d+n+oGIVwQ6p
	JWnhKVM2mUL1lj1oZT3C/5hZuel7/XB6RO9Rg=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.59.18 with SMTP id h18mr3351821fga.44.1240255862681; Mon, 
	20 Apr 2009 12:31:02 -0700 (PDT)
In-Reply-To: <acc911d90904201230q5eb79052lf7d559dcc9206e39@mail.gmail.com>
References: <7abf96460904200533x61c4f8c3le1473ce0b5048584@mail.gmail.com>
	<d7ead6de0904200952h538a6ff9le68eec386578083d@mail.gmail.com>
	<acc911d90904201214x6c3a7b89hd1f214e2efc474c1@mail.gmail.com>
	<d7ead6de0904201227u46b0e8b0yc27837c6bc4432c7@mail.gmail.com>
	<acc911d90904201230q5eb79052lf7d559dcc9206e39@mail.gmail.com>
Date: Mon, 20 Apr 2009 21:31:02 +0200
X-Google-Sender-Auth: da57b746500f0d0f
Message-ID: <acc911d90904201231y104db4b1ubed4d76eae9359b2@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Booting to .iso? - Possible with GRUB4DOS - Please add this 
	support to GRUB2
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
X-List-Received-Date: Mon, 20 Apr 2009 19:31:05 -0000

also kernel will fail if it can't access/write to loopback (hfs+ comes
to mind, or kernel which does not support ntfs)

On Mon, Apr 20, 2009 at 9:30 PM, step21 <flo@terrorpop.de> wrote:
> I didn't mean you need an additional grub command ... but w/e
>
> On Mon, Apr 20, 2009 at 9:27 PM, Vladimir Serbinenko <phcoder@gmail.com> wrote:
>>
>>
>> On Mon, Apr 20, 2009 at 9:14 PM, step21 <flo@terrorpop.de> wrote:
>>>
>>> Or maybe this makes it more clear: With wubi (which uses grub4dos) for
>>> example this only works, because the ubuntu installer and lateron the
>>> installed system provide additional software that enables the system
>>> to do so. (lupin/caspar)
>>
>> on this system you don't need any additional command. Just load kernel from
>> loopback
>>>
>>> This only works if specifically supported by
>>> some iso, it will not work to boot isos in general.
>>>
>>> On Mon, Apr 20, 2009 at 6:52 PM, Vladimir Serbinenko <phcoder@gmail.com>
>>> wrote:
>>> > Usefulness of this is limited to situation where payload uses bios calls
>>> > which are quite few (dos and dos based tools, some booters). You can't
>>> > boot
>>> > a modern OS this way: it will fail the millisecond OS switches to its
>>> > own
>>> > drivers. Additionally to do such thing you need to leave kernel in
>>> > memory.
>>> > Leaving kernel in memory can be useful in some situations but needs
>>> > memory
>>> > restructuring. Follow parallel thread on moving kernel to high memory
>>> >
>>> > On Mon, Apr 20, 2009 at 2:33 PM, Chip Panarchy <forumanarchy@gmail.com>
>>> > wrote:
>>> >>
>>> >> Hello
>>> >>
>>> >> Please add support for booting to a .iso into GRUB2.
>>> >>
>>> >> More info: http://www.boot-land.net/forums/index.php?showtopic=5041
>>> >>
>>> >> Thanks in advance,
>>> >>
>>> >> Panarchy
>>> >>
>>> >>
>>> >> _______________________________________________
>>> >> Grub-devel mailing list
>>> >> Grub-devel@gnu.org
>>> >> http://lists.gnu.org/mailman/listinfo/grub-devel
>>> >
>>> >
>>> > _______________________________________________
>>> > Grub-devel mailing list
>>> > Grub-devel@gnu.org
>>> > http://lists.gnu.org/mailman/listinfo/grub-devel
>>> >
>>> >
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>



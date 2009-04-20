Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LvzBu-0002sv-51
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 15:30:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvzBr-0002rp-Cm
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:30:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvzBq-0002rK-Gt
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:30:02 -0400
Received: from [199.232.76.173] (port=56536 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvzBq-0002rH-Af
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:30:02 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:53551)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LvzBp-0007bl-QP
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:30:02 -0400
Received: by fg-out-1718.google.com with SMTP id e12so306064fga.7
	for <grub-devel@gnu.org>; Mon, 20 Apr 2009 12:30:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=TnURfUHWkXdgyUMMhRyelmam/02BdilQvLc1k0Sxb/0=;
	b=pGGmof+8EqlI0NZw9N/REbMNGgZPy7Mw7z2wztkJp0IdgWtqpbojaOK8YOYqah5LG9
	mcxVW3IXXSCT/tyoejeNmzLMnSQPfGIyNJwTz5pzOMBZyLOR/chbemPHWsriwHG/8Xiz
	pBywUW0Jgtv0kSqieVkutFye4oBOGZ/KTvGZc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=RJ8trOFzJ82P/dNrHZ224Ljd+dw4SV46cchuPvip2x0j4P/RFuj/O1SUV4W10cWCvc
	xS/NsiSXnDStrnen94sGS8ieuyWiNUYkSvbc9e8hpnQiKMt8/opu5G+9D8CbphBHItJP
	9Kqe4frqp0zIsSeMdX3IQSqkCFGekp8yskj/E=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.82.6 with SMTP id f6mr4122277fgb.79.1240255800549; Mon, 20 
	Apr 2009 12:30:00 -0700 (PDT)
In-Reply-To: <d7ead6de0904201227u46b0e8b0yc27837c6bc4432c7@mail.gmail.com>
References: <7abf96460904200533x61c4f8c3le1473ce0b5048584@mail.gmail.com>
	<d7ead6de0904200952h538a6ff9le68eec386578083d@mail.gmail.com>
	<acc911d90904201214x6c3a7b89hd1f214e2efc474c1@mail.gmail.com>
	<d7ead6de0904201227u46b0e8b0yc27837c6bc4432c7@mail.gmail.com>
Date: Mon, 20 Apr 2009 21:30:00 +0200
X-Google-Sender-Auth: 798c8e0e4bcf2101
Message-ID: <acc911d90904201230q5eb79052lf7d559dcc9206e39@mail.gmail.com>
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
X-List-Received-Date: Mon, 20 Apr 2009 19:30:03 -0000

I didn't mean you need an additional grub command ... but w/e

On Mon, Apr 20, 2009 at 9:27 PM, Vladimir Serbinenko <phcoder@gmail.com> wrote:
>
>
> On Mon, Apr 20, 2009 at 9:14 PM, step21 <flo@terrorpop.de> wrote:
>>
>> Or maybe this makes it more clear: With wubi (which uses grub4dos) for
>> example this only works, because the ubuntu installer and lateron the
>> installed system provide additional software that enables the system
>> to do so. (lupin/caspar)
>
> on this system you don't need any additional command. Just load kernel from
> loopback
>>
>> This only works if specifically supported by
>> some iso, it will not work to boot isos in general.
>>
>> On Mon, Apr 20, 2009 at 6:52 PM, Vladimir Serbinenko <phcoder@gmail.com>
>> wrote:
>> > Usefulness of this is limited to situation where payload uses bios calls
>> > which are quite few (dos and dos based tools, some booters). You can't
>> > boot
>> > a modern OS this way: it will fail the millisecond OS switches to its
>> > own
>> > drivers. Additionally to do such thing you need to leave kernel in
>> > memory.
>> > Leaving kernel in memory can be useful in some situations but needs
>> > memory
>> > restructuring. Follow parallel thread on moving kernel to high memory
>> >
>> > On Mon, Apr 20, 2009 at 2:33 PM, Chip Panarchy <forumanarchy@gmail.com>
>> > wrote:
>> >>
>> >> Hello
>> >>
>> >> Please add support for booting to a .iso into GRUB2.
>> >>
>> >> More info: http://www.boot-land.net/forums/index.php?showtopic=5041
>> >>
>> >> Thanks in advance,
>> >>
>> >> Panarchy
>> >>
>> >>
>> >> _______________________________________________
>> >> Grub-devel mailing list
>> >> Grub-devel@gnu.org
>> >> http://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > http://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>> >
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



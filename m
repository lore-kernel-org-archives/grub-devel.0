Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LvyxP-0005qy-Ho
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 15:15:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvyxN-0005qt-VN
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:15:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvyxJ-0005qT-GT
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:15:05 -0400
Received: from [199.232.76.173] (port=40706 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvyxJ-0005qQ-80
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:15:01 -0400
Received: from mail-fx0-f166.google.com ([209.85.220.166]:53435)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LvyxI-0004xr-CC
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:15:00 -0400
Received: by fxm10 with SMTP id 10so2287425fxm.42
	for <grub-devel@gnu.org>; Mon, 20 Apr 2009 12:14:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=3m+0C2FULMZ6SHO7+4GiWNKZclRo7eILrYp9ba66/aA=;
	b=gIeYQ+2a/Ac0Pcz25rLiV/yTDWMPixeygwmuVBlgGDSBzaN9iFOATMdGmz9ni3RkO/
	TTqohAM6k96nU5tgPMpl/IvDAWspibZpsdBfnv5tm3bsYeeHbR62+IO0ZN3dQbgEf8EA
	QqisKrpbceXuLQ+mG5P5/Az5lNXRxSZsNQggo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=o34xclZ9tB70FpX/GqjQRWNCEM+8CsFaaWry/vnPQe0OJFP9Zksapp4ZM16oMeGHR7
	mAVfl5HrP3cw+kQAj1QUzVkAz769oat11v4Qo96TosMdMGmySCPjmFUsfBN2KFaEkrF5
	jwaATRH+mxDOtYIkFIRfbeSLJCVoQouQU8cFo=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.90.2 with SMTP id n2mr4152940fgb.61.1240254898289; Mon, 20 
	Apr 2009 12:14:58 -0700 (PDT)
In-Reply-To: <d7ead6de0904200952h538a6ff9le68eec386578083d@mail.gmail.com>
References: <7abf96460904200533x61c4f8c3le1473ce0b5048584@mail.gmail.com>
	<d7ead6de0904200952h538a6ff9le68eec386578083d@mail.gmail.com>
Date: Mon, 20 Apr 2009 21:14:58 +0200
X-Google-Sender-Auth: 02db96d53964d35f
Message-ID: <acc911d90904201214x6c3a7b89hd1f214e2efc474c1@mail.gmail.com>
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
X-List-Received-Date: Mon, 20 Apr 2009 19:15:06 -0000

Or maybe this makes it more clear: With wubi (which uses grub4dos) for
example this only works, because the ubuntu installer and lateron the
installed system provide additional software that enables the system
to do so. (lupin/caspar) This only works if specifically supported by
some iso, it will not work to boot isos in general.

On Mon, Apr 20, 2009 at 6:52 PM, Vladimir Serbinenko <phcoder@gmail.com> wrote:
> Usefulness of this is limited to situation where payload uses bios calls
> which are quite few (dos and dos based tools, some booters). You can't boot
> a modern OS this way: it will fail the millisecond OS switches to its own
> drivers. Additionally to do such thing you need to leave kernel in memory.
> Leaving kernel in memory can be useful in some situations but needs memory
> restructuring. Follow parallel thread on moving kernel to high memory
>
> On Mon, Apr 20, 2009 at 2:33 PM, Chip Panarchy <forumanarchy@gmail.com>
> wrote:
>>
>> Hello
>>
>> Please add support for booting to a .iso into GRUB2.
>>
>> More info: http://www.boot-land.net/forums/index.php?showtopic=5041
>>
>> Thanks in advance,
>>
>> Panarchy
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



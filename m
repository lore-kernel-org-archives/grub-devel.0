Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M3z2a-0001vf-8V
	for mharc-grub-devel@gnu.org; Tue, 12 May 2009 16:57:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M3z2Y-0001v5-BE
	for grub-devel@gnu.org; Tue, 12 May 2009 16:57:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M3z2W-0001u9-Sb
	for grub-devel@gnu.org; Tue, 12 May 2009 16:57:29 -0400
Received: from [199.232.76.173] (port=48458 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M3z2W-0001u2-JL
	for grub-devel@gnu.org; Tue, 12 May 2009 16:57:28 -0400
Received: from fg-out-1718.google.com ([72.14.220.159]:28197)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1M3z2W-0005ef-06
	for grub-devel@gnu.org; Tue, 12 May 2009 16:57:28 -0400
Received: by fg-out-1718.google.com with SMTP id e12so75980fga.7
	for <grub-devel@gnu.org>; Tue, 12 May 2009 13:57:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=PFuX8k9CRLz5joQtDLYOOScX1LGOHIAuq1Uzj/Vte0I=;
	b=hG57EPVva53lR9R/J3cx9nCH4Bzo7Bs+GQJ6OMfVEHmp87NuRyzrwDatnGRU2eUhXO
	vTtChDSkGU+lHmV20EPItOzV44X1uDituP4Sy5l/VAdZK5hgAlS301Vj6kWxXqn62nC4
	ZbOKBUJri/Ey1aStYVLmWB86vd8m4SYfvjVFA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=JMJOSZtLtapUPg3pSqXUoEaUY9BUMhmXy/gnXQJTfjoH/z+VhztfOzPLlTHn+bWDMu
	zOcjvasqbE/0TL4jv18iJ4XBY2ZJgvOm1imfsPudMQadi/GoJjItDd88XKHBSQsYOlc3
	RPSEtHovcUkNF20ItcT0BfnuR2I4I1A4DEWd4=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.60.15 with SMTP id i15mr372599fga.5.1242161846180; Tue, 12 
	May 2009 13:57:26 -0700 (PDT)
In-Reply-To: <ca0f59980905120727m3d03690ci635aa11cbb9a7c6@mail.gmail.com>
References: <d7ead6de0905100946q561ce8bcgab880b6efcd22d0a@mail.gmail.com>
	<48f46e890905110348u23ca548bh68b068cb4cc9008@mail.gmail.com>
	<d7ead6de0905110930o26f8aa8cu489e5f4f0923e32c@mail.gmail.com>
	<d7ead6de0905110945rf897e8exa7869954ab28dec6@mail.gmail.com>
	<acc911d90905111104m3d976968h16d8e71d30e2e472@mail.gmail.com>
	<d7ead6de0905111854u1583f0daua7ced6083094261f@mail.gmail.com>
	<48f46e890905112023l7411a75s8d3a411d368d430e@mail.gmail.com>
	<48f46e890905112218yf926cbexa2b4b89ef9d44fc1@mail.gmail.com>
	<acc911d90905120448x1ff67deft94e0c0101c77c27a@mail.gmail.com>
	<ca0f59980905120727m3d03690ci635aa11cbb9a7c6@mail.gmail.com>
Date: Tue, 12 May 2009 22:57:26 +0200
X-Google-Sender-Auth: f54ff355f986adad
Message-ID: <acc911d90905121357i570f78d3kd5ecb7b5f1514bbf@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Make grub2 compile with Apple's gcc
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
X-List-Received-Date: Tue, 12 May 2009 20:57:30 -0000

I didn't include sh.mod speifically in my past builds, but even with
it specifically added somehow I only get rescue mode. My other
grub.efi is in the same directory and still works perfectly. command
used if you want to check it: "./grub-mkimage -d . -o grapple.efi
configfile kernel normal xnu linux ntfs hfs hfsplus ext2 terminfo
minicmd sleep search reboot pc pci gpt gptsync ls lspci loadenv
hexdump fixvideo fat apple crc echo sh"


On Tue, May 12, 2009 at 4:27 PM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> Have you tried sh.mod and normal.mod ?
>
> On Tue, May 12, 2009 at 7:48 PM, step21 <flo@terrorpop.de> wrote:
>> it gets started now, but then goes to rescue mode. Possibly I just
>> forgot to pass some module to grub-mkimage, but don't know which,
>> cause in addition to configfile I also tried with almost all modules,
>> but still only rescue mode. any ideas?
>>
>> On Tue, May 12, 2009 at 7:18 AM, Peter Cros <pxwpxw8@gmail.com> wrote:
>>> Also good for cross compile=A0 --target=3Di386, running grub32.efi on
>>> MacBook2,1.
>>>
>>> On Tue, May 12, 2009 at 1:23 PM, Peter Cros <pxwpxw8@gmail.com> wrote:
>>>>
>>>> All good now, with the addition of grub-mkimage.c prefix workaround an=
d
>>>> apple2.diff. (grub2 rev2202)
>>>> (x86_64 grub.efi booting ubuntu904 2.6.28-amd64 on MBP4,1).
>>>>
>>>>
>>> --
>>> Cros (pxw)
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



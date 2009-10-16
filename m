Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MyqTb-0006dW-Ga
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 13:20:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MyqTZ-0006as-9P
	for grub-devel@gnu.org; Fri, 16 Oct 2009 13:20:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MyqTU-0006Wl-R4
	for grub-devel@gnu.org; Fri, 16 Oct 2009 13:20:24 -0400
Received: from [199.232.76.173] (port=39306 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MyqTU-0006We-OO
	for grub-devel@gnu.org; Fri, 16 Oct 2009 13:20:20 -0400
Received: from mail-px0-f191.google.com ([209.85.216.191]:56242)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MyqTU-0001R4-B3
	for grub-devel@gnu.org; Fri, 16 Oct 2009 13:20:20 -0400
Received: by pxi29 with SMTP id 29so1784665pxi.14
	for <grub-devel@gnu.org>; Fri, 16 Oct 2009 10:20:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Tqrp4PIoXyjRD33OubR49hd9JymBjy08cLbhqYNONd4=;
	b=FC+BMM4bMzYfAL01Z/MvQVp/jTrhKCBurbLq83dkW0NU/A2m92rwxKfQUs2giyslWX
	9/0x+wIvvPjsbqwY7coTaRXLfmHPGrkTSscduacsGg3X5K63XxWTIkNPaHP3UHrxrcWz
	3ukIl3CTWXoriF+SdMjpBQBgwoL4+KU96rxd8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=B3+70S+kS/966e9WQLoD//Q0N1Vxql1OCcOBkbprXkut/6C1NDgagdRqxoF2mVrlXd
	I2SLrK0vt93THgzopwspMWusCweKSPR4Ic0KXNdYXphcM9cfGZ6UhW5FuAF269fusdXD
	zFzWMmjn6X8dn43OLYupJ1LLQOW0l98OzkgBY=
MIME-Version: 1.0
Received: by 10.114.162.38 with SMTP id k38mr1694588wae.138.1255713619393; 
	Fri, 16 Oct 2009 10:20:19 -0700 (PDT)
In-Reply-To: <4AD8A3B3.6030101@gmail.com>
References: <ca0f59980910160745t5a7bd7f2n2120a257cbe13402@mail.gmail.com>
	<4AD8909E.4080207@gmail.com>
	<ca0f59980910160913o32707807ia1b62d3e195adab@mail.gmail.com>
	<4AD8A3B3.6030101@gmail.com>
Date: Sat, 17 Oct 2009 01:20:19 +0800
Message-ID: <ca0f59980910161020h17c980e4i3e46f8007268adbf@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] Support PXE option and new command pxecfg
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
X-List-Received-Date: Fri, 16 Oct 2009 17:20:26 -0000

On Sat, Oct 17, 2009 at 12:47 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Bean wrote:
>> On Fri, Oct 16, 2009 at 11:26 PM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>>
>>> Hello. Could you send this as a patch?
>>>
>>
>> Hi,
>>
>> This function depends on my menu branch, it can't be applied to svn
>> head, so patch file is not very useful.
>>
>>
> Could you explain me why PXE depends on menu?

Hi,

The pxecfg command use the the same config file parser as menu.

>>> Bean wrote:
>>>
>>>> Hi,
>>>>
>>>> Extends pxe command:
>>>>
>>>> -i (--info) =A0now shows mac and dhcp options
>>>> -e (--export) =A0export a dhcp option as grub variable, for example:
>>>>
>>>> pxe -e 150
>>>>
>>>>
>>>>
>>> Why can't this be exported unconditionally on pxe system startup?
>>>
>>
>> Right, perhaps we can export PXE_IP, PXE_MAC and PXE_150 by default,
>> but this function is also useful in case we need to use other string
>> option.
>>
>>
> Is it possible just enumerate all available options and export them to
> PXE.<option name> similarly to how we treat FreeBSD environment

Most DHCP option are binary format, only string option can be exported
as variable.

>>>> Set variable PXE_150 to the value of dhcp option 150, you can then use
>>>> command like source to load it:
>>>>
>>>> source ${PXE_150}
>>>>
>>>> New command pxecfg, which allows you to run a command based on current=
 ip/mac:
>>>>
>>>> pxecfg /pxe.txt
>>>>
>>>>
>>>>
>>> What's wrong with standard if? I would prefer to extend "if" if
>>> necessary rather than having ad-hoc command for every condition (later
>>> is inexpandable)
>>>
>>
>> IIRC the test command can't compare partial string.
>>
>>
> We need an improvement to test command then. What about having
> test <string> -regexp <regexp>

I think that's a little overkill, regular expression parser can be
quite complex.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/



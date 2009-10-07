Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MvPee-0007GX-OQ
	for mharc-grub-devel@gnu.org; Wed, 07 Oct 2009 02:05:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MvPec-0007Fo-K6
	for grub-devel@gnu.org; Wed, 07 Oct 2009 02:05:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MvPeV-0007DA-Nx
	for grub-devel@gnu.org; Wed, 07 Oct 2009 02:05:36 -0400
Received: from [199.232.76.173] (port=52999 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MvPeV-0007D7-HK
	for grub-devel@gnu.org; Wed, 07 Oct 2009 02:05:31 -0400
Received: from mail-pz0-f181.google.com ([209.85.222.181]:65214)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MvPeU-0008Qr-UB
	for grub-devel@gnu.org; Wed, 07 Oct 2009 02:05:31 -0400
Received: by pzk11 with SMTP id 11so2999403pzk.14
	for <grub-devel@gnu.org>; Tue, 06 Oct 2009 23:05:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=zOpTawzEjz0fwShbnEUeta58LJzR/iLAat3OtQmQB8Y=;
	b=W+JDXvx0CY8vGF8B3Drqa6nUB9VzOfh84qN7KCJZcbzvsxLaMi7+pUi/QAVaW0YrOp
	hsagPftzjgbIIqGy11CsXkX0wp4KlYXUbuYvFoEb6IXas5m11/Wez+SJ4Vui2dOP0X+j
	AWDT6GiVS8E4CjHaer0JWEVNZIGgsZqQY/PsU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=MAYFDbZCKnSTuo2TUCCPqS/F2eZEXT99xTmTLA3C4RkiDS0Sgo7PpjhIgA6RSIiHGP
	oUUcyjR026BVtLeE2l29QhHRW+q5YGU74Gv/Wxb9oZ6AfweiRv0pp+/xmZ1TqdxBNenE
	3odjx0rsD3Z6nIZEmlhLj2glEIY+QI8cVW9pc=
MIME-Version: 1.0
Received: by 10.140.133.16 with SMTP id g16mr395113rvd.202.1254895529206; Tue, 
	06 Oct 2009 23:05:29 -0700 (PDT)
In-Reply-To: <a5d587fb0910061516p26f52c36s422622430b23080f@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910050633s291e50bct5bf5a45b1e581a3@mail.gmail.com>
	<ca0f59980910052233l5db8f7e6ic0565761d057edd@mail.gmail.com>
	<a5d587fb0910060250n3de1b641u92dbafc987fc876e@mail.gmail.com>
	<ca0f59980910060408j5546d7eay4c1472b60b80cb85@mail.gmail.com>
	<a5d587fb0910060446p3f0feac3raf84da6ce1957b33@mail.gmail.com>
	<ca0f59980910060614p51e4b9a8x6b58e22c4284cbb9@mail.gmail.com>
	<a5d587fb0910060818i42757528w73f47d3f8bacce20@mail.gmail.com>
	<ca0f59980910060935y29d585bexbb8658c3dede66f5@mail.gmail.com>
	<a5d587fb0910061516p26f52c36s422622430b23080f@mail.gmail.com>
Date: Wed, 7 Oct 2009 14:05:29 +0800
Message-ID: <ca0f59980910062305o172369f6y62850882d28d2d85@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Wed, 07 Oct 2009 06:05:39 -0000

On Wed, Oct 7, 2009 at 6:16 AM, Michal Suchanek <hramrach@centrum.cz> wrote=
:
> 2009/10/6 Bean <bean123ch@gmail.com>:
>> On Tue, Oct 6, 2009 at 11:18 PM, Michal Suchanek <hramrach@centrum.cz> w=
rote:
>
>>>
>>> I think there are these common uses for borders:
>>>
>>> - line border in graphics, box drawing char border in text
>>> =A0This is the simplest case which does not require any support media.
>>> =A0This should be well supported so that creating layout that just
>>> works is easy (think fixing grub configuration, posting on pastebin,
>>> etc)
>>
>> Yes, you can archive it with this:
>>
>> top_left =3D ",,cyan/blue,#0x250F:,,green/blue,#0x2554"
>
> This gives box drawing characters in both graphics and text. Perhaps
> this is an acceptable solution for single border but I would like this
> to be the default grub configuration when no theme is applied and
> having a distinct more precise border in graphics mode would be a
> bonus.
>
> The extend alignment does not seem to work quite well, nor does
> setting absolute size and margins (which is slightly more ugly).

Hi,

The extend attribute extends  in the orthogonal direction, for example

screen
{
  direction =3D "left_to_right"
  panel { width=3D50% id=3D"aa"  valign=3Dtop }
  panel { width=3D50% id=3D"bb" valign=3Dextend}
}

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/



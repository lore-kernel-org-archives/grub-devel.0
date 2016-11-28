Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBJEY-00079M-My
	for mharc-grub-devel@gnu.org; Mon, 28 Nov 2016 05:32:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54940)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cBJEX-00078J-7X
	for grub-devel@gnu.org; Mon, 28 Nov 2016 05:32:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cBJES-0003gJ-5s
	for grub-devel@gnu.org; Mon, 28 Nov 2016 05:32:25 -0500
Received: from mail-qt0-x22f.google.com ([2607:f8b0:400d:c0d::22f]:33303)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cBJER-0003fr-V9
	for grub-devel@gnu.org; Mon, 28 Nov 2016 05:32:20 -0500
Received: by mail-qt0-x22f.google.com with SMTP id p16so117640837qta.0
	for <grub-devel@gnu.org>; Mon, 28 Nov 2016 02:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=TMUJFjYQzVgT3Tmn6eHgeOB4iHaGBcKKzlhAoFNwHfI=;
	b=fwVdDnFkCLn1kcUeytRmME2TdcEwrsyYTh3WRN/nwnse5hUTjte2TYzhjhMvA7lGlH
	r8Wvpx6ZsceV9jRWhL4dmgcUo+xox5gmPaadqFUbXOcNLh0xzeinn5y3l1IxLflbsMFM
	IlVj6uvcszGl16F1PH98M6zVYsreK2O0Vh4OjFczyWmDiBPG6VwLrdLAIaK1d5Ct9x70
	Cwz5Jrjkg8UfTc96BACGdREazzt/hz3T+RvXT97sBjTb69c+EFNPkH26rJiEikDbQXHg
	WlQSUJibk9YjPlbNfjjCiZK17BMfPKV2jm8omS2sq62l+FRoQzDEKpr+n3+a4iRAIHq5
	4+QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=TMUJFjYQzVgT3Tmn6eHgeOB4iHaGBcKKzlhAoFNwHfI=;
	b=J9b+LleHc04C3Hd/xK8jX3Uzk+licMh1fze2PRkUeidiQbkWO2n+JU/WaSCz9jt0XG
	298jfCkZIWQIj4wWhH0qb0JzweRxQ+UgYOtLUtn4GFmJD9O8P+4S0iA0wwpiTsSujnzO
	eeaI/QZW7ax/bWZZRUzzcZS4sGwaA+l6hztT7IoztWEI+71jtzkEcfS9AP3Gexb1gqCO
	uUtCv6OAhJXdWQn3DYNhLO5jfC9e+VuxVRln/85Sm1gGMNQYDcszeWse9/hMCfmjiDtQ
	xWayoac8BMJeyAyxdQQXOLLsJioZubnjOCWFel3WD7lWkHVpibHddVho3E6OjemK3E3y
	plJA==
X-Gm-Message-State: AKaTC03VtBrm+S+SuTXEmre/Gkbw2qh/A+kvYl/Vvj6PdRQx/rHzU/ggmR0JnwsPEDgoY7WY/QuI9mOSMykbtw==
X-Received: by 10.200.46.129 with SMTP id h1mr17320415qta.277.1480329138204;
	Mon, 28 Nov 2016 02:32:18 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.55.67 with HTTP; Mon, 28 Nov 2016 02:32:17 -0800 (PST)
In-Reply-To: <CAEYzJUEiy6=cM==H4bVKxHY==_1AxaJqCkDeCpLO8icMCQHZ7Q@mail.gmail.com>
References: <CAEYzJUG9ExzfAqaRCh0RDqSD89t0iJ0YyKKcUB=dZX3kzDXBOQ@mail.gmail.com>
	<2832b6d2-cf7f-b8fe-340b-7dacb4b0dc98@gmail.com>
	<CAEYzJUEiy6=cM==H4bVKxHY==_1AxaJqCkDeCpLO8icMCQHZ7Q@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Mon, 28 Nov 2016 13:32:17 +0300
Message-ID: <CAA91j0UJJp-X6eZm-i=AMLrr_wMbRdYpDdbKkVQ7H-KrVV9c=A@mail.gmail.com>
Subject: Re: xHCI driver
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::22f
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 28 Nov 2016 10:32:26 -0000

On Mon, Nov 28, 2016 at 11:48 AM, Bj=C3=B8rn Forsman <bjorn.forsman@gmail.c=
om> wrote:
> On 26 November 2016 at 10:29, Andrei Borzenkov <arvidjaar@gmail.com> wrot=
e:
>> 25.11.2016 15:43, Bj=C3=B8rn Forsman =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>> Hi GRUB developers,
>>>
>>> My name is Bj=C3=B8rn Forsman, first time poster. I've been tasked to m=
ake
>>> an xHCI driver for GRUB at my $dayjob. The end goal is to have smart
>>> card (CCID) reader functionality. We already have a working CCID
>>> driver on top of EHCI. I have no prior experience with xHCI (nor EHCI
>>> for that matter), so this is quite the learning experience :-)
>>
>> What platforms do you target?
>
> i386 PC platform.
>

Yes, that is good example of what I mean.

>> Note that on most platforms grub relies on
>> firmware services to access devices, so those direct hardware access
>> drivers simply are not used.
>
> You mean like (USB) disk access? Yes, I recently found out about that.
> I wondered how GRUB was able to boot a Linux system on my USB 3.0
> ports without xhci drivers, but then I learned about 1) all the stuff
> that BIOS does and 2) how GRUB uses the BIOS to access disks
> (${grub_src}/grub-core/disk/i386/pc/biosdisk.c).
>

As soon as you load any driver that touches hardware directly on PC
BIOS platform, this driver disables disk access via biosdisk. Which in
turn means that some features that rely on BIOS become unavailable
(most prominent - chainloading of other loader code).

Effectively this means you switch to different platform that cannot be
called "PC BIOS" anymore.

> For our project, smartcard reader over USB 3.0, we have to implement
> that ourself. BIOS has support for that (AFAICT). (On the other hand,
> looks like UEFI might have something.)
>

Yes, UEFI specification lists smart card access protocol. I do not
know whether this is actually implemented by vendors; but any
implementation for grub should provide hardware independent part and
driver to access card itself.


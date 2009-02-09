Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWY1y-0004ZV-T0
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 10:26:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWY1w-0004VB-9a
	for grub-devel@gnu.org; Mon, 09 Feb 2009 10:26:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWY1u-0004Sg-Iy
	for grub-devel@gnu.org; Mon, 09 Feb 2009 10:26:39 -0500
Received: from [199.232.76.173] (port=35354 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWY1u-0004SK-BQ
	for grub-devel@gnu.org; Mon, 09 Feb 2009 10:26:38 -0500
Received: from fg-out-1718.google.com ([72.14.220.152]:37726)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LWY1t-0002X0-Im
	for grub-devel@gnu.org; Mon, 09 Feb 2009 10:26:38 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1180802fgb.30
	for <grub-devel@gnu.org>; Mon, 09 Feb 2009 07:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=5/OqBiz2gmQqwz++RhuMYqroROUfYKd+ej7yq0ULWeU=;
	b=EY/S+fpnoRVvgfpHoCgp52Kn4RWHDDFiuq8D99Heia1cctD9hpTtFWdg5UXmCpiyFc
	6uM1Lu7CI+EzKKiJjvsChq7bnvuth1CpmdvvEfqPiV3Y/UkCSuKVYUMSsCHiZJ8qBGuN
	wyvMQNNuB17x48WMOg/MTQAyxulzYwzo1w0do=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=qYoW31JzQAi1Ukot79rgtb4WEsLoMhys+l/PU6NAXgCOz3gA22UmMQntWAbF2YgWlt
	xoMFekpYg2pDsldbtAKEv+71l0y8+5V2L7tWmgEU9ul9IYI5ith8Xw2KsgPBcwAyi325
	K8zv0dYzxgwozaX5B77Z7iHJ6rmTbEQhNh6t8=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.95.20 with SMTP id s20mr1468957fgb.4.1234193196713; Mon, 09 
	Feb 2009 07:26:36 -0800 (PST)
In-Reply-To: <20090209144344.GD4841@thorin>
References: <48f46e890902090424sc91d00eycceea4244d27a3b7@mail.gmail.com>
	<acc911d90902090438l4b7d5822s6ea051c4d81da131@mail.gmail.com>
	<20090209141234.GE4394@thorin>
	<acc911d90902090626h5677d9bbv7c2bfe7758b1e33f@mail.gmail.com>
	<20090209144344.GD4841@thorin>
Date: Mon, 9 Feb 2009 16:26:36 +0100
X-Google-Sender-Auth: b2d78799a39f9819
Message-ID: <acc911d90902090726t2df389e5o7a312f6913271c22@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.efi x86_64 on Apple 64bit efi models - status of testing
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
X-List-Received-Date: Mon, 09 Feb 2009 15:26:40 -0000

O.k. I now found the semi-colon on the keyboard (it was indeed the =F6 key)
However now it seems no uhci modules was built. I updated to svn rev
1985 from trunk, what I could see from the list and the web svn view I
thought the usb patch was merged there already? Or do I have to pass a
flag or something so it gets built?


On Mon, Feb 9, 2009 at 3:43 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Feb 09, 2009 at 03:26:25PM +0100, step21 wrote:
>> Mmm, I was under the impression I should test at_keyboard.
>
> That'd be because I told you to test at_keyboard ;-)
>
> But I was wrong, as Vesa pointed out the keyboard on Mac hardware is wire=
d
> to the USB controller.
>
>> So usb_keyboard is not loaded
>> automatically or is it?
>
> No. =A0First we need it to be complete / stable and add support for EHCI
> (btw, anyone feels like writing an EHCI driver?).
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



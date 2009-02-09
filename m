Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWX6V-0000Cx-UI
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 09:27:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWX6S-00009G-BR
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:27:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWX6Q-00007n-OV
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:27:15 -0500
Received: from [199.232.76.173] (port=34496 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWX6Q-00007Y-EE
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:27:14 -0500
Received: from fg-out-1718.google.com ([72.14.220.158]:23260)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LWX6Q-0002Lg-0W
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:27:14 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1169401fgb.30
	for <grub-devel@gnu.org>; Mon, 09 Feb 2009 06:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=QXqly1mdl3MskGH4hHRIjwGegGXVxdGWWE6vM3RJc/M=;
	b=csd3XdOtYZEpWWOaI+4GEq6ykvjcXkZDmKtR4E0u2qoToIRpe/0kXDka9Imi9cBfdl
	IFsYLVJwTI21lhAPuFBA7v1aLbCKuEfu+0eKyNCcPYsn6GlguHY/wxDSMswt8NNiVPax
	fUfdzzEXIofOrojEK1JHtKG+M1iWltMgsxQtg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=dGvFyg+FMwOJTVUnV5Ly2nbNbhkTwIlKOiwPc/3R4Oe1vuYeyRQ/PCxzWCAVGDINz5
	jx6sOLpXSbgzHKCLzjLic1RQdiL9X3RL0AMtaoDsrxBrztTVG9+GAi+2LZW9ze1Q7UBr
	wwQb1xsv99Y1Fias0y07dgXj8hUFMELvsITzw=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.59.18 with SMTP id h18mr791972fga.45.1234189632977; Mon, 09 
	Feb 2009 06:27:12 -0800 (PST)
In-Reply-To: <20090209140914.GC4394@thorin>
References: <20090208195323.GA3425@thorin>
	<acc911d90902081204o6e312c0ek1dcde1e8607bb883@mail.gmail.com>
	<20090209140914.GC4394@thorin>
Date: Mon, 9 Feb 2009 15:27:12 +0100
X-Google-Sender-Auth: 894d832b5393cdf6
Message-ID: <acc911d90902090627s47288f5h3f42882a108671f3@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] USB keyboard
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
X-List-Received-Date: Mon, 09 Feb 2009 14:27:17 -0000

Thanks for clarifying this.



On Mon, Feb 9, 2009 at 3:09 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Feb 08, 2009 at 09:04:56PM +0100, step21 wrote:
>> didn't this work already? or was this only cause of efi? just while test=
ing
>> the input issue on my mac i attached a usb keyboard too, and that worked=
.
>
> When the firmware (BIOS/EFI/OFW) supports USB and GRUB uses its callbacks=
,
> then USB keyboards can work. =A0Using the driver helps when the firmware
> doesn't support USB, or when its USB support is broken in some way.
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



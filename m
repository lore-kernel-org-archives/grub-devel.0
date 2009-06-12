Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MFCqQ-0002XH-6A
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2009 15:55:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MFCqM-0002W2-9j
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:55:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MFCqH-0002UH-NZ
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:55:17 -0400
Received: from [199.232.76.173] (port=55335 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MFCqH-0002UC-Dd
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:55:13 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:49151)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MFCqG-0008Mt-Gf
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:55:12 -0400
Received: by bwz12 with SMTP id 12so25711bwz.42
	for <grub-devel@gnu.org>; Fri, 12 Jun 2009 12:55:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=OZCbvWHi9rJn4A8CVIxl3RIqPNOsezhjHTb2EiQaP7s=;
	b=JfRJfiODGAQN9CFADdRj/NciRdIntWIoBUMrMrr3lwzBXQRII6i3JhDoWj7jmH1SZJ
	A793dlybaa2RVEwnVwlvgyE/V3AmvNF/xu1SeVlgZ1XGpdrf1KtSNyt0mXJYEWzB2D+h
	Rla3o/v4F3JK3YlIwJp4m3CrtheaDYhRoCCKE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=F9yyZBbxsO8tLfcYXziow0S/FakNVgG89yOHthiwXhwdBTQprNjMgUqdlB/HbVbiPM
	FImf5JHHsHBqjpuXcskUUuaQk42eHrGFEKM3CnnWEoMo9lDMXRcSsSvr6Kv1lO05kFXX
	9E5TIdZloGB3LPKIqXXGlC3pqA71DDwlKUoGY=
MIME-Version: 1.0
Received: by 10.204.59.145 with SMTP id l17mr4011146bkh.28.1244836504491; Fri, 
	12 Jun 2009 12:55:04 -0700 (PDT)
In-Reply-To: <1244830778.28710.5.camel@mj>
References: <200906120945.14990.colin@gibibit.com>
	<1244830778.28710.5.camel@mj>
Date: Fri, 12 Jun 2009 21:55:03 +0200
Message-ID: <d7ead6de0906121255j41c4d77bxd1715b533391ece9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Customizable text menu appearance/themeable text interface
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
X-List-Received-Date: Fri, 12 Jun 2009 19:55:19 -0000

On Fri, Jun 12, 2009 at 8:19 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Fri, 2009-06-12 at 09:45 -0700, Colin D Bennett wrote:
>> User pelle.k on the Ubuntu forums had an interesting (and to me, appeali=
ng)
>> idea to provide customization of the GRUB text menu appearance to make i=
t
>> cleaner and more elegant (obviously this may vary with personal taste). =
=A0I
>> have seen other questions on the GRUB list here about removing or changi=
ng
>> certain text on the GRUB text menu as well.
>>
>> Even when the graphical menu is polished and working perfectly, the text=
 menu
>> is still highly desirable in a number of situations. =A0Some users will =
still
>> prefer it.
>
> Yes, it looks nice. =A0Also, on some terminals (serial, open firmware) th=
e
> borders cannot be drawn, at least in a nice and reliable way.
I think it's a good idea too. Grub can acquire an interface completely
loadable from a file.
The format of theme description fileis to be discussed. One possiblity
would be a plain ascii screen dump with special markers to indicate
where to put menu. This format has however the problem of depending on
resolution and not working nice if resolution changes. Can you propose
an easy-to-use and resolution-independent format? Also grub2 must stay
usable even if no theme file is present on the system
>
> The help text could be reduced to "Press 'h' for help", and pressing 'h'
> would lead to a more detailed help page.
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko



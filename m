Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8Lkk-0002Mq-Lg
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 17:33:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8Lkh-0002Gf-59
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:33:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8Lkg-0002Ev-2y
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:33:22 -0500
Received: from [199.232.76.173] (port=36511 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8Lkf-0002ER-Rn
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:33:21 -0500
Received: from fg-out-1718.google.com ([72.14.220.153]:2932)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mardok45@gmail.com>) id 1N8Lkf-0000AN-F1
	for grub-devel@gnu.org; Wed, 11 Nov 2009 17:33:21 -0500
Received: by fg-out-1718.google.com with SMTP id e21so1658204fga.12
	for <grub-devel@gnu.org>; Wed, 11 Nov 2009 14:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=UZK2YSZvx/VMvPzUca02Xc+ACd4ze/7IIxHmPNaxyXY=;
	b=PoErLqHP4s1Vza2EWZiCONBJ4K7rNL7tIUauIxTDuunLDXRXx4MjY5Ec3U53DNuLPG
	EP7QztR+lAwrenwYabtRZaB0FhzLAupzOkI52D40gV2KoXEMdSO95ooryo5Agw6/095o
	tAMHFYMWzvuUpViM/bjj8D4JvSSTao0KMtcaI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=bnwP/vA/SedVbR9sHClA1jYWfc1oYDfJwLobTdeLFO9EI6eLTiD3OP3YfkoWpP71yo
	kY9w3/iMSdcv5SjVAdcuvtQqBfwqpBrpIVRbE07XFEiwinpiz1scuEtjPB75KGmeUcZK
	eW7wPe5Jk/a76oFCVFLfK9S96btrSXW9YCsjo=
MIME-Version: 1.0
Received: by 10.216.87.75 with SMTP id x53mr678992wee.13.1257978800358; Wed, 
	11 Nov 2009 14:33:20 -0800 (PST)
In-Reply-To: <alpine.GSO.2.00.0911102031250.22969@oretfbsg.Jrfg.Fha.PBZ>
References: <8bb81f540911050959u4a240e62wc005f99ea2ee28de@mail.gmail.com>
	<4AF3D2D7.10204@parallels.com>
	<8bb81f540911101628o3d0613eer1d9cf4423a99112a@mail.gmail.com>
	<alpine.GSO.2.00.0911102031250.22969@oretfbsg.Jrfg.Fha.PBZ>
Date: Wed, 11 Nov 2009 17:33:20 -0500
Message-ID: <8bb81f540911111433o52407d63u87563c1d8d454c3c@mail.gmail.com>
From: mardok45 <mardok45@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6db29b587c4e104782003e3
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Feature request: network devices
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 11 Nov 2009 22:33:24 -0000

--0016e6db29b587c4e104782003e3
Content-Type: text/plain; charset=ISO-8859-1

I am interested in it as a learning project for me.  I only have access to
New World Macintosh's, so I can only get TFTP working for Open Firmware
Mac's.  I imagine that won't be of much use to you.

Remember, I can't make any promises, but I am very interested in getting
TFTP to work (with Open Firmware) since that will make my job much, much
more centralized and convenient.

On Tue, Nov 10, 2009 at 11:32 PM, Seth Goldberg <Seth.Goldberg@sun.com>wrote:

> Hi,
>
>  Enhancing the TFTP & PXE boot capabilities of GRUB2 is extremely important
> to our use of GRUB2, so if you're interested in doing this work, please let
> me know so we can coordinate our efforts.
>
>  Thanks,
>  --S
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0016e6db29b587c4e104782003e3
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I am interested in it as a learning project for me.=A0 I only have access t=
o New World Macintosh&#39;s, so I can only get TFTP working for Open Firmwa=
re Mac&#39;s.=A0 I imagine that won&#39;t be of much use to you.=A0 <br><br=
>Remember, I can&#39;t make any promises, but I am very interested in getti=
ng TFTP to work (with Open Firmware) since that will make my job much, much=
 more centralized and convenient.=A0 <br>
<br><div class=3D"gmail_quote">On Tue, Nov 10, 2009 at 11:32 PM, Seth Goldb=
erg <span dir=3D"ltr">&lt;<a href=3D"mailto:Seth.Goldberg@sun.com">Seth.Gol=
dberg@sun.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" st=
yle=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex=
; padding-left: 1ex;">
Hi,<br>
<br>
 =A0Enhancing the TFTP &amp; PXE boot capabilities of GRUB2 is extremely im=
portant to our use of GRUB2, so if you&#39;re interested in doing this work=
, please let me know so we can coordinate our efforts.<br>
<br>
=A0Thanks,<br><font color=3D"#888888">
=A0--S</font><div><div class=3D"h5"><br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--0016e6db29b587c4e104782003e3--



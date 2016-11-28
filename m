Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBHQx-0002kE-Jc
	for mharc-grub-devel@gnu.org; Mon, 28 Nov 2016 03:37:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54392)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cBHQw-0002k8-2F
	for grub-devel@gnu.org; Mon, 28 Nov 2016 03:37:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cBHQv-0003Ck-16
	for grub-devel@gnu.org; Mon, 28 Nov 2016 03:37:06 -0500
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:38302)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bjorn.forsman@gmail.com>)
	id 1cBHQu-0003CJ-Qu
	for grub-devel@gnu.org; Mon, 28 Nov 2016 03:37:04 -0500
Received: by mail-wm0-x231.google.com with SMTP id f82so147181113wmf.1
	for <grub-devel@gnu.org>; Mon, 28 Nov 2016 00:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=iMdxG4QcIGYg6aYE3PDwGwbQoK0qW4aRpEHyifOLFAc=;
	b=jLc6cwUusGzglgZuNGvOUNEwiu5C4/+jejgs1uXusb/S0PRXyaSOdCgMCHX3+6j/VC
	YM9fyoQU01NPbfSOSIqtfY2FRJ2ybK3wbT5Tc/73VtvCeMRtH12cgB5r8h3dsv8iLV7a
	VFn4tmtGoavRODxqmbP57RdaZ7aFqsbeh9k1DqQ9Hx1+Goz+ejCrJFjmby78XjErMFPP
	bnBUPG3Vu7GaEpDivXPseOKF6w1X6uw/2BFm+ANSDqudZd3MI2UqQ5LLT+o4HMc4rZXz
	Yl+4KV3mvSE3wBJ9m3VdalkNOxxIsmZ600+vEJG9dzDIOPDL8zQjsnAC2ibTyXOAA3FI
	p7Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=iMdxG4QcIGYg6aYE3PDwGwbQoK0qW4aRpEHyifOLFAc=;
	b=W47PGngFhFkGTuu1gQD2+pQFe042XhdZl1rgEsVmaOgXI00vv71gNvoeolAHTKbY6+
	M7mDbGOg4iPeLOfUcv4zFnN1U/jm6ovQ5qXf+aEIMd7J9waZa1awum+kw1B8teIdEaHZ
	QLODhE1peXOqEi1sXdu7Gticz7MA1Cmx/hW6nZwK03P+r9B0wHkWTtlYGbsOEoMvRtvw
	nXXHGSB2XLjaV1Oy3O2/kuGPCBgKma6iuNwBO6QvffaeL39orpncXtdkAJ1heQUUh6os
	jK4rDmcQRicmkvmxFLjQIjzbJcPdU6+vzLvuzamab+zHC/WDWMsF7SnmU/KEIxsMKhUG
	ORoA==
X-Gm-Message-State: AKaTC03EZ0hSaFP1/dxrdoAKhuR7GZZji28uXAkJIkI5PmrIXJ0gXB+obEpw+rKu19MjLiYmi1xnaKZ7EjaJqQ==
X-Received: by 10.28.133.144 with SMTP id h138mr19385832wmd.12.1480322222197; 
	Mon, 28 Nov 2016 00:37:02 -0800 (PST)
MIME-Version: 1.0
Received: by 10.80.174.155 with HTTP; Mon, 28 Nov 2016 00:37:01 -0800 (PST)
In-Reply-To: <20161125213957.GA3237@router-fw-old.local.net-space.pl>
References: <CAEYzJUG9ExzfAqaRCh0RDqSD89t0iJ0YyKKcUB=dZX3kzDXBOQ@mail.gmail.com>
	<20161125213957.GA3237@router-fw-old.local.net-space.pl>
From: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Date: Mon, 28 Nov 2016 09:37:01 +0100
Message-ID: <CAEYzJUHZ5Z+8uDPN6adOnjqjuL_w7cJ0XA1PoeEDu7yyJ1jMrQ@mail.gmail.com>
Subject: Re: xHCI driver
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Mon, 28 Nov 2016 08:37:07 -0000

On 25 November 2016 at 22:39, Daniel Kiper <dkiper@net-space.pl> wrote:
> Hi Bjorn,
>
> On Fri, Nov 25, 2016 at 01:43:21PM +0100, Bjorn Forsman wrote:
>> GPLv2 *only* or "at your option, any later version". I guess if it's
>> GPLv2+ it is compatible with GRUB's GPLv3+, or else not. Correct?
>
> Ohhh... This is difficult. At first please check licenses for source code
> which you are going to use as a base/(source of knowledge) for GRUB xHCI
> driver development and drop me a line. Then I will ask legal guys what
> we should do.

${ipxe_src}/src/drivers/usb/xhci.c indicates GPLv2+ in its file header comm=
ent.
But there is this page, http://ipxe.org/licensing, indicating that to
be absolutely sure of the license, I have to run something like "make
bin/808610de.rom.licence". And I don't know which target to build yet,
hence my uncertainty about the license :-)

Best regards,
Bj=C3=B8rn Forsman


Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oobfy-0001Pw-Ef
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2010 08:35:26 -0400
Received: from [140.186.70.92] (port=37957 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oobfw-0001PJ-Dx
	for grub-devel@gnu.org; Thu, 26 Aug 2010 08:35:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oobfu-0002Mf-D0
	for grub-devel@gnu.org; Thu, 26 Aug 2010 08:35:24 -0400
Received: from mail-qy0-f169.google.com ([209.85.216.169]:48228)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>)
	id 1Oobfu-0002MZ-Ax; Thu, 26 Aug 2010 08:35:22 -0400
Received: by qyk12 with SMTP id 12so6377086qyk.0
	for <multiple recipients>; Thu, 26 Aug 2010 05:35:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=ljDelQGaePJQ9F/g50KPtOB/vuSBKIeqdNrVpP8cwa4=;
	b=kngNH5nky1vgRKUJnG55tEoFg1rnKAkeaDmcmPCAikEXuvbRfhVxgs37YEhtlOwXAu
	xbT02UxlrMPUVc42plZVcCd4TVfIhulXJJfe8hbyXedZwNtr0yDukQwIkZ8WciJuDIHz
	aZ/ujc5oTJpRx/zilitMQC+Ubz+17J6cR2Agk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=ZkqLifbXlhlorLgZ5ynTjLTl7l+rwoJhMrsao3RjZV0f2kskt4pmBHTbmdZUXZkcuw
	ZTAuza/cWtpMo+oNwOTproxqG2bUJN/Nhprdhf+KRwfkwtQr8Vz3eF3SNP7TBofzzIJU
	htA4yPUWTeJopLy05d9wXyfguOLcEEJRsSpN8=
MIME-Version: 1.0
Received: by 10.224.29.4 with SMTP id o4mr6603397qac.203.1282826121450; Thu,
	26 Aug 2010 05:35:21 -0700 (PDT)
Received: by 10.229.1.158 with HTTP; Thu, 26 Aug 2010 05:35:21 -0700 (PDT)
In-Reply-To: <4C70EEF0.2070207@elmundolibre.be>
References: <201008171502372500024@lemote.com>
	<4C70EEF0.2070207@elmundolibre.be>
Date: Thu, 26 Aug 2010 14:35:21 +0200
Message-ID: <AANLkTi=iaC-fNzdLAx-GAv7hApBgDzJDR8mmYMp1yAYs@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Sam Geeraerts <samgee@elmundolibre.be>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	=?UTF-8?B?5aec56ug5Yab?= <jiangzj@lemote.com>, lemote <lemote@gnu.org>
Subject: Re: [lemote] How to install grub2 in the computer yeeloong?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Aug 2010 12:35:25 -0000

On Sun, Aug 22, 2010 at 11:33 AM, Sam Geeraerts <samgee@elmundolibre.be> wr=
ote:
> =E5=A7=9C=E7=AB=A0=E5=86=9B schreef:
>> Hi:
>> =C2=A0How to install grub2 =C2=A0in the computer yeeloong?
>
> http://lists.nongnu.org/archive/html/gnewsense-dev/2010-04/msg00029.html
>
Most of this post is still correct but yeeloong support was merged
into mainline. So URL to checkout is
http://bzr.savannah.gnu.org/r/grub/trunk/grub
and parameter to mkimage is now -O mipsel-yeeloong-flash rather than
-O yeeloong_flash

>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


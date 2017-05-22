Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dCoUB-0007If-A9
	for mharc-grub-devel@gnu.org; Mon, 22 May 2017 10:39:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59331)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <deshpande.v.pranav@gmail.com>) id 1dCkWk-0006P9-P3
	for grub-devel@gnu.org; Mon, 22 May 2017 06:25:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <deshpande.v.pranav@gmail.com>) id 1dCkWk-00044E-3H
	for grub-devel@gnu.org; Mon, 22 May 2017 06:25:26 -0400
Received: from mail-ua0-x236.google.com ([2607:f8b0:400c:c08::236]:35377)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <deshpande.v.pranav@gmail.com>)
	id 1dCkWj-00043l-UI
	for grub-devel@gnu.org; Mon, 22 May 2017 06:25:26 -0400
Received: by mail-ua0-x236.google.com with SMTP id y4so49922483uay.2
	for <grub-devel@gnu.org>; Mon, 22 May 2017 03:25:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=fNQyz2sfGlghha+74hFCaEd4iA+U6osDCPe+pdaci6s=;
	b=nvR4Xo2aJHrufHmnK6xxUTi3asbTNmesumLNuN+wRDYqX4k905xe8A76QL1D+FrZxl
	YSUcpmlOkNj2wRi1c9sGqgSp1grQh9vkEBc80B35OcB7mk2hzlV3m3jp5DT7fAnvNU+S
	bsmncYZIXtC0G5aSCyQcve6C9/UvB3+7a250AsKbj9pvnqS6KdtefM/t0i+lNFcPr/ZB
	CEDrug0SkuoYee1G7Hohahzx3lf6a+AIf04A3KdFO5cUF1GBkSiNOVp9TXYW+1b4Q7Am
	vznynqdfp+sAGtjZwoU6F1VO9rAXgdrctfcIgX5FOFlP4uvWJlXw61UF6Uio5Kx1wEzc
	fN+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=fNQyz2sfGlghha+74hFCaEd4iA+U6osDCPe+pdaci6s=;
	b=NlwFvH5L5Vu1tlNCMC8p0oNf8RcMLoxV5AOhrPuR0DTI2AuyiGca/2Ta3uhjd2taDA
	GexTHznIqVY4V5IKPPynDIO98MOr2UGttturpAobRjR/HFJDb18YD14KC6aSLLI27Gff
	o6Fl1SqvPP1LKEs6EMU1v0nCL9gUdLQWn/QDMyGQWAGLhv3ammJnLF3WbsMLRbs38unq
	oyMlOcmGVeFifkQOrMpCvcBWzXGkFJtT63M7ekKBaacuPqXK0lLFznLnRHQBdLUQOPmr
	fdEDTon13JpQOAk+jIa4Z4M/s0hKCYlg7hdzF98VFIedXcvcc1O8kAVb2+02AFOFCjdt
	jANw==
X-Gm-Message-State: AODbwcAZUZHGNW9nmeIao7RoUz+AVZmb+kYY3+UKFQRxrljjEcEl6nSd
	d6SFsDnMo/UlTDTiot4jBdyHc8QlvSjS
X-Received: by 10.176.94.133 with SMTP id y5mr12426152uag.150.1495448724755;
	Mon, 22 May 2017 03:25:24 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.176.90.197 with HTTP; Mon, 22 May 2017 03:25:24 -0700 (PDT)
From: Pranav Deshpande <deshpande.v.pranav@gmail.com>
Date: Mon, 22 May 2017 15:55:24 +0530
Message-ID: <CANFkxP+CmCK97o2Bf0RbLTT+6m4cJe274K5_yFeEqP3SWbxMtA@mail.gmail.com>
Subject: Interested in contributing to GRUB
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="f403043c568404df6805501a4af6"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::236
X-Mailman-Approved-At: Mon, 22 May 2017 10:39:02 -0400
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
X-List-Received-Date: Mon, 22 May 2017 10:25:27 -0000

--f403043c568404df6805501a4af6
Content-Type: text/plain; charset="UTF-8"

Hello everyone,
I am a student and interested in contributing to GRUB.

Any advice on how to begin? How do I understand the code base? Could you
point me out a few simple bugs?

Regards,
Pranav.

--f403043c568404df6805501a4af6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div><div>Hello everyone,<br></div>I am a studen=
t and interested in contributing to GRUB.<br><br></div>Any advice on how to=
 begin? How do I understand the code base? Could you point me out a few sim=
ple bugs? <br><br></div>Regards,<br></div>Pranav.<br></div>

--f403043c568404df6805501a4af6--


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bc8dz-0005Gw-91
	for mharc-grub-devel@gnu.org; Tue, 23 Aug 2016 06:09:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39165)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bc8dx-0005Gp-Oz
	for grub-devel@gnu.org; Tue, 23 Aug 2016 06:09:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bc8dv-0002ri-N4
	for grub-devel@gnu.org; Tue, 23 Aug 2016 06:09:16 -0400
Received: from mail-qk0-x234.google.com ([2607:f8b0:400d:c09::234]:34292)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bc8dv-0002qP-J8
	for grub-devel@gnu.org; Tue, 23 Aug 2016 06:09:15 -0400
Received: by mail-qk0-x234.google.com with SMTP id t7so101796496qkh.1
	for <grub-devel@gnu.org>; Tue, 23 Aug 2016 03:09:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=EeFPIi4Hj+d3gdioZ4gTuCwEiolP6SNOpUN85l+zzn4=;
	b=VkjFvsK+HMbzNdz+X6QyIt/lwdLrWYvkWLOVUEyiYw+QN0ot5gOXXH+LH+/z/i14sS
	NyGYNNykoGkBb2WAHRHA3lNF8V6X96fVD6Y7qCrHqr4WGI68D629/WncHH/mAVSd4ZX8
	CUKnwAAoHkfKJjdo4ELlyRJCDIZp1LapP5vlq3WuPcOBSCe7QT+YA3in1JrlXDNEQpTC
	+MHbQXwi28Yjj/Fw3P6oMWtQEpIp2M9hofilUUq2agq1sPvfZvIjvpKtGViKLk1M6r4v
	keFXkT10DgH9VOivqDJ0JIFDnut55KCFWmNMA2bu1w6c2YcGi98I9lrFiHeZ/C8hQ3/+
	Qrjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=EeFPIi4Hj+d3gdioZ4gTuCwEiolP6SNOpUN85l+zzn4=;
	b=H65dIxdxNXLaIH+r0kFalU9FJ+J2WykBA2/E8/I4CQ2K3rv99nBBKR2u9Lb1dt0t5h
	3AJqwmpLnfm1gLWw/uDOpucMMLgc4SiU28HQb0a5TS8V6K5HhmcD2dwIkKugtbmCGi4r
	oPdaqsiCXcBzjggTXX0jA29csRdovvEZnUC+W8e4OwIaJH3of9mg2uTsRSkqCuqAg6SM
	eyuwXqxFxd0ttIxruNVNJQo4iwPAc7r9TUVVVo+GN6lPke0vHf9XyocUmAarHN5oVoUJ
	jNp/Ui3/wmvP4vqmj7glydEGKRcV2Gt85qmBAQkCzWw6/xTyydrUhFFU2nI/i03bkzth
	p4BQ==
X-Gm-Message-State: AEkoouslSbumd99wdYrgy5ofaI+wVrgA3gor9uvkKJYweat7c1eGFcaB4pZ/dzq32n7p9W0bbl/oqcs7u0sy7Q==
X-Received: by 10.55.48.145 with SMTP id w139mr29249518qkw.142.1471946954549; 
	Tue, 23 Aug 2016 03:09:14 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.200.49.65 with HTTP; Tue, 23 Aug 2016 03:09:14 -0700 (PDT)
In-Reply-To: <004301d1fd22$4e42a180$eac7e480$@gmx.fr>
References: <001101d1fd21$547050d0$fd50f270$@gmx.fr>
	<004301d1fd22$4e42a180$eac7e480$@gmx.fr>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Tue, 23 Aug 2016 13:09:14 +0300
Message-ID: <CAA91j0XiAh-zYKoD07q_XA_0cHP40sZY-VqT2VcFgXEq9iFnEw@mail.gmail.com>
Subject: Re: Windows on ARM machines : UEFI bugs
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::234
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
X-List-Received-Date: Tue, 23 Aug 2016 10:09:18 -0000

On Tue, Aug 23, 2016 at 12:39 PM, my123 (@never_released)
<mmediouni@gmx.fr> wrote:
> Note that on the Surface RT, the first GOP handle is unusable, the search
> for handles has to start at handle 1. This bug doesn=E2=80=99t affect oth=
er WoA
> devices.
>

Well, someone who has access to such devices needs to find out how to
detect this condition.

>
>
> On WoA(Windows on ARM) machines, ExitBootServices doesn=E2=80=99t work, e=
specially
> on nVidia devices. What action should be taken?
>

Not sure I understand what you say. Could you elaborate on what you
are trying to do and what does not work? For booting Windows loader is
launched as EFI executable so no ExitBootServices happens.

>
>
> (this is a part of the port of Linux to these machines, after neutralizin=
g
> Secure Boot)
>


Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1atFxG-00071g-WA
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2016 10:51:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44307)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wmknapik@gmail.com>) id 1atEnr-0000PU-4e
	for grub-devel@gnu.org; Thu, 21 Apr 2016 09:37:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wmknapik@gmail.com>) id 1atEnp-0000CY-Ud
	for grub-devel@gnu.org; Thu, 21 Apr 2016 09:37:55 -0400
Received: from mail-lf0-x22c.google.com ([2a00:1450:4010:c07::22c]:36007)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wmknapik@gmail.com>) id 1atEnp-0000Bl-Jj
	for grub-devel@gnu.org; Thu, 21 Apr 2016 09:37:53 -0400
Received: by mail-lf0-x22c.google.com with SMTP id g184so60786598lfb.3
	for <grub-devel@gnu.org>; Thu, 21 Apr 2016 06:37:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=zoayNXFiAMrXMj5OwnKcHDLXRyCv1aF6B9JS2myM1EI=;
	b=tyM1RblV2h6/lNBQjiFubZUMQBuD8urB4cT4KLmdx/fp3HkC2bhxxvfdQY5yScAX8m
	9GyeK20UpqRG8V9H9qMY2CecUkGlQJKHGg15hkPZ5mDgItxsPNf+/uA4R9XRFI1v3EgU
	PRFxLeTLq+2X0bZIjqzMqP+ptlrJF4UWNuWd2+wYTK3EqBzT9Q9AN7uu+o9rTw9OYMJW
	eq40yN96RFdEqdz6m7yq35GSw2SkGFSBF+trwI1bMuajh1keumOF5QHPlt+HWdM62mMW
	OBMH0zpWT0tQaqpSPnyJXkElIszl3C08m+hkLMU/thFDtJnedr/HuBvLAziEfYSM58Ra
	AdVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=zoayNXFiAMrXMj5OwnKcHDLXRyCv1aF6B9JS2myM1EI=;
	b=WFAhGsAQ3O0GdF222KVv+Z8yZu50TyTWlm0QEtDb0kMRNjv73xxz3FyjmSAto5MkXE
	hhP5rWGsoOhlAsOEgA0od34BUTEVmz36CQcoA9htaS+uQoNvDHg6Cmaeocg4P84Oj6C7
	b/rGoGB+nB8rva1H41r4S+oyrafHBD7XlNEZJP8+edBgs/H6NGH7F4dv8NygqUg79U/2
	U3Iuk4PT+gbIW/9SkHGQuhaROLSfeU0lA1boCyqP96wDbnBrKBuY+2DWMMoy5SksSiFU
	64PPE4oJxW6XURAV5HWUAlPEIHln7QP/eH9p53t2ZplZOJVcbNVB7Eu8wfJMWJ35SjVI
	6Aiw==
X-Gm-Message-State: AOPr4FVIMXVsHazESJWkMXQtez5YjLo3lAZVbg38IWRjWal/H/eXIc4se9jaU5wLtAm5oEsmjR6BfeMAS7fzdA==
MIME-Version: 1.0
X-Received: by 10.25.22.19 with SMTP id m19mr6518967lfi.118.1461245871833;
	Thu, 21 Apr 2016 06:37:51 -0700 (PDT)
Received: by 10.114.237.194 with HTTP; Thu, 21 Apr 2016 06:37:51 -0700 (PDT)
Date: Thu, 21 Apr 2016 15:37:51 +0200
Message-ID: <CACsYzEBp3CRy9KM12A5Jyh4E8a-GYmMPfUWdPZQ1Buv82Zbb4g@mail.gmail.com>
Subject: hdparm --security-unlock with password prompt
From: W K <wmknapik@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11406a9c1ecef20530fed18f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22c
X-Mailman-Approved-At: Thu, 21 Apr 2016 10:51:38 -0400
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
X-List-Received-Date: Thu, 21 Apr 2016 13:37:56 -0000

--001a11406a9c1ecef20530fed18f
Content-Type: text/plain; charset=UTF-8

Hi

I'd like grub to prompt me for a password and unlock my hw encrypted drive.

I found a few threads about it dating back a few years, even a few patches,
but I see the functionality is not there in the most recent grub version
from git. It seems the patch is pretty simple (e.g.
https://www.unixadm.org/software/grub2/0999-ATA-Security-Unlock.patch).

Is there a reason this was not merged ? Can I expect the functionality to
be added in the future ?

Thanks,
WK

PS. I'm not subscribing to the list, but will read the replies through the
archives.

--001a11406a9c1ecef20530fed18f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi<div><br></div><div>I&#39;d like grub to prompt me for a=
 password and unlock my hw encrypted drive.</div><div><br></div><div>I foun=
d a few threads about it dating back a few years, even a few patches, but I=
 see the functionality is not there in the most recent grub version from gi=
t. It seems the patch is pretty simple (e.g.=C2=A0<a href=3D"https://www.un=
ixadm.org/software/grub2/0999-ATA-Security-Unlock.patch">https://www.unixad=
m.org/software/grub2/0999-ATA-Security-Unlock.patch</a>).</div><div><br></d=
iv><div>Is there a reason this was not merged ? Can I expect the functional=
ity to be added in the future ?</div><div><br></div><div>Thanks,</div><div>=
WK</div><div><br></div><div>PS. I&#39;m not subscribing to the list, but wi=
ll read the replies through the archives.</div></div>

--001a11406a9c1ecef20530fed18f--


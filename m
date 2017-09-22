Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dvHUJ-00088g-5C
	for mharc-grub-devel@gnu.org; Fri, 22 Sep 2017 02:30:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49291)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mathieu.malaterre@gmail.com>) id 1dvHDh-0005mt-Rs
	for grub-devel@gnu.org; Fri, 22 Sep 2017 02:13:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mathieu.malaterre@gmail.com>) id 1dvHDg-0001MV-QL
	for grub-devel@gnu.org; Fri, 22 Sep 2017 02:13:49 -0400
Received: from mail-vk0-x243.google.com ([2607:f8b0:400c:c05::243]:33737)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <mathieu.malaterre@gmail.com>)
	id 1dvHDg-0001Lv-Ma
	for grub-devel@gnu.org; Fri, 22 Sep 2017 02:13:48 -0400
Received: by mail-vk0-x243.google.com with SMTP id j189so38500vka.0
	for <grub-devel@gnu.org>; Thu, 21 Sep 2017 23:13:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=wgAVz0mXUJYbDUA72TYFJXRU3gCKp6XMfmikavpFJno=;
	b=tAQyJcIUEspStlqhE/VuhNJtgaxAwz1KiqY7Cigo8ywRvIBHDuAKeJN6pBqlOVBCir
	G8qxSKEN11wHfa+lrNm7BSUwbwg6WGhBNA2sDwIjSAzsbWEuv/Ox5FsscqSeWQkTDnVf
	XE6H8G2aSpaaufDEOzG6zzkcL6HdPw5LtJcYWSMwu65SU4ISQpRlSf83qK0Lw1BgYc4h
	/3Tg7JDYn13NFeQ76J71C1i0FDAmVMVKZromxovt0aJcL4evfvrKCrCI6fWbS2+W8Ulo
	59zU4L+YFtO/tMW4BQyB5o4atPEBVXGWAjp9yCa4gfXV0wP4Fug8e9qyORJN32/lBeQD
	PP5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=wgAVz0mXUJYbDUA72TYFJXRU3gCKp6XMfmikavpFJno=;
	b=Ne4NlD/I7/Fcnhzt+gPJ+Cd2O3yaDbyXk3adV3WoDF97Jjqxh5is9KIaLAXr0KYCTf
	KsOPhwy6gIHzcoOeY4YnP8+g8bTd2IZUmew9DxO4J1pNiQ9t4Uuxio73O7FFZ6N3aD6d
	Hn+I8QN+3Zph9uPn6FVzTE0YTRk13JJYW3ucRzrT9+gyMEJPkTDne7Wg+NaxXVwoXMq+
	z5xlXv+meQaR2zgcKt5RkWa/FYWjvOpq01Y4m/CNSU2fbJAz06YXRQjgpn7t/rTj60eg
	bS/4Mz+qezRMPA3v22wsiRe3Kq8IegM189/unW2TuLMxATYzlMDXsz8pvdom/pitGufp
	SasA==
X-Gm-Message-State: AHPjjUi3RF6wRJ3QuyGv73c+0dNiumMI7+1YNLFOMqgxeRIWO/hG8eYF
	9mjDlJAcoK0mA21iygC8OnI7X+9ToqsI+0Lzp7M=
X-Google-Smtp-Source: AOwi7QCjOFJuw/o7kAd6avDqx2sgtalajS7Q/vnr1WpJwi4qbvEIChq1Cv9vsJTTqGC6OqWT6H8sfpso95miEfuVsCc=
X-Received: by 10.31.21.131 with SMTP id 125mr3972744vkv.97.1506060826491;
	Thu, 21 Sep 2017 23:13:46 -0700 (PDT)
MIME-Version: 1.0
Sender: mathieu.malaterre@gmail.com
Received: by 10.176.95.81 with HTTP; Thu, 21 Sep 2017 23:13:25 -0700 (PDT)
In-Reply-To: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
From: Mathieu Malaterre <malat@debian.org>
Date: Fri, 22 Sep 2017 08:13:25 +0200
X-Google-Sender-Auth: ILxjm3efIggKTg39PeiuPK1ZAG8
Message-ID: <CA+7wUszCOQGHHrhOvKi58sWe36apOYdPxG_GqcGzj1gzRrcDSQ@mail.gmail.com>
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Milan Kupcevic <milan@physics.harvard.edu>, 664128@bugs.debian.org,
	PowerPC List Debian <debian-powerpc@lists.debian.org>, grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c05::243
X-Mailman-Approved-At: Fri, 22 Sep 2017 02:30:57 -0400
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
X-List-Received-Date: Fri, 22 Sep 2017 06:13:51 -0000

Hi Adrian,

On Thu, Sep 21, 2017 at 2:21 PM, John Paul Adrian Glaubitz
<glaubitz@physik.fu-berlin.de> wrote:
> Hi!
>
> I would help with this transition to use GRUB on powerpc as well
> as on ppc64 which we are now providing unofficial installation
> for in Debian Ports [1].

Missing link '1'.

> I do have commit access to debian-installer and its components
> as well as access to an IBM POWER7 instance which can be used
> to test both powerpc as well as ppc64 installation images.
>
> I would like to get rid of yaboot because it is no longer maintained
> upstream and switching to GRUB also helps reduce the maintenance
> burden in debian-installer.
>
> What we need are people who are willing to extensively test d-i
> images with GRUB on powerpc and ppc64 and report back. Also, I'm
> not yet sure whether I have understood how exactly GRUB is properly
> configured and used on powerpc and ppc64.

Sure ! I still have a PowerMac G4 & Mac Mini to test. Both work
booting d-i from a USB key.

Thanks for your work
-M


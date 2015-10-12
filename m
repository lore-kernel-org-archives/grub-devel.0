Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZlZSY-0005v1-Cv
	for mharc-grub-devel@gnu.org; Mon, 12 Oct 2015 05:31:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33510)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZlZSV-0005uM-W1
	for grub-devel@gnu.org; Mon, 12 Oct 2015 05:31:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZlZSV-0007ch-0F
	for grub-devel@gnu.org; Mon, 12 Oct 2015 05:31:55 -0400
Received: from mail-vk0-x235.google.com ([2607:f8b0:400c:c05::235]:34357)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZlZSU-0007ca-S8
	for grub-devel@gnu.org; Mon, 12 Oct 2015 05:31:54 -0400
Received: by vkat63 with SMTP id t63so83192327vka.1
	for <grub-devel@gnu.org>; Mon, 12 Oct 2015 02:31:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=mTcSVBCe7nZvoG3tueaLJ0MjRwT5IMrshgKbsci/RH0=;
	b=ROCtApSfRtpN0vKJ/Q095jWyvPMeZCanm3Zvfu/7AL45+7nSB9FLVGMwymHbJMfwNS
	QvdiIjwMZ5/ENeEzbei/lvD/5mXbp/hfMPuW3wKUzUFTIWRn6maqYcHMbdLsGuV1gE4E
	OBKrbWAYtmdggdZkmydltaOcaMHkfktESD7REYXaOwSobkkQNZwhGzGALmu61Al2Ojzm
	IwE/Nd5t8MDMPJuZzHfSMFMRYcLOYuHYo8nNzEXwswFKhQOvtvlUeu/Jna385ue2TFl/
	JwaaN9akwrGoaHczdIXYyiAQBevuZ8nyQf4xwCq+YYN5UaDg3EKIlSEb4YyEuYX6Lwa2
	1LGQ==
MIME-Version: 1.0
X-Received: by 10.31.173.22 with SMTP id w22mr17273449vke.95.1444642314353;
	Mon, 12 Oct 2015 02:31:54 -0700 (PDT)
Received: by 10.103.80.27 with HTTP; Mon, 12 Oct 2015 02:31:54 -0700 (PDT)
In-Reply-To: <55EE0413.6010800@zen.co.uk>
References: <5517EBD8.8070901@zen.co.uk>
	<20150329161224.5192abb7@opensuse.site>
	<5519183F.2040509@gmail.com>
	<CAA91j0Vq6CZd4i-8HfZA--=tS6vDtHLVRHkc3wddLyB3kr8GeA@mail.gmail.com>
	<5571AA84.9060105@zen.co.uk>
	<20150606113831.44c54ebd@opensuse.site>
	<55EE0413.6010800@zen.co.uk>
Date: Mon, 12 Oct 2015 12:31:54 +0300
Message-ID: <CAA91j0WcnoPd-SOyH=r-DFnDhZimn=4MWNzThZB1RpwBzNmcrQ@mail.gmail.com>
Subject: Re: grub-lnstall option (UEFI) for chainloading
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Barry Jackson <zen25000@zen.co.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::235
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 12 Oct 2015 09:31:57 -0000

On Tue, Sep 8, 2015 at 12:39 AM, Barry Jackson <zen25000@zen.co.uk> wrote:
> On 06/06/15 09:38, Andrei Borzenkov wrote:
>>
>> =D0=92 Fri, 05 Jun 2015 14:56:20 +0100
>> Barry Jackson <zen25000@zen.co.uk> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>
>>> Any progress on this?
>>>
>>
>>
>> Not really, sorry. Do you have any suggestion how such option should be
>> named?
>>
>
> Sorry for delay - this got lost in the noise.
>
> Well something like --no-id-or-nvram ??
>
> Not really bothered about the name! :)

I was about to suggest a patch when I realized that this probably is
currently useless on EFI. I.e. to actually chainload grub on EFI it
must reside on a partition accessible by firmware which practically
means it should be ESP.

Unless someone submits patch to make grub2 EFI core.img multiboot2
compliant with tag to skip ExitBootServices.

Does chainloading from /boot/grub actually work for you on EFI? Could
you explain your configuration in more details?


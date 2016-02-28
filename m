Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aa1Sa-0002hp-VT
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2016 08:32:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45524)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jobaval10n@gmail.com>) id 1aa1SX-0002hW-T9
	for grub-devel@gnu.org; Sun, 28 Feb 2016 08:32:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jobaval10n@gmail.com>) id 1aa1SX-00010w-2V
	for grub-devel@gnu.org; Sun, 28 Feb 2016 08:32:29 -0500
Received: from mail-ig0-x231.google.com ([2607:f8b0:4001:c05::231]:36076)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jobaval10n@gmail.com>) id 1aa1SW-00010s-T1
	for grub-devel@gnu.org; Sun, 28 Feb 2016 08:32:28 -0500
Received: by mail-ig0-x231.google.com with SMTP id xg9so59840138igb.1
	for <grub-devel@gnu.org>; Sun, 28 Feb 2016 05:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=CLlyDk6IOHriWqptgddrrjha1bsrI3ETgSxRnuPJRxI=;
	b=c2xJNJhfSWCz6PjN5ypKCpwcB8T5hUfaXBLmMrzqFSzYNYybxgpCNbF7G9DVCeY4uY
	yes17ngz35LjwELJd4p9YMwV0zAffY+YxzQNXtV2qZ2MbxD4S4WT3ZAK9lqMoHsJiM8J
	WDrwbYj0s+aiV7RpFzwVSQpERg057AZLIuLSGJsWBn+LclMSKbj7mtSnZX05lkzhsEM5
	0NnYPap1V9sA/6GD6wFTlF9yl/rVMYiKBuj1tUpgwUYS7OKCpd0elR9kBd6biQwgyMFx
	3VetkieEShHu6z3xcO6vZb79N5szNwd36OAnNKaP23bO0NBfLi1nC5E7MzX4/DeWqkaW
	Hwhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=CLlyDk6IOHriWqptgddrrjha1bsrI3ETgSxRnuPJRxI=;
	b=d8YmEwohux0GNvQgKPJd3EqJhzNyT6AmK2Ho5RBUetL/LY9C5wvaCRd8fV5jOdXc+L
	nl3RZDBLuxpB0ghXI7kL7UElfTHrh51lGg79GbKBBd0b56rUMx8XIg30NY4crSIDkiEZ
	iz53Ndci4uc0Gx6+Kh7CYCFDsamnc5kh/Dks+3RESzBYsFysuxtVekBXU2L/r9fZqY4k
	oeKfMMSte7/1x8a04+SJmAXdMs2J1ytZJ22GbVwZs8VmGp7XHrf4C9hED+DaoyADxzV9
	jvYb/Un1tmWjaJAnwh9ucZt/zUT+NqE+AgmlKONAZgrxRKRoKAdaAVTLxlpEK3CS8dqV
	dhXA==
X-Gm-Message-State: AD7BkJLkV+qFvAoxHBpJ81xNnQZeOwlVd1RLq2t8TQ6DOseRNxkXDyisrq44UiGEBeR35jPl1Yl9g8MddLuBiw==
MIME-Version: 1.0
X-Received: by 10.50.88.39 with SMTP id bd7mr5446600igb.19.1456666348189; Sun,
	28 Feb 2016 05:32:28 -0800 (PST)
Received: by 10.36.19.13 with HTTP; Sun, 28 Feb 2016 05:32:28 -0800 (PST)
Date: Sun, 28 Feb 2016 15:32:28 +0200
Message-ID: <CANGe_ubPSeR83QnYV0A7b0202RL+iLLMcUXnNh_eHR27qGajJQ@mail.gmail.com>
Subject: Grub translation
From: Baadur Jobava <jobaval10n@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=089e012955c63d9547052cd4903d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::231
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
X-List-Received-Date: Sun, 28 Feb 2016 13:32:30 -0000

--089e012955c63d9547052cd4903d
Content-Type: text/plain; charset=UTF-8

Hello, is there some resource out there on how to get into Grub
localization?

I'd like to look at translating Grub to Romanian.

Thanks!

Jobava

--089e012955c63d9547052cd4903d
Content-Type: text/html; charset=UTF-8

<div dir="ltr"><div><div><div>Hello, is there some resource out there on how to get into Grub localization?<br><br></div>I&#39;d like to look at translating Grub to Romanian.<br><br></div>Thanks!<br><br></div>Jobava<br><br></div>

--089e012955c63d9547052cd4903d--

